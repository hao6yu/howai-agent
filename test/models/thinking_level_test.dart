import 'package:flutter_test/flutter_test.dart';
import 'package:haogpt/models/thinking_level.dart';

void main() {
  test('thinking levels map only user-visible paid choices to API effort', () {
    expect(ThinkingLevel.auto.reasoningEffort, isNull);
    expect(ThinkingLevel.fast.reasoningEffort, 'low');
    expect(ThinkingLevel.balanced.reasoningEffort, 'medium');
    expect(ThinkingLevel.deep.reasoningEffort, 'high');
  });

  // 2.1 commit 1.4: the chip's Pro-lock state and cross-launch persistence
  // depend on these, so pin the contract.
  test('only auto is free; explicit levels require premium', () {
    expect(ThinkingLevel.auto.requiresPremium, isFalse);
    expect(ThinkingLevel.fast.requiresPremium, isTrue);
    expect(ThinkingLevel.balanced.requiresPremium, isTrue);
    expect(ThinkingLevel.deep.requiresPremium, isTrue);
  });

  test('every level round-trips through storageName', () {
    for (final level in ThinkingLevel.values) {
      expect(ThinkingLevel.fromStorage(level.storageName), level);
    }
  });

  test('unknown or absent stored value decodes to auto (fail open to free)', () {
    expect(ThinkingLevel.fromStorage(null), ThinkingLevel.auto);
    expect(ThinkingLevel.fromStorage('ultimate', ), ThinkingLevel.auto);
    expect(ThinkingLevel.fromStorage(''), ThinkingLevel.auto);
  });
}
