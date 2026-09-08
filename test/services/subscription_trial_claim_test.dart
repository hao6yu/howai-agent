import 'package:flutter_test/flutter_test.dart';
import 'package:haogpt/services/subscription_service.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:in_app_purchase_android/billing_client_wrappers.dart';
import 'package:in_app_purchase_android/in_app_purchase_android.dart';
import 'package:in_app_purchase_storekit/in_app_purchase_storekit.dart';
import 'package:in_app_purchase_storekit/store_kit_wrappers.dart';

/// Tests for the 2.0.7 trial-claim gate (commit 0.4): the subscription
/// screen may assert "first month free" only when the store's product
/// data actually reports such an offer. The helper is fail-closed, so
/// every unverifiable shape must yield false.
void main() {
  group('Android (Google Play)', () {
    GooglePlayProductDetails playProduct({
      required List<PricingPhaseWrapper> phases,
    }) {
      final wrapper = ProductDetailsWrapper(
        productId: 'haogpt_monthly',
        productType: ProductType.subs,
        title: 'HaoGPT Monthly',
        description: 'Monthly subscription',
        name: 'HaoGPT Monthly',
        subscriptionOfferDetails: [
          SubscriptionOfferDetailsWrapper(
            basePlanId: 'monthly',
            offerTags: const <String>[],
            offerIdToken: 'token',
            pricingPhases: phases,
          ),
        ],
      );
      return GooglePlayProductDetails.fromProductDetails(wrapper).first;
    }

    PricingPhaseWrapper phase({
      required int micros,
      required String period,
      RecurrenceMode recurrence = RecurrenceMode.infiniteRecurring,
      int billingCycleCount = 0,
    }) =>
        PricingPhaseWrapper(
          billingCycleCount: billingCycleCount,
          billingPeriod: period,
          formattedPrice: micros == 0 ? 'Free' : '\$9.99',
          priceAmountMicros: micros,
          priceCurrencyCode: 'USD',
          recurrenceMode: recurrence,
        );

    test('zero-price P1M intro phase before the paid phase -> claim', () {
      final product = playProduct(
        phases: [
          phase(
            micros: 0,
            period: 'P1M',
            recurrence: RecurrenceMode.finiteRecurring,
            billingCycleCount: 1,
          ),
          phase(micros: 9990000, period: 'P1M'),
        ],
      );
      expect(hasFirstMonthFreeIntroductoryOffer(product), isTrue);
    });

    test('all-paid phases -> no claim', () {
      final product = playProduct(
        phases: [phase(micros: 9990000, period: 'P1M')],
      );
      expect(hasFirstMonthFreeIntroductoryOffer(product), isFalse);
    });

    test('free trial shorter than a month -> no claim', () {
      // "First month free" is false for a one-week trial, so the badge
      // must not appear even though a free phase exists.
      final product = playProduct(
        phases: [
          phase(
            micros: 0,
            period: 'P1W',
            recurrence: RecurrenceMode.finiteRecurring,
            billingCycleCount: 1,
          ),
          phase(micros: 9990000, period: 'P1M'),
        ],
      );
      expect(hasFirstMonthFreeIntroductoryOffer(product), isFalse);
    });

    test('yearly product with a free-month intro -> claim', () {
      // Realistic yearly-plan shape: one free P1M phase, then the paid
      // annual cycle. "First month free" holds for this product.
      final product = playProduct(
        phases: [
          phase(
            micros: 0,
            period: 'P1M',
            recurrence: RecurrenceMode.finiteRecurring,
            billingCycleCount: 1,
          ),
          phase(micros: 59900000, period: 'P1Y'),
        ],
      );
      expect(hasFirstMonthFreeIntroductoryOffer(product), isTrue);
    });
  });

  group('iOS (StoreKit 1)', () {
    final locale = SKPriceLocaleWrapper(
      currencySymbol: '\$',
      currencyCode: 'USD',
      countryCode: 'USA',
    );

    AppStoreProductDetails iosProduct({SKProductDiscountWrapper? intro}) {
      return AppStoreProductDetails(
        id: 'haogpt_monthly',
        title: 'HaoGPT Monthly',
        description: 'Monthly subscription',
        price: r'$9.99',
        rawPrice: 9.99,
        currencyCode: 'USD',
        currencySymbol: '\$',
        skProduct: SKProductWrapper(
          productIdentifier: 'haogpt_monthly',
          localizedTitle: 'HaoGPT Monthly',
          localizedDescription: 'Monthly subscription',
          priceLocale: locale,
          price: '9.99',
          introductoryPrice: intro,
        ),
      );
    }

    test('free-trail one-month introductory price -> claim', () {
      final product = iosProduct(
        intro: SKProductDiscountWrapper(
          price: '0',
          priceLocale: locale,
          numberOfPeriods: 1,
          paymentMode: SKProductDiscountPaymentMode.freeTrail,
          subscriptionPeriod: SKProductSubscriptionPeriodWrapper(
            numberOfUnits: 1,
            unit: SKSubscriptionPeriodUnit.month,
          ),
          identifier: 'first-month-free',
          type: SKProductDiscountType.introductory,
        ),
      );
      expect(hasFirstMonthFreeIntroductoryOffer(product), isTrue);
    });

    test('discounted (pay-as-you-go) intro -> no claim', () {
      // A half-price first month is not "free".
      final product = iosProduct(
        intro: SKProductDiscountWrapper(
          price: '4.99',
          priceLocale: locale,
          numberOfPeriods: 1,
          paymentMode: SKProductDiscountPaymentMode.payAsYouGo,
          subscriptionPeriod: SKProductSubscriptionPeriodWrapper(
            numberOfUnits: 1,
            unit: SKSubscriptionPeriodUnit.month,
          ),
          identifier: 'half-price-month',
          type: SKProductDiscountType.introductory,
        ),
      );
      expect(hasFirstMonthFreeIntroductoryOffer(product), isFalse);
    });

    test('free trial shorter than a month -> no claim', () {
      final product = iosProduct(
        intro: SKProductDiscountWrapper(
          price: '0',
          priceLocale: locale,
          numberOfPeriods: 1,
          paymentMode: SKProductDiscountPaymentMode.freeTrail,
          subscriptionPeriod: SKProductSubscriptionPeriodWrapper(
            numberOfUnits: 1,
            unit: SKSubscriptionPeriodUnit.week,
          ),
          identifier: 'first-week-free',
          type: SKProductDiscountType.introductory,
        ),
      );
      expect(hasFirstMonthFreeIntroductoryOffer(product), isFalse);
    });

    test('no introductory price -> no claim', () {
      expect(hasFirstMonthFreeIntroductoryOffer(iosProduct()), isFalse);
    });
  });

  test('plain ProductDetails (unknown platform shape) -> no claim', () {
    final product = ProductDetails(
      id: 'haogpt_monthly',
      title: 'HaoGPT Monthly',
      description: 'Monthly subscription',
      price: r'$9.99',
      rawPrice: 9.99,
      currencyCode: 'USD',
      currencySymbol: '\$',
    );
    expect(hasFirstMonthFreeIntroductoryOffer(product), isFalse);
  });
}
