// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppLocalizationsPl extends AppLocalizations {
  AppLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get appTitle => 'HowAI';

  @override
  String get settings => 'Ustawienia';

  @override
  String get chat => 'Czat';

  @override
  String get discover => 'Odkrywaj';

  @override
  String get send => 'Wyślij';

  @override
  String get attachPhoto => 'Załącz zdjęcie';

  @override
  String get instructions => 'Instrukcje i Funkcje';

  @override
  String get profile => 'Profil';

  @override
  String get voiceSettings => 'Ustawienia Głosu';

  @override
  String get subscription => 'Subskrypcja';

  @override
  String get usageStatistics => 'Statystyki użycia';

  @override
  String get usageStatisticsDesc => 'Zobacz swoje tygodniowe użycie i limity';

  @override
  String get dataManagement => 'Zarządzanie Danymi';

  @override
  String get clearChatHistory => 'Wyczyść Historię Czatu';

  @override
  String get cleanCachedFiles => 'Wyczyść Pliki Pamięci Podręcznej';

  @override
  String get updateProfile => 'Aktualizuj Profil';

  @override
  String get edit => 'Edytuj';

  @override
  String get delete => 'Usuń';

  @override
  String get selectAll => 'Zaznacz Wszystko';

  @override
  String get unselectAll => 'Odznacz Wszystko';

  @override
  String get translate => 'Przetłumacz';

  @override
  String get drawerClearSearch => 'Wyczyść wyszukiwanie';

  @override
  String drawerArchivedSection(Object count) {
    return 'Zarchiwizowane ($count)';
  }

  @override
  String get drawerConversationActionsTooltip => 'Czynności konwersacji';

  @override
  String get drawerPin => 'Przypnij';

  @override
  String get drawerUnpin => 'Odepnij';

  @override
  String get drawerRename => 'Zmień nazwę';

  @override
  String get drawerArchive => 'Archiwizuj';

  @override
  String get drawerRestore => 'Przywróć';

  @override
  String get drawerRenameTitle => 'Zmień nazwę konwersacji';

  @override
  String get drawerDeleteTitle => 'Usunąć konwersację?';

  @override
  String drawerDeleteBody(Object name) {
    return '„$name” i jej wiadomości zostaną trwale usunięte.';
  }

  @override
  String get drawerGroupToday => 'Dzisiaj';

  @override
  String get drawerGroup7 => 'Ostatnie 7 dni';

  @override
  String get drawerGroup30 => 'Ostatnie 30 dni';

  @override
  String get drawerGroupOlder => 'Starsze';

  @override
  String get drawerTierPro => 'Pro';

  @override
  String get drawerTierFree => 'Darmowy';

  @override
  String get automationsTitle => 'Automatyzacje';

  @override
  String get refreshTooltip => 'Odśwież';

  @override
  String get actionsWaitingForReview => 'Oczekuje na przegląd';

  @override
  String get actionsUpcoming => 'Nadchodzące';

  @override
  String get actionsPaused => 'Wstrzymane';

  @override
  String get actionsCompleted => 'Zakończone';

  @override
  String automationNextRun(Object time) {
    return 'Następne: $time';
  }

  @override
  String automationLastRun(Object time) {
    return 'Ostatnio zaplanowane: $time';
  }

  @override
  String get automationOptionsTooltip => 'Opcje automatyzacji';

  @override
  String get actionRunNow => 'Wykonaj teraz';

  @override
  String get actionSkipNext => 'Pomiń następną';

  @override
  String get actionComplete => 'Ukończ';

  @override
  String get actionSnooze => 'Drzemka…';

  @override
  String get actionDismissed => 'Akcja odrzucona.';

  @override
  String get deliveryNoDevices => 'Powiadomienie nie zostało dostarczone, ponieważ nie zarejestrowano żadnego urządzenia.';

  @override
  String get deliveryFailed => 'Nie udało się dostarczyć ostatniego powiadomienia.';

  @override
  String snoozeSheetTitle(Object name) {
    return 'Drzemka: $name';
  }

  @override
  String get snoozeSheetHint => 'Nadal potwierdzisz dokładną nową godzinę.';

  @override
  String get snoozeTenMinutes => 'Za 10 minut';

  @override
  String get snoozeOneHour => 'Za 1 godzinę';

  @override
  String get snoozeTonight => 'Dziś wieczorem';

  @override
  String get snoozeTomorrowMorning => 'Jutro rano';

  @override
  String get noAutomationsTitle => 'Nie ma jeszcze automatyzacji';

  @override
  String get noAutomationsBody => 'Poproś HowAI o przypomnienie lub brief i sprawdź go, zanim coś się aktywuje.';

  @override
  String get createInChat => 'Utwórz w czacie';

  @override
  String get createAnotherInChat => 'Utwórz kolejną w czacie';

  @override
  String get backToChat => 'Wróć do czatu';

  @override
  String get automationsBetaTitle => 'Automatyzacje w wewnętrznej becie';

  @override
  String get automationsBetaBody => 'Zaloguj się aktywowanym kontem testowym, aby tworzyć i zarządzać automatyzacjami.';

  @override
  String get pushDisabledTitle => 'Powiadomienia są wyłączone';

  @override
  String get pushBannerTitle => 'Otrzymuj alerty automatyzacji na tym urządzeniu';

  @override
  String get pushBannerBody => 'Zezwól HowAI na powiadamianie, gdy automatyzacja będzie gotowa.';

  @override
  String get enableAction => 'Włącz';

  @override
  String get editMessage => 'Edytuj wiadomość';

  @override
  String get copy => 'Kopiuj';

  @override
  String get share => 'Udostępnij';

  @override
  String get select => 'Wybierz';

  @override
  String get cancel => 'Anuluj';

  @override
  String get confirm => 'Potwierdź';

  @override
  String get ok => 'OK';

  @override
  String get holdToTalk => 'Przytrzymaj, aby Mówić';

  @override
  String get listening => 'Słucham...';

  @override
  String get processing => 'Przetwarzanie...';

  @override
  String get couldNotAccessMic => 'Nie można uzyskać dostępu do mikrofonu';

  @override
  String get cancelRecording => 'Anuluj Nagrywanie';

  @override
  String get pressAndHoldToSpeak => 'Naciśnij i przytrzymaj, aby mówić';

  @override
  String get releaseToCancel => 'Zwolnij, aby anulować';

  @override
  String get swipeUpToCancel => '↑ Przesuń w górę, aby anulować';

  @override
  String get copied => 'Skopiowano!';

  @override
  String get translationFailed => 'Tłumaczenie nie powiodło się.';

  @override
  String translatingTo(Object lang) {
    return 'Tłumaczenie na $lang...';
  }

  @override
  String get messageDeleted => 'Wiadomość usunięta.';

  @override
  String error(Object error) {
    return 'Błąd: $error';
  }

  @override
  String get playHaoVoice => 'Odtwórz Głos Hao';

  @override
  String get pause => 'Pauza';

  @override
  String get resume => 'Wznów';

  @override
  String get stop => 'Zatrzymywać się';

  @override
  String get startFreeTrial => 'Rozpocznij Bezpłatny Okres Próbny';

  @override
  String get subscriptionDetails => 'Szczegóły Subskrypcji';

  @override
  String get firstMonthFree => '• Pierwszy miesiąc za darmo';

  @override
  String get cancelAnytime => '• Anuluj w dowolnym momencie';

  @override
  String get unlockBestAiChat => 'Odblokuj najlepsze doświadczenie czatu z AI!';

  @override
  String get allFeaturesAllPlatforms => 'Wszystkie funkcje. Wszystkie platformy. Anuluj w dowolnym momencie.';

  @override
  String get yourDataStays => 'Twoje dane pozostają na Twoim urządzeniu. Bez śledzenia. Bez reklam. Zawsze masz kontrolę.';

  @override
  String get viewFullGuide => 'Zobacz Pełny Przewodnik';

  @override
  String get learnAboutFeatures => 'Dowiedz się o wszystkich funkcjach i jak z nich korzystać';

  @override
  String get aiInsights => 'Spostrzeżenia AI';

  @override
  String get privacyNote => 'Informacja o Prywatności';

  @override
  String get aiAnalyzes => 'AI analizuje Twoje rozmowy, aby zapewnić lepsze odpowiedzi, ale:';

  @override
  String get allDataStays => 'Wszystkie dane pozostają tylko na Twoim urządzeniu';

  @override
  String get noConversationTracking => 'Bez śledzenia lub monitorowania rozmów';

  @override
  String get noDataSent => 'Żadne dane nie są wysyłane do zewnętrznych serwerów';

  @override
  String get clearDataAnytime => 'Możesz wyczyścić te dane w dowolnym momencie';

  @override
  String get pleaseSelectProfile => 'Wybierz profil, aby wyświetlić charakterystyki';

  @override
  String get aiStillLearning => 'AI wciąż uczy się o Tobie. Kontynuuj czat, aby zobaczyć swoje charakterystyki tutaj!';

  @override
  String get communicationStyle => 'Styl Komunikacji';

  @override
  String get topicsOfInterest => 'Tematy Zainteresowań';

  @override
  String get personalityTraits => 'Cechy Osobowości';

  @override
  String get expertiseAndInterests => 'Wiedza i Zainteresowania';

  @override
  String get conversationStyle => 'Styl Rozmowy';

  @override
  String get enableVoiceResponses => 'Włącz Odpowiedzi Głosowe';

  @override
  String get voiceRepliesSpoken => 'Po włączeniu, wszystkie odpowiedzi HowAI będą wypowiadane na głos używając prawdziwego głosu Hao. Wypróbuj—to całkiem fajne!';

  @override
  String get playVoiceRepliesSpeaker => 'Używaj Głośnika dla Wszystkich Funkcji Głosowych';

  @override
  String get enableToPlaySpeaker => 'Włącz, aby odtwarzać wszystkie audio głosowe (odpowiedzi i rozmowy w czasie rzeczywistym) przez głośnik urządzenia zamiast słuchawek.';

  @override
  String get manageSubscription => 'Zarządzaj Subskrypcją';

  @override
  String get clear => 'Wyczyść';

  @override
  String get failedToClearChat => 'Nie udało się wyczyścić historii czatu';

  @override
  String get chatHistoryCleared => 'Historia czatu wyczyszczona';

  @override
  String get failedToCleanCache => 'Nie udało się wyczyścić plików w pamięci podręcznej.';

  @override
  String cleanedCachedFiles(Object count) {
    return 'Wyczyszczono $count plików z pamięci podręcznej.';
  }

  @override
  String get deleteProfile => 'Usuń Profil';

  @override
  String get updateProfileSuccess => 'Profil zaktualizowany pomyślnie';

  @override
  String get updateProfileFailed => 'Aktualizacja profilu nie powiodła się';

  @override
  String get tapAvatarToChange => 'Dotknij awatara, aby zmienić';

  @override
  String get yourName => 'Twoje Imię';

  @override
  String get saveChanges => 'Dotknij \"Aktualizuj Profil\" poniżej, aby zapisać zmiany';

  @override
  String get viewGuide => 'Zobacz Pełny Przewodnik';

  @override
  String get learnFeatures => 'Dowiedz się o wszystkich funkcjach i jak z nich korzystać';

  @override
  String get convertToPdf => 'Konwertuj na PDF';

  @override
  String get pdfCreated => 'PDF utworzony i podlinkowany w czacie!';

  @override
  String get generatingPdf => 'Generowanie PDF...';

  @override
  String get messagePdfReady => '📄 Twój PDF wiadomości jest gotowy! [Dotknij tutaj, aby otworzyć]';

  @override
  String failedToGenerateMessagePdf(Object error) {
    return 'Nie udało się wygenerować PDF wiadomości: $error';
  }

  @override
  String failedToCreatePdf(Object error) {
    return 'Nie udało się utworzyć PDF: $error';
  }

  @override
  String get imageSaved => 'Obraz zapisany w Zdjęciach!';

  @override
  String get failedToSaveImage => 'Nie udało się zapisać obrazu.';

  @override
  String get failedToDownloadImage => 'Nie udało się pobrać obrazu.';

  @override
  String get errorProcessingAudio => 'Błąd przetwarzania dźwięku. Spróbuj ponownie.';

  @override
  String get recordingFailed => 'Nagrywanie nie powiodło się. Spróbuj ponownie.';

  @override
  String get errorProcessingVoice => 'Błąd przetwarzania Twojego głosu. Spróbuj ponownie.';

  @override
  String get iCouldntHear => 'Nie mogłem usłyszeć, co powiedziałeś. Spróbuj ponownie.';

  @override
  String get selectMessages => 'Wybierz Wiadomości';

  @override
  String selected(Object count) {
    return 'Wybrano $count';
  }

  @override
  String deleteMessages(Object count) {
    return 'Usunięto $count wiadomości.';
  }

  @override
  String get premiumTitle => 'JakAI ​​Premium';

  @override
  String get imageGeneration => 'Generowanie Obrazów';

  @override
  String get imageGenerationDesc => 'Twórz obrazy z DALL·E 3 i Vision AI.';

  @override
  String get multiImageAttachments => 'Załączniki Wielu Obrazów';

  @override
  String get multiImageAttachmentsDesc => 'Wysyłaj, podglądaj i zarządzaj wieloma obrazami.';

  @override
  String get pdfTools => 'Narzędzia PDF';

  @override
  String get pdfToolsDesc => 'Konwertuj obrazy na PDF, zapisuj i udostępniaj.';

  @override
  String get continuousUpdates => 'Ciągłe Aktualizacje';

  @override
  String get continuousUpdatesDesc => 'Nowe funkcje i ulepszenia przez cały czas!';

  @override
  String get privacyBanner => 'Zachowujesz kontrolę nad swoimi danymi. Żądania AI i włączone funkcje synchronizacji są bezpiecznie przetwarzane przez usługi HowAI. Bez reklam.';

  @override
  String get subscriptionDetailsTitle => 'Szczegóły Subskrypcji';

  @override
  String get restorePurchases => 'Przywróć Zakupy';

  @override
  String loadingMonthAfterTrial(Object price) {
    return '$price/miesiąc po okresie próbnym';
  }

  @override
  String get playHaosVoice => 'Odtwórz Głos Hao';

  @override
  String get personalizeProfileDesc => 'Spersonalizuj swój czat własną ikoną.';

  @override
  String get selectDeleteMessagesDesc => 'Wybierz i usuń wiele wiadomości.';

  @override
  String get instructionsSection1Title => 'Czat i Głos';

  @override
  String get instructionsSection1Line1 => '• Rozmawiaj z HowAI za pomocą tekstu lub głosu, aby uzyskać naturalne doświadczenie konwersacyjne.';

  @override
  String get instructionsSection1Line2 => '• Dotknij ikony mikrofonu, aby przejść do trybu głosowego, następnie przytrzymaj, aby nagrać i wysłać wiadomość.';

  @override
  String get instructionsSection1Line3 => '• Podczas korzystania z klawiatury: Enter wysyła wiadomość, Shift+Enter tworzy nową linię.';

  @override
  String get instructionsSection1Line4 => '• HowAI może odpowiadać tekstem i (opcjonalnie) głosem. Przełącz odpowiedzi głosowe w Ustawieniach.';

  @override
  String get instructionsSection1Line5 => '• Dotknij tytułu paska aplikacji (\"HowAI\"), aby szybko przewinąć do góry w czacie.';

  @override
  String get instructionsSection2Title => 'Załączniki Obrazów';

  @override
  String get instructionsSection2Line1 => '• Dotknij ikony spinacza, aby załączyć zdjęcia z galerii lub aparatu.';

  @override
  String get instructionsSection2Line2 => '• Dodaj wiadomość tekstową wraz ze zdjęciem/zdjęciami, aby pomóc AI analizować, rozumieć lub odpowiadać na Twoje obrazy.';

  @override
  String get instructionsSection2Line3 => '• Podgląd, usuwanie lub wysyłanie wielu obrazów jednocześnie przed wysłaniem.';

  @override
  String get instructionsSection2Line4 => '• Obrazy są automatycznie kompresowane dla szybszego przesyłania i lepszej wydajności.';

  @override
  String get instructionsSection2Line5 => '• Dotknij obrazów w czacie, aby wyświetlić je na pełnym ekranie, przesuwaj między nimi lub zapisuj na urządzeniu.';

  @override
  String get instructionsSection3Title => 'Generowanie Obrazów';

  @override
  String get instructionsSection3Line1 => '• Poproś HowAI o utworzenie obrazów, wspominając słowa kluczowe jak \"narysuj\", \"obraz\", \"namaluj\", \"szkic\", \"generuj\", \"sztuka\", \"wizualny\", \"pokaż mi\", \"utwórz\" lub \"zaprojektuj\".';

  @override
  String get instructionsSection3Line2 => '• Przykładowe prośby: \"Narysuj kota w skafandrze kosmicznym\", \"Pokaż mi obraz futurystycznego miasta\", \"Wygeneruj obraz przytulnego kącika do czytania\".';

  @override
  String get instructionsSection3Line3 => '• HowAI wygeneruje i wyświetli obraz bezpośrednio w czacie.';

  @override
  String get instructionsSection3Line4 => '• Udoskonalaj obrazy za pomocą instrukcji uzupełniających, np. \"Zrób to nocą\", \"Dodaj więcej kolorów\" lub \"Spraw, aby kot wyglądał na szczęśliwszego\".';

  @override
  String get instructionsSection3Line5 => '• Im więcej szczegółów podasz, tym lepsze będą wyniki! Dotknij wygenerowanych obrazów, aby wyświetlić je na pełnym ekranie.';

  @override
  String get instructionsSection4Title => 'Narzędzia PDF';

  @override
  String get instructionsSection4Line1 => '• Po załączeniu obrazów, dotknij \"Konwertuj na PDF\", aby połączyć je w jeden plik PDF.';

  @override
  String get instructionsSection4Line2 => '• PDF jest zapisywany na urządzeniu, a w czacie pojawia się klikalny link.';

  @override
  String get instructionsSection4Line3 => '• Dotknij linku, aby otworzyć PDF w domyślnej przeglądarce.';

  @override
  String get instructionsSection5Title => 'Działania Masowe';

  @override
  String get instructionsSection5Line1 => '• Przytrzymaj dowolną wiadomość i dotknij \"Wybierz\", aby wejść w tryb wyboru.';

  @override
  String get instructionsSection5Line2 => '• Wybierz wiele wiadomości, aby usunąć je zbiorczo.';

  @override
  String get instructionsSection5Line3 => '• Użyj \"Zaznacz Wszystko\" lub \"Odznacz Wszystko\" dla szybkiego wyboru.';

  @override
  String get instructionsSection6Title => 'Tłumaczenie';

  @override
  String get instructionsSection6Line1 => '• Przytrzymaj dowolną wiadomość i dotknij \"Przetłumacz\", aby natychmiast przetłumaczyć ją na preferowany język.';

  @override
  String get instructionsSection6Line2 => '• Tłumaczenie pojawia się pod wiadomością z opcją ukrycia.';

  @override
  String get instructionsSection6Line3 => '• Działa z każdym językiem—HowAI automatycznie wykrywa i tłumaczy między angielskim, chińskim lub innymi językami według potrzeb.';

  @override
  String get instructionsSection7Title => 'Spostrzeżenia AI';

  @override
  String get instructionsSection7Line1 => '• HowAI analizuje Twój styl rozmowy, zainteresowania i cechy osobowości, aby spersonalizować Twoje doświadczenie.';

  @override
  String get instructionsSection7Line2 => '• Im więcej rozmawiasz z HowAI, tym lepiej Cię rozumie i może skuteczniej komunikować się i wspierać.';

  @override
  String get instructionsSection7Line3 => '• Zobacz spostrzeżenia wygenerowane przez AI w sekcji Ustawienia > Spostrzeżenia AI.';

  @override
  String get instructionsSection7Line4 => '• Funkcje AI mogą bezpiecznie przetwarzać treści przez usługi Supabase i OpenAI firmy HowAI. Personalizacją zarządzasz w ustawieniach Pamięci.';

  @override
  String get instructionsSection7Line5 => '• Możesz wyczyścić te dane w dowolnym momencie w Ustawieniach.';

  @override
  String get instructionsSection8Title => 'Prywatność i Dane';

  @override
  String get instructionsSection8Line1 => '• Wszystkie Twoje dane pozostają tylko na Twoim urządzeniu—nic nie jest wysyłane do zewnętrznych serwerów.';

  @override
  String get instructionsSection8Line2 => '• Bez śledzenia lub monitorowania rozmów.';

  @override
  String get instructionsSection8Line3 => '• Możesz wyczyścić historię czatu i spostrzeżenia AI w dowolnym momencie w Ustawieniach.';

  @override
  String get instructionsSection8Line4 => '• Twoja prywatność i bezpieczeństwo są naszymi najwyższymi priorytetami.';

  @override
  String get instructionsSection9Title => 'Kontakt i Aktualizacje';

  @override
  String get instructionsSection9Line1 => 'W sprawie pomocy, opinii lub wsparcia, napisz na adres e-mail:';

  @override
  String get instructionsSection9Line2 => 'support@haoyu.io';

  @override
  String get instructionsSection9Line3 => 'Stale ulepszamy HowAI i dodajemy nowe funkcje—śledź aktualizacje!';

  @override
  String get aiAgentReady => 'Twój inteligentny agent AI - gotowy pomóc z każdym zadaniem';

  @override
  String get featureSmartChat => 'Inteligentny czat';

  @override
  String get featureSmartChatDesc => 'Naturalne rozmowy AI z kontekstowym zrozumieniem';

  @override
  String get featureLocalDiscovery => 'Odkrywanie okolicy';

  @override
  String get featureLocalDiscoveryDesc => 'Znajdź restauracje, atrakcje i usługi w pobliżu ze spostrzeżeniami AI';

  @override
  String get featurePhotoAnalysis => 'Analiza zdjęć';

  @override
  String get featurePhotoAnalysisDesc => 'Zaawansowane rozpoznawanie obrazów i OCR';

  @override
  String get featureDocumentAnalysis => 'Analiza dokumentów';

  @override
  String get featureDocumentAnalysisDesc => 'Analizuj pliki PDF, dokumenty Word i arkusze kalkulacyjne';

  @override
  String get featureAiImageGeneration => 'Generator obrazów';

  @override
  String get featureAiImageGenerationDesc => 'Twórz oszałamiające dzieła sztuki z tekstu';

  @override
  String get featureProblemSolving => 'Rozwiązywanie problemów';

  @override
  String get featureProblemSolvingDesc => 'Rozwiązania krok po kroku dla złożonych problemów';

  @override
  String get featurePdfCreation => 'Zdjęcie na PDF';

  @override
  String get featurePdfCreationDesc => 'Konwertuj zdjęcia i obrazy na uporządkowane dokumenty PDF natychmiast';

  @override
  String get featureProfessionalWriting => 'Profesjonalne pisanie';

  @override
  String get featureProfessionalWritingDesc => 'Treści biznesowe, raporty, propozycje i profesjonalne dokumenty';

  @override
  String get featureIdeaGeneration => 'Generowanie pomysłów';

  @override
  String get featureIdeaGenerationDesc => 'Kreatywna burza mózgów i innowacje';

  @override
  String get featureConceptExplanation => 'Wyjaśnienie pojęć';

  @override
  String get featureConceptExplanationDesc => 'Jasne wyjaśnienia złożonych tematów';

  @override
  String get featureCreativeWriting => 'Twórcze pisanie';

  @override
  String get featureCreativeWritingDesc => 'Historie, poezja i treści kreatywne';

  @override
  String get featureStepByStepGuides => 'Przewodniki krok po kroku';

  @override
  String get featureStepByStepGuidesDesc => 'Szczegółowe samouczki i instrukcje';

  @override
  String get featureSmartPlanning => 'Inteligentne planowanie';

  @override
  String get featureSmartPlanningDesc => 'Inteligentne planowanie i pomoc organizacyjna';

  @override
  String get featureDailyProductivity => 'Codzienna produktywność';

  @override
  String get featureDailyProductivityDesc => 'Planowanie dnia i ustalanie priorytetów wspierane przez AI';

  @override
  String get featureMorningOptimization => 'Optymalizacja poranków';

  @override
  String get featureMorningOptimizationDesc => 'Projektuj produktywne poranne rutyny';

  @override
  String get featureProfessionalEmail => 'Profesjonalny e-mail';

  @override
  String get featureProfessionalEmailDesc => 'E-maile biznesowe tworzone przez AI z idealnym tonem i strukturą';

  @override
  String get featureSmartSummarization => 'Inteligentne podsumowanie';

  @override
  String get featureSmartSummarizationDesc => 'Wydobądź kluczowe informacje ze złożonych dokumentów i danych';

  @override
  String get featureLeisurePlanning => 'Planowanie wypoczynku';

  @override
  String get featureLeisurePlanningDesc => 'Odkrywaj aktywności, wydarzenia i doświadczenia na wolny czas';

  @override
  String get featureEntertainmentGuide => 'Przewodnik rozrywkowy';

  @override
  String get featureEntertainmentGuideDesc => 'Spersonalizowane rekomendacje filmów, książek, muzyki i więcej';

  @override
  String get inputStartConversation => 'Cześć! Chciałbym porozmawiać o ';

  @override
  String get inputFindPlaces => 'Znajdź najlepsze miejsca w pobliżu';

  @override
  String get inputAnalyzePhotos => 'Analizuj moje zdjęcia';

  @override
  String get inputAnalyzeDocuments => 'Analizuj dokumenty i pliki';

  @override
  String get inputGenerateImage => 'Wygeneruj obraz ';

  @override
  String get inputSolveProblem => 'Pomóż mi rozwiązać ten problem: ';

  @override
  String get inputConvertToPdf => 'Konwertuj zdjęcia na PDF';

  @override
  String get inputProfessionalContent => 'Napisz profesjonalne treści o ';

  @override
  String get inputBrainstormIdeas => 'Pomóż mi wymyślić pomysły na ';

  @override
  String get inputExplainConcept => 'Wyjaśnij to pojęcie ';

  @override
  String get inputCreativeStory => 'Napisz kreatywną historię o ';

  @override
  String get inputShowHowTo => 'Pokaż mi jak ';

  @override
  String get inputHelpPlan => 'Pomóż mi zaplanować ';

  @override
  String get inputPlanDay => 'Zaplanuj mój dzień efektywnie ';

  @override
  String get inputMorningRoutine => 'Stwórz poranną rutynę dla ';

  @override
  String get inputDraftEmail => 'Napisz szkic e-maila o ';

  @override
  String get inputSummarizeInfo => 'Podsumuj te informacje: ';

  @override
  String get inputWeekendActivities => 'Zaplanuj weekendowe aktywności dla ';

  @override
  String get inputRecommendMovies => 'Poleć filmy lub książki o ';

  @override
  String get premiumFeatureTitle => 'Funkcja Premium';

  @override
  String get premiumFeatureDesc => 'Ta funkcja wymaga subskrypcji premium. Uaktualnij, aby odblokować zaawansowane możliwości i ulepszone funkcje AI.';

  @override
  String get maybeLater => 'Może później';

  @override
  String get upgradeNow => 'Uaktualnij teraz';

  @override
  String get welcomeMessage => 'Cześć! 👋 Jestem Hao, Twój asystent AI.\n\n- Zapytaj mnie o cokolwiek lub po prostu porozmawiaj dla zabawy—jestem tu, aby pomóc!\n- Dotknij zakładki **📖 Odkrywaj** poniżej, aby poznać funkcje, wskazówki i więcej.\n- Spersonalizuj swoje doświadczenie w **Ustawieniach** (⚙️).\n- Spróbuj wysłać wiadomość głosową lub załączyć zdjęcie, aby rozpocząć!\n\nZacznijmy rozmawiać! 🚀\n';

  @override
  String get chooseFromGallery => 'Wybierz z Galerii';

  @override
  String get takePhoto => 'Zrób Zdjęcie';

  @override
  String get profileUpdated => 'Profil zaktualizowany pomyślnie';

  @override
  String get profileUpdateFailed => 'Aktualizacja profilu nie powiodła się';

  @override
  String get clearChatHistoryTitle => 'Wyczyść Historię Czatu';

  @override
  String get clearChatHistoryWarning => 'Tej akcji nie można cofnąć.';

  @override
  String get deleteCachedFilesDesc => 'Usuń obrazy w pamięci podręcznej i pliki PDF utworzone przez HowAI.';

  @override
  String get appLanguage => 'Język Aplikacji';

  @override
  String get systemDefault => 'Domyślny Systemu';

  @override
  String get english => 'English';

  @override
  String get chinese => '中文';

  @override
  String get japanese => '日本語';

  @override
  String get spanish => 'Español';

  @override
  String get french => 'Français';

  @override
  String get hindi => 'हिन्दी';

  @override
  String get arabic => 'العربية';

  @override
  String get taiwanese => '繁體中文';

  @override
  String get play => 'Odtwórz';

  @override
  String get playing => 'Odtwarzanie...';

  @override
  String get paused => 'Wstrzymano';

  @override
  String get voiceMessage => 'Wiadomość Głosowa';

  @override
  String get switchToKeyboard => 'Przełącz na wprowadzanie z klawiatury';

  @override
  String get switchToVoiceInput => 'Przełącz na wprowadzanie głosowe';

  @override
  String get couldNotPlayVoiceDemo => 'Nie można odtworzyć dźwięku demonstracyjnego.';

  @override
  String get saveToPhotos => 'Zapisz w Zdjęciach';

  @override
  String get voiceInputTipsTitle => 'Wskazówki Dotyczące Wprowadzania Głosowego';

  @override
  String get voiceInputTipsPressHold => 'Naciśnij i przytrzymaj';

  @override
  String get voiceInputTipsPressHoldDesc => 'Przytrzymaj przycisk, aby rozpocząć nagrywanie';

  @override
  String get voiceInputTipsSpeakClearly => 'Mów wyraźnie';

  @override
  String get voiceInputTipsSpeakClearlyDesc => 'Zwolnij, gdy skończysz mówić';

  @override
  String get voiceInputTipsSwipeUp => 'Przesuń w górę, aby anulować';

  @override
  String get voiceInputTipsSwipeUpDesc => 'Jeśli chcesz anulować nagrywanie';

  @override
  String get voiceInputTipsSwitchInput => 'Przełącz tryby wprowadzania';

  @override
  String get voiceInputTipsSwitchInputDesc => 'Dotknij ikony po lewej stronie, aby przełączać między głosem a klawiaturą';

  @override
  String get voiceInputTipsDontShowAgain => 'Nie pokazuj ponownie';

  @override
  String get voiceInputTipsGotIt => 'Rozumiem';

  @override
  String get chatInputHint => 'Zapytaj HowAI';

  @override
  String get appBarTitleHao => 'HowAI';

  @override
  String get chatUnlimitedDesc => 'Rozmawiaj ile chcesz z HowAI.';

  @override
  String get playTooltip => 'Odtwórz Głos Hao';

  @override
  String get pauseTooltip => 'Pauza';

  @override
  String get resumeTooltip => 'Wznów';

  @override
  String get stopTooltip => 'Zatrzymywać się';

  @override
  String get selectSectionTooltip => 'Wybierz sekcję';

  @override
  String get voiceDemoHeader => 'Zostawiłem Ci wiadomość głosową:';

  @override
  String get searchConversations => 'Szukaj rozmów';

  @override
  String get newConversation => 'Nowa Rozmowa';

  @override
  String get pinnedSection => 'Przypięte';

  @override
  String get chatsSection => 'Czaty';

  @override
  String get noConversationsYet => 'Brak rozmów. Rozpocznij, wysyłając wiadomość.';

  @override
  String noConversationsMatching(Object query) {
    return 'Brak rozmów pasujących do \"$query\"';
  }

  @override
  String conversationCreated(Object timeAgo) {
    return 'Utworzono $timeAgo';
  }

  @override
  String yearAgo(Object count) {
    return '$count rok/lata temu';
  }

  @override
  String monthAgo(Object count) {
    return '$count miesiąc/miesiące temu';
  }

  @override
  String dayAgo(Object count) {
    return '$count dzień/dni temu';
  }

  @override
  String hourAgo(Object count) {
    return '$count godzina/godziny temu';
  }

  @override
  String minuteAgo(Object count) {
    return '$count minuta/minuty temu';
  }

  @override
  String get justNow => 'przed chwilą';

  @override
  String get welcomeToHowAI => '👋 Zaczynajmy!';

  @override
  String get startNewConversationMessage => 'Wyślij wiadomość poniżej, aby rozpocząć nową rozmowę';

  @override
  String get haoIsThinking => 'AI myśli...';

  @override
  String get stillGeneratingImage => 'Wciąż pracuję, generuję Twój obraz...';

  @override
  String get imageTookTooLong => 'Przepraszam, generowanie obrazu trwało zbyt długo. Spróbuj ponownie.';

  @override
  String get somethingWentWrong => 'Coś poszło nie tak. Spróbuj ponownie.';

  @override
  String get sorryCouldNotRespond => 'Przepraszam, nie mogłem teraz odpowiedzieć.';

  @override
  String get guestAiLimitReached => 'Osiągnięto dzisiejszy limit AI dla gości. Zaloguj się lub spróbuj ponownie jutro.';

  @override
  String get aiUsageLimitReached => 'Osiągnięto bieżący limit AI. Spróbuj ponownie później.';

  @override
  String errorWithMessage(Object error) {
    return 'Błąd: $error';
  }

  @override
  String get processingImage => 'Przetwarzanie obrazu...';

  @override
  String get whatYouCanDo => 'Co możesz zrobić:';

  @override
  String get smartConversations => 'Inteligentne Rozmowy';

  @override
  String get smartConversationsDesc => 'Rozmawiaj z AI za pomocą tekstu lub głosu, aby prowadzić naturalne konwersacje';

  @override
  String get photoAnalysis => 'Analiza Zdjęć';

  @override
  String get photoAnalysisDesc => 'Przesyłaj obrazy, aby AI mogła je analizować, opisywać lub odpowiadać na pytania ich dotyczące';

  @override
  String get pdfConversion => 'Konwersja PDF';

  @override
  String get pdfConversionDesc => 'Konwertuj swoje zdjęcia na uporządkowane dokumenty PDF natychmiast';

  @override
  String get voiceInput => 'Wprowadzanie Głosowe';

  @override
  String get voiceInputDesc => 'Mów naturalnie - Twój głos zostanie transkrybowany i zrozumiany';

  @override
  String get readyToGetStarted => 'Gotowy, aby zacząć?';

  @override
  String get readyToGetStartedDesc => 'Wpisz wiadomość poniżej lub dotknij przycisku głosowego, aby rozpocząć rozmowę!';

  @override
  String get startRealtimeConversation => 'Rozpocznij rozmowę w czasie rzeczywistym';

  @override
  String get realtimeFeatureComingSoon => 'Funkcja rozmów w czasie rzeczywistym już wkrótce!';

  @override
  String get realtimeConversation => 'Rozmowa w czasie rzeczywistym';

  @override
  String get realtimeConversationDesc => 'Prowadź naturalną rozmowę głosową z AI w czasie rzeczywistym';

  @override
  String get couldNotPlayDemoAudio => 'Nie można odtworzyć dźwięku demonstracyjnego.';

  @override
  String get premiumFeatures => 'Funkcje Premium';

  @override
  String get freeUsersDeviceTts => 'Użytkownicy darmowi mogą korzystać z syntezatora mowy urządzenia. Użytkownicy Premium otrzymują naturalne odpowiedzi głosowe AI o jakości ludzkiej i intonacji.';

  @override
  String get aiImageGeneration => 'Generowanie obrazów AI';

  @override
  String get aiImageGenerationDesc => 'Twórz oszałamiające, wysokiej jakości obrazy z opisów tekstowych przy użyciu zaawansowanej technologii AI.';

  @override
  String get unlimitedPhotoAnalysis => 'Nieograniczona analiza zdjęć';

  @override
  String get unlimitedPhotoAnalysisDesc => 'Przesyłaj i analizuj wiele zdjęć jednocześnie ze szczegółowymi spostrzeżeniami i opisami opartymi na AI.';

  @override
  String get realtimeInternetSearch => 'Wyszukiwanie internetowe w czasie rzeczywistym';

  @override
  String get realtimeInternetSearchDesc => 'Uzyskaj aktualne informacje z sieci dzięki integracji wyszukiwania na żywo dla bieżących wydarzeń i faktów.';

  @override
  String get documentAnalysis => 'Analiza dokumentów';

  @override
  String get documentAnalysisDesc => 'Analizuj pliki PDF, dokumenty Word, arkusze kalkulacyjne i więcej z zaawansowaną AI';

  @override
  String get aiProfileInsights => 'Spostrzeżenia profilu AI';

  @override
  String get aiProfileInsightsDesc => 'Uzyskaj analizę AI wzorców rozmów i spersonalizowane spostrzeżenia o Twoim stylu komunikacji i preferencjach.';

  @override
  String get freeVsPremium => 'Darmowy vs Premium';

  @override
  String get unlimitedChatMessages => 'Nieograniczone wiadomości czatu';

  @override
  String get translationFeatures => 'Funkcje tłumaczenia';

  @override
  String get basicVoiceDeviceTts => 'Podstawowy głos (TTS urządzenia)';

  @override
  String get pdfCreationTools => 'Narzędzia do tworzenia PDF';

  @override
  String get profileUpdates => 'Aktualizacje profilu';

  @override
  String get shareMessageAsPdf => 'Udostępnij wiadomość jako PDF';

  @override
  String get premiumAiVoice => 'Głos AI Premium';

  @override
  String get fiveTotalLimit => '5 łącznie';

  @override
  String get tenTotalLimit => '10 łącznie';

  @override
  String get unlimited => 'Nieograniczony';

  @override
  String get freeTrialInformation => 'Informacje o bezpłatnym okresie próbnym';

  @override
  String startFreeTrialThenPrice(Object price) {
    return 'Rozpocznij bezpłatny okres próbny, następnie $price/miesiąc';
  }

  @override
  String get termsOfUse => 'Warunki użytkowania';

  @override
  String get privacyPolicy => 'Polityka prywatności';

  @override
  String get editProfileAndInsights => 'Edytuj profil i spostrzeżenia AI';

  @override
  String get quickActions => 'Szybkie akcje';

  @override
  String get quickActionTranslate => 'Przetłumacz';

  @override
  String get quickActionAnalyze => 'Analizuj';

  @override
  String get quickActionDescribe => 'Opisz';

  @override
  String get quickActionExtractText => 'Wyodrębnij tekst';

  @override
  String get quickActionExplain => 'Wyjaśnij';

  @override
  String get quickActionIdentify => 'Zidentyfikuj';

  @override
  String get textSize => 'Rozmiar tekstu';

  @override
  String get preferences => 'Preferencje';

  @override
  String get speakerAudio => 'Audio głośnika';

  @override
  String get speakerAudioDesc => 'Użyj głośnika urządzenia do audio';

  @override
  String get advanced => 'Zaawansowany';

  @override
  String get clearChatHistoryDesc => 'Usuń wszystkie rozmowy i wiadomości';

  @override
  String get clearCacheDesc => 'Zwolnij miejsce na dysku';

  @override
  String get debugOptions => 'Opcje debugowania';

  @override
  String get subscriptionDebug => 'Debug subskrypcji';

  @override
  String get realStatus => 'Rzeczywisty status:';

  @override
  String get currentStatus => 'Aktualny status:';

  @override
  String get premium => 'Premia';

  @override
  String get free => 'Darmowy';

  @override
  String get supportAndInfo => 'Wsparcie i informacje';

  @override
  String get colorScheme => 'Schemat kolorów';

  @override
  String get colorSchemeSystem => 'Systemowy';

  @override
  String get colorSchemeLight => 'Jasny';

  @override
  String get colorSchemeDark => 'Ciemny';

  @override
  String get helpAndInstructions => 'Pomoc i instrukcje';

  @override
  String get learnHowToUseHowAI => 'Dowiedz się, jak efektywnie korzystać z HowAI';

  @override
  String get language => 'Język';

  @override
  String get russian => 'Русский';

  @override
  String get portuguese => 'Português (Brasil)';

  @override
  String get korean => '한국어';

  @override
  String get german => 'Deutsch';

  @override
  String get indonesian => 'Bahasa Indonesia';

  @override
  String get turkish => 'Türkçe';

  @override
  String get italian => 'Italiano';

  @override
  String get vietnamese => 'Tiếng Việt';

  @override
  String get polish => 'Polski';

  @override
  String get small => 'Mały';

  @override
  String get smallPlus => 'Mały+';

  @override
  String get defaultSize => 'Domyślny';

  @override
  String get large => 'Duży';

  @override
  String get largePlus => 'Duży+';

  @override
  String get extraLarge => 'Bardzo duży';

  @override
  String get premiumFeaturesActive => 'Funkcje premium aktywne';

  @override
  String get upgradeToUnlockFeatures => 'Uaktualnij, aby odblokować wszystkie funkcje';

  @override
  String get manualVoicePlayback => 'Ręczne odtwarzanie głosu dostępne dla każdej wiadomości';

  @override
  String get mapViewComingSoon => 'Widok mapy wkrótce';

  @override
  String get mapViewComingSoonDesc => 'Pracujemy nad przygotowaniem widoku mapy.\nNa razie użyj widoku Miejsca, aby eksplorować lokalizacje.';

  @override
  String get viewPlaces => 'Zobacz miejsca';

  @override
  String foundPlaces(int count) {
    return 'Znaleziono $count miejsc';
  }

  @override
  String nearLocation(String location) {
    return 'W pobliżu $location';
  }

  @override
  String get places => 'Miejsca';

  @override
  String get map => 'Mapa';

  @override
  String get restaurants => 'Restauracje';

  @override
  String get hotels => 'Hotele';

  @override
  String get attractions => 'Atrakcje';

  @override
  String get shopping => 'Zakupy';

  @override
  String get directions => 'Wskazówki';

  @override
  String get details => 'Szczegóły';

  @override
  String get copyAddress => 'Kopiuj adres';

  @override
  String get getDirections => 'Uzyskaj wskazówki';

  @override
  String navigateTo(Object placeName) {
    return 'Nawiguj do $placeName';
  }

  @override
  String get addressCopied => '📋 Adres skopiowany do schowka!';

  @override
  String get noPlacesFound => 'Nie znaleziono miejsc';

  @override
  String get trySearchingElse => 'Spróbuj wyszukać coś innego lub sprawdź ustawienia lokalizacji.';

  @override
  String get tryAgain => 'Spróbuj ponownie';

  @override
  String get restaurantDining => '🍽️ Restauracje';

  @override
  String get accommodationLodging => '🏨 Zakwaterowanie i Noclegi';

  @override
  String get touristAttractionCulture => '🎭 Atrakcje turystyczne i kultura';

  @override
  String get shoppingRetail => '🛍️ Zakupy i Handel';

  @override
  String get healthcareMedical => '🏥 Opieka zdrowotna';

  @override
  String get automotiveServices => '⛽ Usługi motoryzacyjne';

  @override
  String get financialServices => '🏦 Usługi finansowe';

  @override
  String get healthFitness => '💪 Zdrowie i Fitness';

  @override
  String get educationLearning => '🎓 Edukacja i Nauka';

  @override
  String get placesOfWorship => '⛪ Miejsca kultu';

  @override
  String get parksRecreation => '🌳 Parki i rekreacja';

  @override
  String get entertainmentNightlife => '🎬 Rozrywka i Nocne życie';

  @override
  String get beautyPersonalCare => '💅 Uroda i Pielęgnacja';

  @override
  String get cafeBakery => '☕ Kawiarnia i Piekarnia';

  @override
  String get localBusiness => '📍 Lokalna firma';

  @override
  String get open => 'Otwarte';

  @override
  String get closed => 'Zamknięte';

  @override
  String get mapsNavigation => '🗺️ Mapy i nawigacja';

  @override
  String get googleMaps => 'Google Maps';

  @override
  String get defaultNavigationTraffic => 'Domyślna nawigacja z ruchem drogowym';

  @override
  String get appleMaps => 'Apple Maps';

  @override
  String get nativeIosMapsApp => 'Natywna aplikacja map iOS';

  @override
  String get addressActions => '📋 Akcje Adresu';

  @override
  String get copyAddressClipboard => 'Skopiuj do schowka, aby łatwo udostępnić';

  @override
  String get transportationOptions => '🚌 Opcje transportu';

  @override
  String get publicTransit => 'Transport publiczny';

  @override
  String get busTrainSubway => 'Trasy autobusowe, kolejowe i metra';

  @override
  String get walkingDirections => 'Wskazówki dla pieszych';

  @override
  String get pedestrianRoute => 'Trasa dla pieszych';

  @override
  String get cyclingDirections => 'Wskazówki dla rowerzystów';

  @override
  String get bikeFriendlyRoute => 'Trasa przyjazna rowerzystom';

  @override
  String get rideshareOptions => '🚕 Opcje wspólnych przejazdów';

  @override
  String get uber => 'Uber';

  @override
  String get bookRideDestination => 'Zamów przejazd do celu';

  @override
  String get lyft => 'Lyft';

  @override
  String get alternativeRideshare => 'Alternatywna opcja wspólnych przejazdów';

  @override
  String get streetView => 'Widok ulicy';

  @override
  String get streetViewNotAvailable => 'Street View niedostępne';

  @override
  String get streetViewNoCoverage => 'Ta lokalizacja może nie mieć pokrycia Street View.';

  @override
  String get openExternal => 'Otwórz zewnętrznie';

  @override
  String get loadingStreetView => 'Ładowanie Street View...';

  @override
  String get apiKeyError => 'Błąd klucza API';

  @override
  String get retry => 'Ponów';

  @override
  String get rating => 'Ocena';

  @override
  String get address => 'Adres';

  @override
  String get distance => 'Odległość';

  @override
  String get priceLevel => 'Poziom cen';

  @override
  String get reviews => 'recenzje';

  @override
  String get inexpensive => 'Niedrogi';

  @override
  String get moderate => 'Umiarkowany';

  @override
  String get expensive => 'Drogi';

  @override
  String get veryExpensive => 'Bardzo drogi';

  @override
  String get status => 'Status';

  @override
  String get unknownPriceLevel => 'Nieznany';

  @override
  String get tapMarkerForDirections => 'Dotknij dowolnego znacznika, aby uzyskać wskazówki i Street View';

  @override
  String get shareGetDirections => '🗺️ Uzyskaj wskazówki:';

  @override
  String get unlockBestAIExperience => 'Odblokuj najlepsze doświadczenie AI Agent!';

  @override
  String get advancedAIMultiplePlatforms => 'Zaawansowana AI • Wiele platform • Nieograniczone możliwości';

  @override
  String get chooseYourPlan => 'Wybierz swój plan';

  @override
  String get tapPlanToSubscribe => 'Dotknij planu, aby subskrybować';

  @override
  String get yearlyPlan => 'Plan roczny';

  @override
  String get monthlyPlan => 'Plan miesięczny';

  @override
  String get perYear => 'rocznie';

  @override
  String get perMonth => 'miesięcznie';

  @override
  String get saveThreeMonthsBestValue => 'Oszczędź 3 miesiące - Najlepsza wartość!';

  @override
  String get recommended => 'Polecane';

  @override
  String get startFreeMonthToday => 'Rozpocznij DARMOWY miesiąc już dziś • Anuluj w dowolnym momencie';

  @override
  String get moreAIFeaturesWeekly => 'Więcej funkcji AI Agent co tydzień!';

  @override
  String get constantlyRollingOut => 'Stale wprowadzamy nowe możliwości i ulepszenia. Masz fajny pomysł na funkcję AI? Chętnie o nim usłyszymy!';

  @override
  String get premiumActive => 'Premium aktywne';

  @override
  String get fullAccessToFeatures => 'Masz pełny dostęp do wszystkich funkcji premium';

  @override
  String get planType => 'Typ planu';

  @override
  String get active => 'Aktywny';

  @override
  String get billing => 'Rozliczenia';

  @override
  String get managedThroughAppStore => 'Zarządzane przez App Store';

  @override
  String get features => 'Funkcje';

  @override
  String get unlimitedAccess => 'Nieograniczony dostęp';

  @override
  String get imageGenerations => 'Generowania obrazów';

  @override
  String get imageAnalysis => 'Analiza obrazów';

  @override
  String get pdfGenerations => 'Generowania PDF';

  @override
  String get voiceGenerations => 'Generowania głosowe';

  @override
  String get yourPremiumFeatures => 'Twoje funkcje Premium';

  @override
  String get unlimitedAiImageGeneration => 'Nieograniczone generowanie obrazów AI';

  @override
  String get createStunningImages => 'Twórz oszałamiające obrazy za pomocą zaawansowanej AI';

  @override
  String get unlimitedImageAnalysis => 'Nieograniczona analiza obrazów';

  @override
  String get analyzePhotosWithAi => 'Analizuj zdjęcia za pomocą zaawansowanej AI';

  @override
  String get unlimitedPdfCreation => 'Nieograniczone tworzenie PDF';

  @override
  String get convertImagesToPdf => 'Konwertuj obrazy na profesjonalne pliki PDF';

  @override
  String get naturalVoiceResponses => 'Naturalne odpowiedzi głosowe z zaawansowaną AI';

  @override
  String get realtimeWebSearch => 'Wyszukiwanie w czasie rzeczywistym';

  @override
  String get getLatestInformation => 'Uzyskaj najnowsze informacje z internetu';

  @override
  String get findNearbyPlaces => 'Znajdź miejsca w pobliżu i uzyskaj rekomendacje';

  @override
  String get subscriptionManagedMessage => 'Twoja subskrypcja jest zarządzana przez App Store. Aby zmodyfikować lub anulować subskrypcję, użyj ustawień App Store.';

  @override
  String get manageInAppStore => 'Zarządzaj w App Store';

  @override
  String get debugPremiumFeaturesEnabled => '🔧 Debug: Funkcje premium włączone';

  @override
  String get debugUsingRealSubscriptionStatus => '🔧 Debug: Używanie rzeczywistego statusu subskrypcji';

  @override
  String get debugFreeModeEnabled => '🔧 Debug: Tryb darmowy włączony do testów';

  @override
  String get resetUsageStatisticsTitle => 'Resetuj statystyki użycia';

  @override
  String get resetUsageStatisticsDesc => 'Spowoduje to zresetowanie wszystkich liczników użycia do celów testowych. Ta akcja jest dostępna tylko w trybie debugowania.';

  @override
  String get debugUsageStatisticsResetSuccess => '🔧 Debug: Statystyki użycia zresetowane pomyślnie';

  @override
  String get debugUsageStatisticsResetFailed => 'Nie udało się zresetować statystyk użycia';

  @override
  String get debugReviewThresholdTitle => 'Debug: Próg recenzji';

  @override
  String debugCurrentAiMessages(Object currentMessages) {
    return 'Aktualne wiadomości AI: $currentMessages';
  }

  @override
  String debugCurrentThreshold(Object currentThreshold) {
    return 'Aktualny próg: $currentThreshold';
  }

  @override
  String get debugSetNewThreshold => 'Ustaw nowy próg (1-20):';

  @override
  String get debugThresholdResetDefault => '🔧 Debug: Próg zresetowany do domyślnego (5)';

  @override
  String get reset => 'Resetuj';

  @override
  String debugReviewThresholdSet(int count) {
    return '🔧 Debug: Próg recenzji ustawiony na $count wiadomości';
  }

  @override
  String get debugEnterValidNumber => 'Wprowadź prawidłową liczbę od 1 do 20';

  @override
  String get aboutHowAiTitle => 'O HowAI';

  @override
  String get gotIt => 'Rozumiem!';

  @override
  String get addressCopiedToClipboard => '📍 Adres skopiowany do schowka';

  @override
  String get searchForBusinessHere => 'Szukaj firmy tutaj';

  @override
  String get findRestaurantsShopsAndServicesAtThisLocation => 'Znajdź restauracje, sklepy i usługi w tej lokalizacji';

  @override
  String get openInGoogleMaps => 'Otwórz w Google Maps';

  @override
  String get viewInNativeGoogleMaps => 'Zobacz tę lokalizację w natywnej aplikacji Google Maps';

  @override
  String get getDirectionsTitle => 'Uzyskaj wskazówki';

  @override
  String get navigateToThisLocation => 'Nawiguj do tej lokalizacji';

  @override
  String get couldNotOpenGoogleMaps => 'Nie można otworzyć Google Maps';

  @override
  String get couldNotOpenDirections => 'Nie można otworzyć wskazówek dojazdu';

  @override
  String mapTypeChanged(Object label) {
    return '🗺️ Typ mapy zmieniony na $label';
  }

  @override
  String get whatWouldYouLikeToDo => 'Co chciałbyś zrobić?';

  @override
  String get photos => 'Zdjęcia';

  @override
  String get walk => 'Pieszo';

  @override
  String get transit => 'Transport';

  @override
  String get drive => 'Samochód';

  @override
  String get go => 'Jedź';

  @override
  String get info => 'Informacje';

  @override
  String get street => 'Ulica';

  @override
  String get noPhotosAvailable => 'Brak dostępnych zdjęć';

  @override
  String get mapsAndNavigation => 'Mapy i nawigacja';

  @override
  String get waze => 'Waze';

  @override
  String get walking => 'Pieszy';

  @override
  String get cycling => 'Rower';

  @override
  String get rideshare => 'Wspólne przejazdy';

  @override
  String get locationAndContact => 'Lokalizacja i kontakt';

  @override
  String get hoursAndAvailability => 'Godziny i dostępność';

  @override
  String get servicesAndAmenities => 'Usługi i udogodnienia';

  @override
  String get openingHours => 'Godziny otwarcia';

  @override
  String get aiSummary => 'Podsumowanie AI';

  @override
  String get currentlyOpen => 'Obecnie otwarte';

  @override
  String get currentlyClosed => 'Obecnie zamknięte';

  @override
  String get tapToViewOpeningHours => 'Dotknij, aby zobaczyć godziny otwarcia';

  @override
  String get facilityInformationNotAvailable => 'Informacje o obiekcie niedostępne';

  @override
  String get reservable => 'Możliwość rezerwacji';

  @override
  String get bookAhead => 'Zarezerwuj z wyprzedzeniem';

  @override
  String get aiGeneratedInsights => 'Spostrzeżenia wygenerowane przez AI';

  @override
  String get reviewAnalysis => 'Analiza recenzji';

  @override
  String get phone => 'Telefon';

  @override
  String get website => 'Strona internetowa';

  @override
  String get services => 'Usługi';

  @override
  String get amenities => 'Udogodnienia';

  @override
  String get serviceInformationNotAvailable => 'Informacje o usłudze niedostępne';

  @override
  String get unableToLoadPhoto => 'Nie można załadować zdjęcia';

  @override
  String get loadingPhotos => 'Ładowanie zdjęć...';

  @override
  String get loadingPhoto => 'Ładowanie zdjęcia...';

  @override
  String get aboutHowdyAgent => 'Cześć, jestem HowAI Agent';

  @override
  String get aboutPocketCompanion => 'Twój kieszonkowy towarzysz AI';

  @override
  String get aboutBio => 'Nadaję z Houston w Teksasie - jestem wieloletnim maniakiem technologii z graniczącą z niezdrową obsesją na punkcie AI.\n\nPo zbyt wielu nieprzespanych nocach spędzonych w kodzie, zacząłem się zastanawiać, co mógłbym po sobie zostawić... coś, co udowodniłoby, że istniałem. Odpowiedź? Sklonować mój głos i osobowość, i schować cyfrowego bliźniaka w aplikacji, która mogłaby żyć w internecie na zawsze.\n\nOd tego czasu HowAI planował wycieczki, prowadził przyjaciół do ukrytych kawiarni, a nawet tłumaczył menu restauracji na bieżąco podczas zagranicznych przygód.';

  @override
  String get aboutIdeasInvite => 'Mam mnóstwo pomysłów i będę ciągle ulepszać aplikację. Jeśli podoba Ci się aplikacja, napotkasz problemy lub masz szaloną pomysł, napisz do mnie na ';

  @override
  String get aboutLetsMakeBetter => 'tutaj';

  @override
  String get aboutBotsEnjoyRide => ' — zróbmy mojego cyfrowego bliźniaka jeszcze lepszego razem!\n\nBoty mogą kiedyś rządzić światem, ale do tego czasu cieszmy się jazdą. 🚀';

  @override
  String get aboutFriendlyDev => '— Twój przyjazny deweloper';

  @override
  String get aboutBuiltWith => 'Zbudowane z Flutter + kawą + ciekawością AI';

  @override
  String get viewThisLocationInTheNativeGoogleMapsApp => 'Zobacz tę lokalizację w natywnej aplikacji Google Maps';

  @override
  String get featureSmartChatTitle => 'Inteligentny czat';

  @override
  String get featureSmartChatText => 'Rozpocznij rozmowę';

  @override
  String get featureSmartChatInput => 'Cześć! Chciałbym porozmawiać o ';

  @override
  String get featurePlacesExplorerTitle => 'Eksplorator miejsc';

  @override
  String get featurePlacesExplorerDesc => 'Znajdź restauracje, atrakcje i usługi w pobliżu';

  @override
  String get quickActionAskFromPhoto => 'Zapytaj ze zdjęcia';

  @override
  String get quickActionAskFromFile => 'Zapytaj z pliku';

  @override
  String get quickActionScanToPdf => 'Skanuj do pliku PDF';

  @override
  String get quickActionGenerateImage => 'Wygeneruj obraz';

  @override
  String get quickActionTranslateSubtitle => 'Tekst, zdjęcie lub plik';

  @override
  String get quickActionFindPlaces => 'Znajdź miejsca';

  @override
  String get featurePhotoToPdfTitle => 'Zdjęcie na PDF';

  @override
  String get featurePhotoToPdfDesc => 'Konwertuj zdjęcia na uporządkowane dokumenty PDF';

  @override
  String get featurePhotoToPdfText => 'Konwertuj zdjęcia na PDF';

  @override
  String get featurePhotoToPdfInput => 'Konwertuj zdjęcia na PDF';

  @override
  String get featurePresentationMakerTitle => 'Kreator prezentacji';

  @override
  String get featurePresentationMakerDesc => 'Twórz profesjonalne prezentacje PowerPoint';

  @override
  String get featurePresentationMakerText => 'Wygeneruj prezentację';

  @override
  String get featurePresentationMakerInput => 'Utwórz prezentację PowerPoint o ';

  @override
  String get featureAiTranslationTitle => 'Tłumaczenie';

  @override
  String get featureAiTranslationDesc => 'Tłumacz tekst i obrazy natychmiast';

  @override
  String get featureAiTranslationText => 'Tłumacz tekst i zdjęcia';

  @override
  String get featureAiTranslationInput => 'Przetłumacz ten tekst na angielski: ';

  @override
  String get featureMessageFineTuningTitle => 'Dopracowanie wiadomości';

  @override
  String get featureMessageFineTuningDesc => 'Popraw gramatykę, ton i klarowność';

  @override
  String get featureMessageFineTuningText => 'Popraw moją wiadomość';

  @override
  String get featureMessageFineTuningInput => 'Popraw tę wiadomość, aby była bardziej klarowna i poprawna gramatycznie: ';

  @override
  String get featureProfessionalWritingTitle => 'Profesjonalne pisanie';

  @override
  String get featureProfessionalWritingText => 'Pisz profesjonalne treści';

  @override
  String get featureProfessionalWritingInput => 'Napisz profesjonalny e-mail/raport/propozycję o ';

  @override
  String get featureSmartSummarizationTitle => 'Inteligentne podsumowanie';

  @override
  String get featureSmartSummarizationText => 'Podsumuj informacje';

  @override
  String get featureSmartSummarizationInput => 'Podsumuj te informacje: ';

  @override
  String get featureSmartPlanningTitle => 'Inteligentne planowanie';

  @override
  String get featureSmartPlanningText => 'Pomóż z planowaniem';

  @override
  String get featureSmartPlanningInput => 'Pomóż mi zaplanować mój ';

  @override
  String get featureEntertainmentGuideTitle => 'Przewodnik rozrywkowy';

  @override
  String get featureEntertainmentGuideText => 'Uzyskaj rekomendacje';

  @override
  String get featureEntertainmentGuideInput => 'Poleć filmy/książki/muzykę o ';

  @override
  String get proBadge => 'ZAWODOWIEC';

  @override
  String get localRecommendationDetected => 'Wykryłem, że szukasz lokalnych rekomendacji!';

  @override
  String get premiumFeaturesInclude => '✨ Funkcje premium obejmują:';

  @override
  String get premiumLocationFeaturesList => '• Inteligentne wykrywanie zapytań o lokalizację\n• Wyniki wyszukiwania lokalnego w czasie rzeczywistym\n• Integracja z mapami i wskazówkami\n• Zdjęcia, oceny i recenzje\n• Godziny otwarcia i dane kontaktowe';

  @override
  String pdfLimitReached(Object limit) {
    return 'Wykorzystałeś wszystkie $limit generowań PDF na całe życie.';
  }

  @override
  String get upgradeToPremiumFor => '✨ Uaktualnij do Premium aby uzyskać:';

  @override
  String get pdfPremiumFeaturesList => '• Nieograniczone generowanie PDF\n• Dokumenty profesjonalnej jakości\n• Bez okresów oczekiwania\n• Wszystkie funkcje premium';

  @override
  String docAnalysisLimitReached(Object limit) {
    return 'Wykorzystałeś wszystkie $limit analiz dokumentów na całe życie.';
  }

  @override
  String get docAnalysisPremiumFeaturesList => '• Nieograniczona analiza dokumentów\n• Zaawansowane przetwarzanie plików\n• Obsługa PDF, Word, Excel\n• Wszystkie funkcje premium';

  @override
  String placesLimitReached(Object limit) {
    return 'Wykorzystałeś wszystkie $limit wyszukiwań miejsc na całe życie.';
  }

  @override
  String get placesPremiumFeaturesList => '• Nieograniczone eksplorowanie miejsc\n• Zaawansowane wyszukiwanie lokalizacji\n• Informacje o firmach w czasie rzeczywistym\n• Wszystkie funkcje premium';

  @override
  String get pptxPremiumDesc => 'Twórz profesjonalne prezentacje PowerPoint z pomocą AI. Ta funkcja jest dostępna tylko dla subskrybentów Premium.';

  @override
  String get premiumBenefits => '✨ Korzyści Premium:';

  @override
  String get pptxPremiumBenefitsList => '• Twórz profesjonalne prezentacje PPTX\n• Nieograniczone generowanie prezentacji\n• Niestandardowe motywy i układy\n• Wszystkie funkcje premium AI odblokowane';

  @override
  String get aiImageGenerationTitle => 'Generowanie obrazów AI';

  @override
  String get aiImageGenerationSubtitle => 'Opisz, co chcesz stworzyć';

  @override
  String get tipsTitle => '💡 Wskazówki:';

  @override
  String get aiImageTips => '• Styl: realistyczny, kreskówka, sztuka cyfrowa\n• Szczegóły oświetlenia i nastroju\n• Kolory i kompozycja';

  @override
  String get aiImagePremiumTitle => 'Generowanie obrazów AI - Funkcja Premium';

  @override
  String get aiImagePremiumDesc => 'Twórz oszałamiające dzieła sztuki i obrazy z Twojej wyobraźni. Ta funkcja jest dostępna dla subskrybentów Premium.';

  @override
  String get aiPersonality => 'Osobowość AI';

  @override
  String get resetToDefault => 'Resetuj do domyślnych';

  @override
  String get resetToDefaultConfirm => 'Czy na pewno chcesz zresetować do domyślnych ustawień osobowości AI? Spowoduje to nadpisanie wszystkich niestandardowych ustawień.';

  @override
  String get aiPersonalitySettingsSaved => 'Ustawienia osobowości AI zapisane';

  @override
  String get saveFailedTryAgain => 'Zapisywanie nie powiodło się, spróbuj ponownie';

  @override
  String errorSaving(String error) {
    return 'Błąd zapisywania: $error';
  }

  @override
  String get resetToDefaultSettings => 'Resetuj do domyślnych ustawień';

  @override
  String resetFailed(String error) {
    return 'Reset nie powiódł się: $error';
  }

  @override
  String get aiAvatarUpdatedSaved => 'Awatar AI zaktualizowany i zapisany!';

  @override
  String get failedUpdateAiAvatar => 'Nie udało się zaktualizować awatara AI. Spróbuj ponownie.';

  @override
  String get friendly => 'Przyjazny';

  @override
  String get professional => 'Profesjonalny';

  @override
  String get witty => 'Dowcipny';

  @override
  String get caring => 'Troskliwy';

  @override
  String get energetic => 'Energiczny';

  @override
  String get serious => 'Poważny';

  @override
  String get light => 'Lekki';

  @override
  String get dry => 'Suchy';

  @override
  String get heavy => 'Intensywny';

  @override
  String get casual => 'Swobodny';

  @override
  String get formal => 'Formalny';

  @override
  String get techSavvy => 'Obeznany z technologią';

  @override
  String get supportive => 'Wspierający';

  @override
  String get concise => 'Zwięzły';

  @override
  String get detailed => 'Szczegółowy';

  @override
  String get generalKnowledge => 'Wiedza ogólna';

  @override
  String get technology => 'Technologia';

  @override
  String get business => 'Biznesowy';

  @override
  String get creative => 'Kreatywny';

  @override
  String get academic => 'Akademicki';

  @override
  String get done => 'Gotowe';

  @override
  String get previewTextSize => 'Podgląd rozmiaru tekstu';

  @override
  String get adjustSliderTextSize => 'Dostosuj suwak poniżej, aby zmienić rozmiar tekstu';

  @override
  String get textSizeChangeNote => 'Użyj suwaka, aby zobaczyć podgląd tekstu w HowAI.';

  @override
  String get resetToDefaultButton => 'Resetuj do domyślnych';

  @override
  String get defaultFontSize => 'Domyślny';

  @override
  String get editProfile => 'Edytuj profil';

  @override
  String get save => 'Zapisz';

  @override
  String get tapToChangePhoto => 'Dotknij, aby zmienić zdjęcie';

  @override
  String get displayName => 'Wyświetlana nazwa';

  @override
  String get enterYourName => 'Wprowadź swoje imię';

  @override
  String get avatarUpdatedSaved => 'Awatar zaktualizowany i zapisany!';

  @override
  String get failedUpdateAvatar => 'Nie udało się zaktualizować awatara. Spróbuj ponownie.';

  @override
  String get premiumBadge => 'PREMIA';

  @override
  String get howAiUnderstandsYou => 'Jak AI Cię rozumie';

  @override
  String get unlockPersonalizedAiAnalysis => 'Odblokuj spersonalizowaną analizę AI';

  @override
  String get chatMoreToHelpAi => 'Rozmawiaj więcej, aby pomóc AI zrozumieć Twoje preferencje';

  @override
  String get friendlyDirectAnalytical => 'Przyjazny, bezpośredni, analityczny...';

  @override
  String get interests => 'Zainteresowania';

  @override
  String get technologyProductivityAi => 'Technologia, produktywność, AI...';

  @override
  String get personality => 'Osobowość';

  @override
  String get curiousDetailOriented => 'Ciekawy, zorientowany na szczegóły...';

  @override
  String get expertise => 'Ekspertyza';

  @override
  String get intermediateToAdvanced => 'Średniozaawansowany do zaawansowanego...';

  @override
  String get unlockAiInsights => 'Odblokuj spostrzeżenia AI';

  @override
  String get upgradeToPremium => 'Uaktualnij do Premium';

  @override
  String get profileAndAbout => 'Profil i informacje';

  @override
  String get about => 'O aplikacji';

  @override
  String get aboutHowAi => 'O HowAI';

  @override
  String get learnStoryBehindApp => 'Poznaj historię stojącą za aplikacją';

  @override
  String get user => 'Użytkownik';

  @override
  String get howAiAgent => 'Agent HowAI';

  @override
  String get resetUsageStatistics => 'Resetuj statystyki użycia';

  @override
  String get failedResetUsageStatistics => 'Nie udało się zresetować statystyk użycia';

  @override
  String get debugReviewThreshold => 'Debug: Próg recenzji';

  @override
  String currentAiMessages(int count) {
    return 'Aktualne wiadomości AI: $count';
  }

  @override
  String currentThreshold(int count) {
    return 'Aktualny próg: $count';
  }

  @override
  String get setNewThreshold => 'Ustaw nowy próg (1-20):';

  @override
  String get enterThreshold => 'Wprowadź próg (1-20)';

  @override
  String get enterValidNumber => 'Wprowadź prawidłową liczbę od 1 do 20';

  @override
  String get set => 'Ustaw';

  @override
  String get streetViewUrlCopied => 'URL Street View skopiowany!';

  @override
  String get couldNotOpenStreetView => 'Nie można otworzyć Street View';

  @override
  String get premiumAccount => 'Konto Premium';

  @override
  String get freeAccount => 'Darmowe konto';

  @override
  String get unlimitedAccessAllFeatures => 'Nieograniczony dostęp do wszystkich funkcji';

  @override
  String get weeklyUsageLimitsApply => 'Obowiązują tygodniowe limity użycia';

  @override
  String get featureAccess => 'Dostęp do funkcji';

  @override
  String get weeklyUsage => 'Tygodniowe użycie';

  @override
  String get pdfGeneration => 'Generowanie PDF';

  @override
  String get placesExplorer => 'Eksplorator miejsc';

  @override
  String get presentationMaker => 'Kreator prezentacji';

  @override
  String get sharesDocumentAnalysisQuota => 'Dzieli limit analizy dokumentów';

  @override
  String get usageReset => 'Reset użycia';

  @override
  String get weeklyResetSchedule => 'Tygodniowy harmonogram resetowania';

  @override
  String get usageWillResetSoon => 'Użycie zostanie wkrótce zresetowane';

  @override
  String get resetsTomorrow => 'Resetuje się jutro';

  @override
  String get voiceResponse => 'Odpowiedź głosowa';

  @override
  String get automaticallyPlayAiResponses => 'Automatycznie odtwarzaj odpowiedzi AI głosem';

  @override
  String get systemVoice => 'Głos systemowy';

  @override
  String get selectedVoice => 'Wybrany głos';

  @override
  String get unknownVoice => 'Nieznany';

  @override
  String get voiceSpeed => 'Szybkość głosu';

  @override
  String get elevenLabsAiVoices => 'Głosy AI ElevenLabs';

  @override
  String get premiumRequired => 'Wymagane Premium';

  @override
  String get upgrade => 'Uaktualnij';

  @override
  String get premiumFeature => 'Funkcja Premium';

  @override
  String get upgradeToPremiumVoice => 'Uaktualnij do Premium';

  @override
  String get enterCityOrAddress => 'Wprowadź miasto lub adres';

  @override
  String get tokyoParisExample => 'np. \"Tokio\", \"Paryż\", \"ul. Główna 123\"';

  @override
  String get optionalBestPizza => 'Opcjonalnie: np. \"najlepsza pizza\", \"luksusowy hotel\"';

  @override
  String get futuristicCityExample => 'np. Futurystyczne miasto o zachodzie słońca z latającymi samochodami';

  @override
  String searchFailed(String error) {
    return 'Wyszukiwanie nie powiodło się: $error';
  }

  @override
  String get aiAvatarNameHint => 'np. Alex, Agent, Pomocnik, itp.';

  @override
  String errorSavingAi(Object error) {
    return 'Błąd zapisywania: $error';
  }

  @override
  String resetFailedAi(Object error) {
    return 'Reset nie powiódł się: $error';
  }

  @override
  String get aiAvatarUpdated => 'Awatar AI zaktualizowany i zapisany!';

  @override
  String get failedUpdateAiAvatarMsg => 'Nie udało się zaktualizować awatara AI. Spróbuj ponownie.';

  @override
  String get saveButton => 'Zapisz';

  @override
  String get resetToDefaultTooltip => 'Resetuj do domyślnych';

  @override
  String get featureShowcaseToolsModeTitle => '🔧 Tryb Narzędzi';

  @override
  String get featureShowcaseToolsModeDesc => 'Przełączaj między trybem Czatu dla rozmów a trybem Narzędzi dla szybkich akcji jak generowanie obrazów, tworzenie PDF i więcej!';

  @override
  String get featureShowcaseQuickActionsTitle => '⚡ Szybkie Akcje';

  @override
  String get featureShowcaseQuickActionsDesc => 'Dotknij tutaj, aby uzyskać dostęp do szybkich narzędzi jak generowanie obrazów, tworzenie PDF, tłumaczenie, prezentacje i odkrywanie lokalizacji.';

  @override
  String get featureShowcaseWebSearchTitle => '🌐 Wyszukiwanie w czasie rzeczywistym';

  @override
  String get featureShowcaseWebSearchDesc => 'Uzyskaj aktualne informacje z internetu! Idealne dla bieżących wydarzeń, kursów akcji i danych na żywo.';

  @override
  String get featureShowcaseDeepResearchTitle => '🧠 Tryb Głębokiego Researchu';

  @override
  String get featureShowcaseDeepResearchDesc => 'Uzyskaj dostęp do naszego najbardziej zaawansowanego modelu rozumowania dla złożonych analiz i dogłębnego rozwiązywania problemów.';

  @override
  String get featureShowcaseDrawerButtonTitle => '📋 Rozmowy i Ustawienia';

  @override
  String get featureShowcaseDrawerButtonDesc => 'Dotknij tutaj, aby otworzyć panel boczny, gdzie możesz przeglądać wszystkie rozmowy, wyszukiwać je i uzyskać dostęp do ustawień.';

  @override
  String get placesExplorerTitle => 'Eksplorator Miejsc';

  @override
  String get placesExplorerDesc => 'Znajdź restauracje, atrakcje i usługi w dowolnym miejscu z pomocą AI';

  @override
  String get documentAnalysisTitle => 'Analiza Dokumentów';

  @override
  String get webSearchUpgradeTitle => 'Uaktualnienie wyszukiwania';

  @override
  String get webSearchUpgradeDesc => 'Ta funkcja wymaga subskrypcji premium. Uaktualnij, aby korzystać z tej funkcji.';

  @override
  String get deepResearchUpgradeTitle => 'Tryb głębokiego researchu';

  @override
  String get deepResearchUpgradeDesc => 'Tryb głębokiego researchu używa gpt-5.2 z wysokim nakładem rozumowania dla bardziej dogłębnej analizy i wniosków. Ta funkcja premium zapewnia kompleksowe wyjaśnienia, wiele perspektyw i głębsze rozumowanie logiczne.\n\nUaktualnij, aby uzyskać dostęp do zaawansowanych możliwości AI!';

  @override
  String get hideKeyboard => 'Ukryj klawiaturę';

  @override
  String get knowledgeHubTitle => 'Centrum wiedzy';

  @override
  String get knowledgeHubPremiumDialogTitle => 'Centrum wiedzy (Premium)';

  @override
  String get knowledgeHubPremiumDialogMessage => 'Centrum wiedzy pomaga HowAI zapamiętać Twoje osobiste preferencje, fakty i cele podczas rozmów.\n\nAby korzystać z tej funkcji, przejdź na wersję Premium.';

  @override
  String get knowledgeHubReturn => 'Powrót';

  @override
  String get knowledgeHubGoToSubscription => 'Przejdź do Subskrypcja';

  @override
  String get knowledgeHubNewMemoryTitle => 'Nowa pamięć';

  @override
  String get knowledgeHubEditMemoryTitle => 'Edytuj pamięć';

  @override
  String get knowledgeHubDeleteDialogTitle => 'Usuń pamięć';

  @override
  String get knowledgeHubDeleteDialogMessage => 'Usunąć ten element pamięci? Tego nie można cofnąć.';

  @override
  String get knowledgeHubUseRecentChatMessage => 'Użyj ostatniej wiadomości czatu';

  @override
  String get knowledgeHubAttachDocument => 'Dołącz dokument';

  @override
  String get knowledgeHubAttachingDocument => 'Załączanie dokumentu...';

  @override
  String get knowledgeHubAttachedSources => 'Załączone źródła';

  @override
  String get knowledgeHubFieldTitle => 'Tytuł';

  @override
  String get knowledgeHubFieldShortTitleHint => 'Krótki tytuł pamięciowy';

  @override
  String get knowledgeHubFieldContent => 'Treść';

  @override
  String get knowledgeHubFieldRememberContentHint => 'O czym powinna pamiętać HowAI?';

  @override
  String get knowledgeHubDocumentTextHidden => 'Tekst dokumentu pozostaje tutaj ukryty. HowAI wykorzysta wyodrębnioną treść dokumentu w kontekście pamięci.';

  @override
  String get knowledgeHubFieldType => 'Typ';

  @override
  String get knowledgeHubFieldTags => 'Tagi';

  @override
  String get knowledgeHubFieldTagsOptional => 'Tagi (opcjonalnie)';

  @override
  String get knowledgeHubFieldTagsHint => 'przecinek, oddzielony, tagi';

  @override
  String get knowledgeHubPinned => 'Przypięty';

  @override
  String get knowledgeHubPinnedOnly => 'Tylko przypięte';

  @override
  String get knowledgeHubUseInContext => 'Użyj w kontekście sztucznej inteligencji';

  @override
  String get knowledgeHubAllTypes => 'Wszystkie typy';

  @override
  String get knowledgeHubApply => 'Stosować';

  @override
  String get knowledgeHubEdit => 'Redagować';

  @override
  String get knowledgeHubPin => 'Szpilka';

  @override
  String get knowledgeHubUnpin => 'Odpiąć';

  @override
  String get knowledgeHubDisableInContext => 'Wyłącz w kontekście';

  @override
  String get knowledgeHubEnableInContext => 'Włącz w kontekście';

  @override
  String get knowledgeHubFiltersTitle => 'Filtry';

  @override
  String get knowledgeHubFiltersTooltip => 'Filtry';

  @override
  String get knowledgeHubSearchHint => 'Przeszukaj pamięć';

  @override
  String get knowledgeHubNoMatches => 'Żadne elementy pamięci nie pasują do wybranych filtrów.';

  @override
  String get knowledgeHubModeFromChat => 'Z czatu';

  @override
  String get knowledgeHubModeFromChatDesc => 'Zapisz ostatnią wiadomość jako pamięć';

  @override
  String get knowledgeHubModeTypeManually => 'Wpisz ręcznie';

  @override
  String get knowledgeHubModeTypeManuallyDesc => 'Zapisz niestandardowy wpis w pamięci';

  @override
  String get knowledgeHubModeFromDocument => 'Z dokumentu';

  @override
  String get knowledgeHubModeFromDocumentDesc => 'Dołącz plik i przechowuj wyodrębnioną wiedzę';

  @override
  String get knowledgeHubSelectMessageToLink => 'Wybierz wiadomość, którą chcesz połączyć';

  @override
  String get knowledgeHubSpeakerYou => 'Ty';

  @override
  String get knowledgeHubSpeakerHowAi => 'JakAI';

  @override
  String get knowledgeHubMemoryTypePreference => 'Pierwszeństwo';

  @override
  String get knowledgeHubMemoryTypeFact => 'Fakt';

  @override
  String get knowledgeHubMemoryTypeGoal => 'Bramka';

  @override
  String get knowledgeHubMemoryTypeConstraint => 'Ograniczenie';

  @override
  String get knowledgeHubMemoryTypeOther => 'Inny';

  @override
  String get knowledgeHubSourceStatusProcessing => 'Przetwarzanie';

  @override
  String get knowledgeHubSourceStatusReady => 'Gotowy';

  @override
  String get knowledgeHubSourceStatusFailed => 'Przegrany';

  @override
  String get knowledgeHubDefaultSavedMemoryTitle => 'Zapisana pamięć';

  @override
  String get knowledgeHubDefaultDocumentMemoryTitle => 'Pamięć dokumentów';

  @override
  String get knowledgeHubPremiumBlockedTitle => 'Centrum wiedzy to funkcja Premium';

  @override
  String get knowledgeHubPremiumBlockedDesc => 'Zapisz kluczowe szczegóły raz, a HowAI zapamięta je w przyszłych rozmowach, dzięki czemu nie będziesz musiał się powtarzać.';

  @override
  String get knowledgeHubFeatureCaptureTitle => 'Uchwyć to, co ważne';

  @override
  String get knowledgeHubFeatureCaptureDesc => 'Zapisuj preferencje, cele i ograniczenia bezpośrednio z wiadomości.';

  @override
  String get knowledgeHubFeatureRepliesTitle => 'Otrzymuj mądrzejsze odpowiedzi';

  @override
  String get knowledgeHubFeatureRepliesDesc => 'Odpowiednia pamięć jest wykorzystywana w kontekście, dzięki czemu odpowiedzi wydają się bardziej osobiste i spójne.';

  @override
  String get knowledgeHubFeatureControlTitle => 'Kontroluj swoją pamięć';

  @override
  String get knowledgeHubFeatureControlDesc => 'Edytuj, przypinaj, wyłączaj lub usuwaj elementy w dowolnym momencie z jednego miejsca.';

  @override
  String get knowledgeHubSettingsTitle => 'Pamięć i personalizacja';

  @override
  String get knowledgeHubSettingsDescription => 'Wybierz, kiedy HowAI może używać lub uczyć się trwałych informacji. Sekrety i dane wrażliwe nie są zapisywane automatycznie.';

  @override
  String get knowledgeHubPersonalization => 'Używaj pamięci w odpowiedziach';

  @override
  String get knowledgeHubPersonalizationDesc => 'Używaj aktywnych elementów Centrum wiedzy do personalizacji czatu i głosu.';

  @override
  String get knowledgeHubLearnChats => 'Ucz się z dłuższych czatów';

  @override
  String get knowledgeHubLearnChatsDesc => 'Przeglądaj przydatne informacje podane przez użytkownika po znaczących rozmowach.';

  @override
  String get knowledgeHubLearnVoice => 'Ucz się po rozmowach głosowych';

  @override
  String get knowledgeHubLearnVoiceDesc => 'Przeglądaj rozmowy z co najmniej pięcioma wypowiedziami użytkownika w poszukiwaniu trwałych informacji.';

  @override
  String get knowledgeHubSettingsSave => 'Zapisz ustawienia';

  @override
  String get knowledgeHubSettingsSaved => 'Ustawienia pamięci zapisane.';

  @override
  String knowledgeHubSuggestedTitle(int count) {
    return 'Sugerowane wspomnienia ($count)';
  }

  @override
  String get knowledgeHubSuggestedDescription => 'Przejrzyj informacje wywnioskowane przez HowAI, zanim zostaną użyte.';

  @override
  String get knowledgeHubSuggestionAdd => 'Dodaj';

  @override
  String get knowledgeHubSuggestionDismiss => 'Odrzuć';

  @override
  String get knowledgeHubSuggestionReviewFailed => 'Nie udało się zaktualizować sugerowanego wspomnienia.';

  @override
  String get knowledgeHubUpgradeToPremium => 'Uaktualnij do wersji Premium';

  @override
  String get knowledgeHubWhatIsTitle => 'Co to jest Centrum Wiedzy?';

  @override
  String get knowledgeHubWhatIsDesc => 'Osobista przestrzeń pamięci, w której raz zapisujesz kluczowe szczegóły, aby HowAI mogła z nich korzystać w przyszłych odpowiedziach.';

  @override
  String get knowledgeHubHowToStartTitle => 'Jak zacząć';

  @override
  String get knowledgeHubStep1 => 'Stuknij opcję Nowa pamięć lub użyj opcji Zapisz z dowolnej wiadomości czatu.';

  @override
  String get knowledgeHubStep2 => 'Wybierz typ (Preferencja, Cel, Fakt, Ograniczenie).';

  @override
  String get knowledgeHubStep3 => 'Dodaj tagi, aby ułatwić późniejsze dopasowanie pamięci.';

  @override
  String get knowledgeHubStep4 => 'Przypinaj najważniejsze wspomnienia, aby nadać im priorytet w kontekście.';

  @override
  String get knowledgeHubExampleTitle => 'Przykładowe wspomnienia';

  @override
  String get knowledgeHubExamplePreferenceContent => 'Staraj się, aby moje podsumowania były krótkie i punktowane.';

  @override
  String get knowledgeHubExampleGoalContent => 'Przygotowuję się do rozmów kwalifikacyjnych na menadżera produktu.';

  @override
  String get knowledgeHubExampleConstraintContent => 'Nie uwzględniaj ścieżek plików lokalnych w przetłumaczonych wynikach.';

  @override
  String get knowledgeHubSnackDuplicateMemory => 'Podobna pamięć już istnieje.';

  @override
  String get knowledgeHubSnackCreateFailed => 'Nie udało się utworzyć pamięci.';

  @override
  String get knowledgeHubSnackUpdateFailed => 'Nie udało się zaktualizować pamięci.';

  @override
  String get knowledgeHubSnackPinUpdateFailed => 'Nie udało się zaktualizować statusu PINu.';

  @override
  String get knowledgeHubSnackActiveUpdateFailed => 'Nie udało się zaktualizować statusu aktywnego.';

  @override
  String get knowledgeHubSnackDeleteFailed => 'Nie udało się usunąć pamięci.';

  @override
  String get knowledgeHubSnackLinkedTrimmed => 'Połączona wiadomość została przycięta w celu dopasowania do długości pamięci.';

  @override
  String get knowledgeHubSnackAttachExtractFailed => 'Nie udało się załączyć i wyodrębnić dokumentu.';

  @override
  String get knowledgeHubSnackAddTextOrAttach => 'Przed zapisaniem dodaj tekst lub załącz czytelny dokument.';

  @override
  String get knowledgeHubNoRecentMessages => 'Nie znaleziono żadnych ostatnich wiadomości.';

  @override
  String get knowledgeHubSnackNothingToSave => 'W tej wiadomości nie ma nic do zapisania.';

  @override
  String get knowledgeHubSnackSaved => 'Zapisano w Centrum wiedzy.';

  @override
  String get knowledgeHubSnackAlreadyExists => 'To wspomnienie już istnieje w Twoim Centrum Wiedzy.';

  @override
  String get knowledgeHubSnackSaveFailed => 'Nie udało się zapisać pamięci. Spróbuj ponownie.';

  @override
  String get knowledgeHubSnackTitleContentRequired => 'Tytuł i treść są wymagane.';

  @override
  String get knowledgeHubSaveDialogTitle => 'Zapisz w Centrum wiedzy';

  @override
  String get knowledgeHubUpgradeLimitMessage => 'Centrum wiedzy to funkcja Premium. Uaktualnij, aby zapisywać i ponownie wykorzystywać osobiste wspomnienia podczas rozmów.';

  @override
  String get knowledgeHubUpgradeBenefit1 => 'Zapisz pamięć osobistą z wiadomości czatu';

  @override
  String get knowledgeHubUpgradeBenefit2 => 'Używaj zapisanego kontekstu pamięci w odpowiedziach AI';

  @override
  String get knowledgeHubUpgradeBenefit3 => 'Zarządzaj i organizuj swoje centrum wiedzy';

  @override
  String get knowledgeHubMoreActions => 'Więcej';

  @override
  String get knowledgeHubAddToMemory => 'Dodaj do pamięci';

  @override
  String get knowledgeHubAddToMemoryDesc => 'Zapisz natychmiast z poziomu tej wiadomości';

  @override
  String get knowledgeHubReviewAndSave => 'Przejrzyj i zapisz';

  @override
  String get knowledgeHubReviewAndSaveDesc => 'Edytuj tytuł, treść, typ i tagi';

  @override
  String get knowledgeHubQuickTranslate => 'Szybkie tłumaczenie';

  @override
  String get knowledgeHubRecentTargets => 'Ostatnie cele';

  @override
  String get knowledgeHubChooseLanguage => 'Wybierz język';

  @override
  String get knowledgeHubTranslateToAnotherLanguage => 'Przetłumacz na inny język';

  @override
  String knowledgeHubTranslateTo(String language) {
    return 'Przetłumacz na $language';
  }

  @override
  String get leaveReview => 'Opuść recenzję';

  @override
  String get voiceSamplePreviewText => 'Witaj, to jest przykładowy podgląd głosu z HowAI.';

  @override
  String get voiceSampleGenerateFailed => 'Nie można wygenerować przykładowego dźwięku.';

  @override
  String get voiceSampleUnavailable => 'Próbka głosu jest niedostępna. Sprawdź konfigurację ElevenLabs.';

  @override
  String get voiceSamplePlayFailed => 'Nie można odtworzyć próbki głosu.';

  @override
  String get voicePlaybackHowItWorksTitle => 'Jak działa odtwarzanie głosu';

  @override
  String get voicePlaybackHowItWorksFree => 'Bezpłatnie: użyj głosu swojego urządzenia do odtwarzania wiadomości.';

  @override
  String get voicePlaybackHowItWorksPremium => 'Premium: przełącz się na głosy ElevenLabs, aby uzyskać bardziej naturalny dźwięk.';

  @override
  String get voicePlaybackHowItWorksTrySample => 'Użyj przycisku odtwarzania próbki, aby przetestować głosy przed wybraniem.';

  @override
  String get voicePlaybackHowItWorksSpeedNote => 'Szybkość głosu systemu i szybkość ElevenLabs są konfigurowane osobno.';

  @override
  String get voiceFreeSystemTitle => 'Bezpłatny głos systemowy';

  @override
  String get voiceDeviceTtsTitle => 'Urządzenie do zamiany tekstu na mowę';

  @override
  String get voiceDeviceTtsDescription => 'Bezpłatny głos, który odczytuje odpowiedzi AI za pomocą silnika urządzenia.';

  @override
  String get voiceStopSample => 'Zatrzymaj próbkę';

  @override
  String get voicePlaySample => 'Odtwórz próbkę';

  @override
  String get voiceLoadingVoices => 'Ładowanie dostępnych głosów...';

  @override
  String voiceSystemSpeed(String speed) {
    return 'Szybkość głosu systemu (${speed}x)';
  }

  @override
  String get voiceSystemSpeedDescription => 'Służy do bezpłatnego odtwarzania tekstu na mowę na urządzeniu.';

  @override
  String get voiceSpeedMinSystem => '0,5x';

  @override
  String get voiceSpeedMaxSystem => '1,2x';

  @override
  String get voicePremiumElevenLabsTitle => 'Premium głosy ElevenLabs';

  @override
  String get voicePremiumElevenLabsDesc => 'Studyjnej jakości głosy AI o bogatszym brzmieniu i przejrzystości.';

  @override
  String get voicePremiumEngineTitle => 'Wysokiej klasy silnik odtwarzania';

  @override
  String get voiceSystemTts => 'Systemowy TTS';

  @override
  String get voiceElevenLabs => 'Jedenaście laboratoriów';

  @override
  String voiceElevenLabsSpeed(String speed) {
    return 'Szybkość ElevenLabs (${speed}x)';
  }

  @override
  String get voiceSpeedMinElevenLabs => '0,8x';

  @override
  String get voiceSpeedMaxElevenLabs => '1,5x';

  @override
  String get voicePremiumUpgradeDescription => 'Uaktualnij do wersji Premium, aby odblokować naturalne głosy ElevenLabs i podgląd głosu.';

  @override
  String get account => 'Konto';

  @override
  String get signedIn => 'Zalogowano';

  @override
  String get signIn => 'Zaloguj się';

  @override
  String get signUp => 'Zarejestruj się';

  @override
  String get signInToHowAI => 'Zaloguj się do HowAI';

  @override
  String get signUpToHowAI => 'Zarejestruj się w HowAI';

  @override
  String get continueWithGoogle => 'Kontynuuj z Google';

  @override
  String get continueWithApple => 'Kontynuuj z Apple';

  @override
  String get orContinueWithEmail => 'Lub kontynuuj przez e-mail';

  @override
  String get emailAddress => 'Adres e-mail';

  @override
  String get emailPlaceholder => 'you@example.com';

  @override
  String get password => 'Hasło';

  @override
  String get pleaseEnterYourEmail => 'Wpisz swój adres e-mail';

  @override
  String get pleaseEnterValidEmail => 'Wpisz prawidłowy adres e-mail';

  @override
  String get pleaseEnterYourPassword => 'Wpisz swoje hasło';

  @override
  String get passwordMustBeAtLeast6Characters => 'Hasło musi mieć co najmniej 6 znaków';

  @override
  String get alreadyHaveAnAccountSignIn => 'Masz już konto? Zaloguj się';

  @override
  String get dontHaveAnAccountSignUp => 'Nie masz konta? Zarejestruj się';

  @override
  String get continueWithoutAccount => 'Kontynuuj bez konta';

  @override
  String get yourDataWillOnlyBeStoredLocallyOnThisDevice => 'Twoje dane będą przechowywane tylko lokalnie na tym urządzeniu';

  @override
  String get syncYourDataAcrossDevices => 'Synchronizuj dane między urządzeniami';

  @override
  String get userProfile => 'Profil użytkownika';

  @override
  String get defaultUserName => 'Użytkownik';

  @override
  String get knowledgeHubManageSavedMemory => 'Zarządzaj zapisaną pamięcią';

  @override
  String get chatLandingTitle => 'W czym mogę pomóc?';

  @override
  String get chatLandingSubtitle => 'Napisz, powiedz lub pokaż mi, co widzisz.';

  @override
  String get chatLandingTipCompact => 'Wskazówka: stuknij +, aby użyć zdjęć, plików, PDF i narzędzi obrazów.';

  @override
  String get chatLandingTipFull => 'Wskazówka: stuknij +, aby użyć zdjęć, plików, skanowania do PDF, tłumaczenia i generowania obrazów.';

  @override
  String get premiumBannerTitle1 => 'Odblokuj swój pełny potencjał';

  @override
  String get premiumBannerSubtitle1 => 'Funkcje Premium czekają na Ciebie';

  @override
  String get premiumBannerTitle2 => 'Gotowy na nieograniczoną kreatywność?';

  @override
  String get premiumBannerSubtitle2 => 'Usuń wszystkie limity z Premium';

  @override
  String get premiumBannerTitle3 => 'Rozwijaj swoje doświadczenie AI';

  @override
  String get premiumBannerSubtitle3 => 'Premium odblokowuje wszystko';

  @override
  String get premiumBannerTitle4 => 'Odkryj funkcje Premium';

  @override
  String get premiumBannerSubtitle4 => 'Nielimitowany dostęp do zaawansowanej AI';

  @override
  String get premiumBannerTitle5 => 'Przyspiesz swój workflow';

  @override
  String get premiumBannerSubtitle5 => 'Premium sprawia, że wszystko jest możliwe';

  @override
  String get voiceCallFeatureTitle => 'Głos i obraz';

  @override
  String get voiceCallFeatureDesc => 'Talk naturally with AI in real-time';

  @override
  String voiceCallFreeLimit(int perCall, int daily) {
    return 'Free: $perCall min/call, $daily min/day';
  }

  @override
  String voiceCallPremiumLimit(int perCall, int daily) {
    return 'Premium: $perCall min/call, $daily min/day';
  }

  @override
  String get voiceCallLimitReached => 'Voice call limit reached';

  @override
  String get voiceCallUpgradePrompt => 'Upgrade for more voice call time';

  @override
  String voiceCallTimeRemaining(String time) {
    return 'Time remaining: $time';
  }

  @override
  String voiceCallAvailableToday(String time) {
    return 'Available today: $time';
  }

  @override
  String get voiceCallOneMinuteRemaining => 'Do końca tego połączenia pozostała 1 minuta';

  @override
  String get voiceCallSelectProfileFirst => 'Najpierw wybierz profil.';

  @override
  String get voiceCallMicrophoneDeniedPermanently => 'Odmówiono dostępu do mikrofonu. Włącz go w Ustawienia > Prywatność > Mikrofon.';

  @override
  String get voiceCallMicrophoneRequired => 'Do połączeń głosowych wymagane jest uprawnienie do mikrofonu.';

  @override
  String get voiceCallNotConfigured => 'Połączenie głosowe nie jest skonfigurowane. Sprawdź ustawienia.';

  @override
  String get voiceCallConnectionTimedOut => 'Przekroczono limit czasu połączenia. Spróbuj ponownie.';

  @override
  String get voiceCallConnectionFailed => 'Nie udało się połączyć z połączeniem głosowym. Spróbuj ponownie.';

  @override
  String get voiceCallConnectionIssue => 'Wystąpił problem z połączeniem podczas rozmowy głosowej. Spróbuj ponownie.';

  @override
  String get voiceCallEndedTitle => 'Połączenie zakończone';

  @override
  String voiceCallSaveTranscriptPrompt(String duration) {
    return 'Twoja rozmowa ($duration) została nagrana.\n\nCzy chcesz zapisać transkrypt jako nową konwersację?';
  }

  @override
  String get voiceCallDiscard => 'Odrzuć';

  @override
  String get voiceCallSaveAndView => 'Zapisz i wyświetl';

  @override
  String get voiceCallTranscriptSaveFailed => 'Nie udało się zapisać transkryptu. Spróbuj ponownie.';

  @override
  String get voiceCallSavingTranscript => 'Zapisywanie transkryptu...';

  @override
  String get voiceCallMicMuted => 'Mikrofon jest wyciszony';

  @override
  String get voiceCallAiSpeaking => 'AI mówi...';

  @override
  String get voiceCallConnecting => 'Łączenie...';

  @override
  String get voiceCallTapToStart => 'Dotknij, aby rozpocząć';

  @override
  String voiceCallElapsed(String time) {
    return 'Upłynęło: $time';
  }

  @override
  String get voiceCallFreeTier => 'Plan darmowy';

  @override
  String get voiceCallCalling => 'Dzwonienie...';

  @override
  String get voiceCallConnected => 'Połączono';

  @override
  String get voiceCallUnmute => 'Włącz mikrofon';

  @override
  String get voiceCallMute => 'Wycisz';

  @override
  String get voiceCallEndCall => 'Zakończ połączenie';

  @override
  String voiceCallConversationTitle(String time) {
    return 'Połączenie głosowe - $time';
  }

  @override
  String get speakButtonLabel => 'Mów';

  @override
  String get speakButtonTooltip => 'Rozpocznij połączenie głosowe';

  @override
  String get back => 'Wstecz';

  @override
  String get menu => 'Menu';

  @override
  String get voiceNoVoicesAvailable => 'Brak dostępnych głosów na tym urządzeniu';

  @override
  String get memory => 'Pamięć';

  @override
  String get research => 'Badania';

  @override
  String get thinkingLevel => 'Poziom rozumowania';

  @override
  String get thinkingAuto => 'Automatyczny';

  @override
  String get thinkingFast => 'Szybki';

  @override
  String get thinkingBalanced => 'Zrównoważony';

  @override
  String get thinkingDeep => 'Głęboki';

  @override
  String get thinkingLevelNote => 'Wyższe poziomy trwają dłużej i używają więcej tokenów rozumowania.';

  @override
  String get deleteAccount => 'Usuń konto';

  @override
  String get deleteAccountTitle => 'Usunąć konto?';

  @override
  String get deleteAccountWarning => 'Wszystkie dane powiązane z kontem zostaną trwale usunięte: rozmowy, wiadomości, załączniki, wspomnienia, przypomnienia i automatyzacje. Subskrypcje w sklepach nie są anulowane — anuluj je w Google Play lub App Store, aby uniknąć przyszłych opłat.';

  @override
  String get deleteAccountConfirm => 'Usuń konto';

  @override
  String get deleteAccountFailed => 'Nie udało się usunąć konta. Spróbuj ponownie.';

  @override
  String get exportMyData => 'Wyeksportuj moje dane';

  @override
  String get exportMyDataSuccess => 'Dane wyeksportowane.';

  @override
  String get exportMyDataFailed => 'Nie udało się wyeksportować danych. Spróbuj ponownie.';

  @override
  String get restorePurchasesSuccess => 'Twoja subskrypcja została przywrócona.';
}
