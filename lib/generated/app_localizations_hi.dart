// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get appTitle => 'HowAI';

  @override
  String get settings => 'सेटिंग्स';

  @override
  String get chat => 'चैट';

  @override
  String get discover => 'खोजें';

  @override
  String get send => 'भेजें';

  @override
  String get attachPhoto => 'फोटो जोड़ें';

  @override
  String get instructions => 'निर्देश और सुविधाएँ';

  @override
  String get profile => 'प्रोफाइल';

  @override
  String get voiceSettings => 'आवाज़ सेटिंग्स';

  @override
  String get subscription => 'सदस्यता';

  @override
  String get usageStatistics => 'उपयोग आंकड़े';

  @override
  String get usageStatisticsDesc => 'अपना साप्ताहिक उपयोग और सीमाएं देखें';

  @override
  String get dataManagement => 'डेटा प्रबंधन';

  @override
  String get clearChatHistory => 'चैट इतिहास मिटाएँ';

  @override
  String get cleanCachedFiles => 'कैश्ड फाइलें साफ करें';

  @override
  String get updateProfile => 'प्रोफाइल अपडेट करें';

  @override
  String get edit => 'संपादित करें';

  @override
  String get delete => 'हटाएँ';

  @override
  String get selectAll => 'सभी चुनें';

  @override
  String get unselectAll => 'सभी अचयनित करें';

  @override
  String get translate => 'अनुवाद करें';

  @override
  String get drawerClearSearch => 'खोज साफ़ करें';

  @override
  String drawerArchivedSection(Object count) {
    return 'संग्रहित ($count)';
  }

  @override
  String get drawerConversationActionsTooltip => 'बातचीत कार्रवाइयाँ';

  @override
  String get drawerPin => 'पिन करें';

  @override
  String get drawerUnpin => 'अनपिन करें';

  @override
  String get drawerRename => 'नाम बदलें';

  @override
  String get drawerArchive => 'संग्रहित करें';

  @override
  String get drawerRestore => 'पुनर्स्थापित करें';

  @override
  String get drawerRenameTitle => 'बातचीत का नाम बदलें';

  @override
  String get drawerDeleteTitle => 'बातचीत हटाएं?';

  @override
  String drawerDeleteBody(Object name) {
    return '$name और उसके संदेश स्थायी रूप से हटा दिए जाएंगे।';
  }

  @override
  String get drawerGroupToday => 'आज';

  @override
  String get drawerGroup7 => 'पिछले 7 दिन';

  @override
  String get drawerGroup30 => 'पिछले 30 दिन';

  @override
  String get drawerGroupOlder => 'पुराने';

  @override
  String get drawerTierPro => 'Pro';

  @override
  String get drawerTierFree => 'निःशुल्क';

  @override
  String get automationsTitle => 'स्वचालन';

  @override
  String get refreshTooltip => 'रिफ़्रेश करें';

  @override
  String get actionsWaitingForReview => 'समीक्षा की प्रतीक्षा';

  @override
  String get actionsUpcoming => 'आगामी';

  @override
  String get actionsPaused => 'रोके गए';

  @override
  String get actionsCompleted => 'पूरे हुए';

  @override
  String automationNextRun(Object time) {
    return 'अगला: $time';
  }

  @override
  String automationLastRun(Object time) {
    return 'अंतिम अनुसूची: $time';
  }

  @override
  String get automationOptionsTooltip => 'स्वचालन विकल्प';

  @override
  String get actionRunNow => 'अभी चलाएँ';

  @override
  String get actionSkipNext => 'अगला छोड़ें';

  @override
  String get actionComplete => 'पूरा करें';

  @override
  String get actionSnooze => 'स्नूज़…';

  @override
  String get actionDismissed => 'कार्रवाई खारिज की गई।';

  @override
  String get deliveryNoDevices => 'सूचना नहीं भेजी जा सकी क्योंकि कोई डिवाइस पंजीकृत नहीं था।';

  @override
  String get deliveryFailed => 'अंतिम सूचना नहीं भेजी जा सकी।';

  @override
  String snoozeSheetTitle(Object name) {
    return '$name के लिए स्नूज़';
  }

  @override
  String get snoozeSheetHint => 'आप फिर भी नया सटीक समय पुष्टि करेंगे।';

  @override
  String get snoozeTenMinutes => '10 मिनट में';

  @override
  String get snoozeOneHour => '1 घंटे में';

  @override
  String get snoozeTonight => 'आज रात';

  @override
  String get snoozeTomorrowMorning => 'कल सुबह';

  @override
  String get noAutomationsTitle => 'अभी तक कोई स्वचालन नहीं';

  @override
  String get noAutomationsBody => 'HowAI से रिमाइंडर या ब्रीफिंग माँगें, और सक्रिय होने से पहले उसकी समीक्षा करें।';

  @override
  String get createInChat => 'चैट में बनाएँ';

  @override
  String get createAnotherInChat => 'चैट में एक और बनाना';

  @override
  String get backToChat => 'चैट पर वापस जाएँ';

  @override
  String get automationsBetaTitle => 'स्वचालन आंतरिक बीटा में है';

  @override
  String get automationsBetaBody => 'स्वचालन बनाने और प्रबंधित करने के लिए सक्षम परीक्षण खाते से साइन इन करें।';

  @override
  String get pushDisabledTitle => 'सूचनाएँ बंद हैं';

  @override
  String get pushBannerTitle => 'इस डिवाइस पर स्वचालन अलर्ट पाएँ';

  @override
  String get pushBannerBody => 'HowAI को स्वचालन तैयार होने पर सूचना देने की अनुमति दें।';

  @override
  String get enableAction => 'सक्रिय करें';

  @override
  String get editMessage => 'संदेश संपादित करें';

  @override
  String get copy => 'कॉपी करें';

  @override
  String get share => 'शेयर करें';

  @override
  String get select => 'चुनें';

  @override
  String get cancel => 'रद्द करें';

  @override
  String get confirm => 'पुष्टि करें';

  @override
  String get ok => 'ठीक है';

  @override
  String get holdToTalk => 'बोलने के लिए दबाए रखें';

  @override
  String get listening => 'सुन रहा है...';

  @override
  String get processing => 'प्रोसेसिंग...';

  @override
  String get couldNotAccessMic => 'माइक्रोफोन तक पहुँच नहीं हो सकी';

  @override
  String get cancelRecording => 'रिकॉर्डिंग रद्द करें';

  @override
  String get pressAndHoldToSpeak => 'बोलने के लिए दबाए रखें';

  @override
  String get releaseToCancel => 'रद्द करने के लिए छोड़ दें';

  @override
  String get swipeUpToCancel => '↑ रद्द करने के लिए ऊपर स्वाइप करें';

  @override
  String get copied => 'कॉपी किया गया!';

  @override
  String get translationFailed => 'अनुवाद विफल रहा।';

  @override
  String translatingTo(Object lang) {
    return '$lang में अनुवाद किया जा रहा है...';
  }

  @override
  String get messageDeleted => 'संदेश हटा दिया गया।';

  @override
  String error(Object error) {
    return 'त्रुटि: $error';
  }

  @override
  String get playHaoVoice => 'हाओ की आवाज़ सुनें';

  @override
  String get pause => 'रोकें';

  @override
  String get resume => 'जारी रखें';

  @override
  String get stop => 'बंद करें';

  @override
  String get startFreeTrial => 'नि:शुल्क परीक्षण शुरू करें';

  @override
  String get subscriptionDetails => 'सदस्यता विवरण';

  @override
  String get firstMonthFree => '• पहला महीना मुफ्त';

  @override
  String get cancelAnytime => '• कभी भी रद्द करें';

  @override
  String get unlockBestAiChat => 'सर्वोत्तम AI चैट अनुभव को अनलॉक करें!';

  @override
  String get allFeaturesAllPlatforms => 'सभी सुविधाएँ। सभी प्लेटफॉर्म। कभी भी रद्द करें।';

  @override
  String get yourDataStays => 'आपका डेटा आपके डिवाइस पर ही रहता है। कोई ट्रैकिंग नहीं। कोई विज्ञापन नहीं। आप हमेशा नियंत्रण में रहते हैं।';

  @override
  String get viewFullGuide => 'पूर्ण गाइड देखें';

  @override
  String get learnAboutFeatures => 'सभी सुविधाओं और उनके उपयोग के बारे में जानें';

  @override
  String get aiInsights => 'AI अंतर्दृष्टि';

  @override
  String get privacyNote => 'गोपनीयता नोट';

  @override
  String get aiAnalyzes => 'AI आपके बेहतर प्रतिक्रिया देने के लिए आपकी बातचीत का विश्लेषण करता है, लेकिन:';

  @override
  String get allDataStays => 'सभी डेटा केवल आपके डिवाइस पर रहता है';

  @override
  String get noConversationTracking => 'कोई बातचीत ट्रैकिंग या निगरानी नहीं';

  @override
  String get noDataSent => 'कोई डेटा बाहरी सर्वर पर नहीं भेजा जाता है';

  @override
  String get clearDataAnytime => 'आप इस डेटा को कभी भी साफ कर सकते हैं';

  @override
  String get pleaseSelectProfile => 'विशेषताएँ देखने के लिए कृपया एक प्रोफाइल चुनें';

  @override
  String get aiStillLearning => 'AI अभी आपके बारे में सीख रहा है। अपनी विशेषताएँ यहां देखने के लिए चैट करते रहें!';

  @override
  String get communicationStyle => 'संचार शैली';

  @override
  String get topicsOfInterest => 'रुचि के विषय';

  @override
  String get personalityTraits => 'व्यक्तित्व विशेषताएँ';

  @override
  String get expertiseAndInterests => 'विशेषज्ञता और रुचियाँ';

  @override
  String get conversationStyle => 'बातचीत शैली';

  @override
  String get enableVoiceResponses => 'आवाज़ प्रतिक्रियाएँ सक्षम करें';

  @override
  String get voiceRepliesSpoken => 'सक्षम होने पर, सभी HowAI उत्तर हाओ की वास्तविक आवाज़ का उपयोग करके बोले जाएंगे। इसे आज़माएं—यह बहुत अच्छा है!';

  @override
  String get playVoiceRepliesSpeaker => 'सभी आवाज सुविधाओं के लिए स्पीकर का उपयोग करें';

  @override
  String get enableToPlaySpeaker => 'हेडफ़ोन के बजाय अपने डिवाइस स्पीकर के माध्यम से सभी आवाज ऑडियो (जवाब और रियल-टाइम बातचीत) चलाने के लिए सक्षम करें।';

  @override
  String get manageSubscription => 'सदस्यता प्रबंधित करें';

  @override
  String get clear => 'साफ करें';

  @override
  String get failedToClearChat => 'चैट इतिहास साफ करने में विफल';

  @override
  String get chatHistoryCleared => 'चैट इतिहास साफ किया गया';

  @override
  String get failedToCleanCache => 'कैश्ड फाइलें साफ करने में विफल।';

  @override
  String cleanedCachedFiles(Object count) {
    return '$count कैश्ड फाइल(ें) साफ की गईं।';
  }

  @override
  String get deleteProfile => 'प्रोफाइल हटाएँ';

  @override
  String get updateProfileSuccess => 'प्रोफाइल सफलतापूर्वक अपडेट किया गया';

  @override
  String get updateProfileFailed => 'प्रोफाइल अपडेट करने में विफल';

  @override
  String get tapAvatarToChange => 'बदलने के लिए अवतार पर टैप करें';

  @override
  String get yourName => 'आपका नाम';

  @override
  String get saveChanges => 'परिवर्तन सहेजने के लिए नीचे \"प्रोफाइल अपडेट करें\" पर टैप करें';

  @override
  String get viewGuide => 'पूर्ण गाइड देखें';

  @override
  String get learnFeatures => 'सभी सुविधाओं और उनके उपयोग के बारे में जानें';

  @override
  String get convertToPdf => 'PDF में परिवर्तित करें';

  @override
  String get pdfCreated => 'PDF बनाया गया और चैट में लिंक किया गया!';

  @override
  String get generatingPdf => 'PDF बना रहा है...';

  @override
  String get messagePdfReady => '📄 आपकी संदेश PDF तैयार है! [खोलने के लिए यहां टैप करें]';

  @override
  String failedToGenerateMessagePdf(Object error) {
    return 'संदेश PDF बनाने में विफल: $error';
  }

  @override
  String failedToCreatePdf(Object error) {
    return 'PDF बनाने में विफल: $error';
  }

  @override
  String get imageSaved => 'छवि फोटो में सहेजी गई!';

  @override
  String get failedToSaveImage => 'छवि सहेजने में विफल।';

  @override
  String get failedToDownloadImage => 'छवि डाउनलोड करने में विफल।';

  @override
  String get errorProcessingAudio => 'ऑडियो प्रोसेस करने में त्रुटि। कृपया पुनः प्रयास करें।';

  @override
  String get recordingFailed => 'रिकॉर्डिंग विफल। कृपया पुनः प्रयास करें।';

  @override
  String get errorProcessingVoice => 'आपकी आवाज़ को प्रोसेस करने में त्रुटि। कृपया पुनः प्रयास करें।';

  @override
  String get iCouldntHear => 'मैं नहीं सुन पाया कि आपने क्या कहा। कृपया पुनः प्रयास करें।';

  @override
  String get selectMessages => 'संदेश चुनें';

  @override
  String selected(Object count) {
    return '$count चयनित';
  }

  @override
  String deleteMessages(Object count) {
    return '$count संदेश हटाए गए।';
  }

  @override
  String get premiumTitle => 'HowAI प्रीमियम';

  @override
  String get imageGeneration => 'छवि निर्माण';

  @override
  String get imageGenerationDesc => 'DALL·E 3 और विज़न AI के साथ छवियां बनाएं।';

  @override
  String get multiImageAttachments => 'मल्टी-इमेज अटैचमेंट';

  @override
  String get multiImageAttachmentsDesc => 'कई छवियों को भेजें, प्रीव्यू करें और प्रबंधित करें।';

  @override
  String get pdfTools => 'PDF टूल्स';

  @override
  String get pdfToolsDesc => 'छवियों को PDF में बदलें, सहेजें और शेयर करें।';

  @override
  String get continuousUpdates => 'निरंतर अपडेट';

  @override
  String get continuousUpdatesDesc => 'हर समय नई सुविधाएँ और सुधार!';

  @override
  String get privacyBanner => 'आपके डेटा का नियंत्रण आपके पास रहता है। AI अनुरोध और चालू सिंक सुविधाएँ HowAI सेवाओं के माध्यम से सुरक्षित रूप से संसाधित होती हैं। कोई विज्ञापन नहीं।';

  @override
  String get subscriptionDetailsTitle => 'सदस्यता विवरण';

  @override
  String get restorePurchases => 'खरीदारी पुनर्स्थापित करें';

  @override
  String loadingMonthAfterTrial(Object price) {
    return 'परीक्षण के बाद $price/माह';
  }

  @override
  String get playHaosVoice => 'हाओ की आवाज़ सुनें';

  @override
  String get personalizeProfileDesc => 'अपने आइकन के साथ चैट को व्यक्तिगत बनाएं।';

  @override
  String get selectDeleteMessagesDesc => 'कई संदेशों को चुनें और हटाएं।';

  @override
  String get instructionsSection1Title => 'चैट और आवाज़';

  @override
  String get instructionsSection1Line1 => '• प्राकृतिक, संवादात्मक अनुभव के लिए टेक्स्ट या वॉयस इनपुट का उपयोग करके HowAI से चैट करें।';

  @override
  String get instructionsSection1Line2 => '• वॉयस मोड पर स्विच करने के लिए माइक आइकन पर टैप करें, फिर अपना संदेश रिकॉर्ड करने और भेजने के लिए होल्ड करें।';

  @override
  String get instructionsSection1Line3 => '• कीबोर्ड इनपुट का उपयोग करते समय: Enter संदेश भेजता है, Shift+Enter नई लाइन बनाता है।';

  @override
  String get instructionsSection1Line4 => '• HowAI टेक्स्ट और (वैकल्पिक रूप से) आवाज़ के साथ जवाब दे सकता है। सेटिंग्स में वॉयस रिप्लाई टॉगल करें।';

  @override
  String get instructionsSection1Line5 => '• चैट में तेज़ी से ऊपर स्क्रॉल करने के लिए ऐपबार टाइटल (\"HowAI\") पर टैप करें।';

  @override
  String get instructionsSection2Title => 'छवि अटैचमेंट';

  @override
  String get instructionsSection2Line1 => '• अपनी गैलरी या कैमरे से फोटो अटैच करने के लिए पेपरक्लिप आइकन पर टैप करें।';

  @override
  String get instructionsSection2Line2 => '• AI को आपकी छवियों का विश्लेषण, समझने या जवाब देने में मदद करने के लिए अपनी फोटो के साथ एक टेक्स्ट संदेश जोड़ें।';

  @override
  String get instructionsSection2Line3 => '• भेजने से पहले कई छवियों को प्रीव्यू करें, हटाएं, या एक साथ भेजें।';

  @override
  String get instructionsSection2Line4 => '• तेज़ अपलोड और बेहतर प्रदर्शन के लिए छवियां स्वचालित रूप से कंप्रेस की जाती हैं।';

  @override
  String get instructionsSection2Line5 => '• चैट में छवियों पर टैप करके उन्हें फुलस्क्रीन में देखें, उनके बीच स्वाइप करें, या अपने डिवाइस पर सहेजें।';

  @override
  String get instructionsSection3Title => 'छवि निर्माण';

  @override
  String get instructionsSection3Line1 => '• \"draw\", \"picture\", \"image\", \"paint\", \"sketch\", \"generate\", \"art\", \"visual\", \"show me\", \"create\", या \"design\" जैसे कीवर्ड का उल्लेख करके HowAI से छवियां बनाने के लिए कहें।';

  @override
  String get instructionsSection3Line2 => '• उदाहरण प्रॉम्प्ट: \"स्पेससूट में एक बिल्ली बनाओ\", \"एक भविष्यवादी शहर की तस्वीर दिखाओ\", \"एक आरामदायक पढ़ने के कोने की छवि बनाओ\"।';

  @override
  String get instructionsSection3Line3 => '• HowAI सीधे चैट में छवि बनाएगा और प्रदर्शित करेगा।';

  @override
  String get instructionsSection3Line4 => '• फॉलो-अप निर्देशों के साथ छवियों को परिष्कृत करें, जैसे \"इसे रात का समय बनाओ\", \"और रंग जोड़ो\", या \"बिल्ली को और खुश दिखाओ\"।';

  @override
  String get instructionsSection3Line5 => '• आप जितने अधिक विवरण प्रदान करेंगे, परिणाम उतने बेहतर होंगे! फुलस्क्रीन में देखने के लिए बनाई गई छवियों पर टैप करें।';

  @override
  String get instructionsSection4Title => 'PDF टूल्स';

  @override
  String get instructionsSection4Line1 => '• छवियां अटैच करने के बाद, उन्हें एक PDF फ़ाइल में जोड़ने के लिए \"PDF में परिवर्तित करें\" पर टैप करें।';

  @override
  String get instructionsSection4Line2 => '• PDF आपके डिवाइस पर सहेजी जाती है और चैट में एक क्लिक करने योग्य लिंक दिखाई देती है।';

  @override
  String get instructionsSection4Line3 => '• PDF को अपने डिफ़ॉल्ट व्यूअर में खोलने के लिए लिंक पर टैप करें।';

  @override
  String get instructionsSection5Title => 'बल्क एक्शन';

  @override
  String get instructionsSection5Line1 => '• किसी भी संदेश को लंबे समय तक दबाएं और सेलेक्शन मोड में प्रवेश करने के लिए \"चुनें\" पर टैप करें।';

  @override
  String get instructionsSection5Line2 => '• उन्हें बल्क में हटाने के लिए कई संदेश चुनें।';

  @override
  String get instructionsSection5Line3 => '• त्वरित चयन के लिए \"सभी चुनें\" या \"सभी अचयनित करें\" का उपयोग करें।';

  @override
  String get instructionsSection6Title => 'अनुवाद';

  @override
  String get instructionsSection6Line1 => '• किसी भी संदेश को लंबे समय तक दबाएं और अपनी पसंदीदा भाषा में तुरंत अनुवाद करने के लिए \"अनुवाद करें\" पर टैप करें।';

  @override
  String get instructionsSection6Line2 => '• अनुवाद संदेश के नीचे दिखाई देता है और इसे छिपाने का विकल्प होता है।';

  @override
  String get instructionsSection6Line3 => '• किसी भी भाषा के साथ काम करता है—HowAI स्वचालित रूप से अंग्रेजी, चीनी, या अन्य भाषाओं के बीच पहचान और अनुवाद करता है।';

  @override
  String get instructionsSection7Title => 'AI अंतर्दृष्टि';

  @override
  String get instructionsSection7Line1 => '• HowAI आपके अनुभव को व्यक्तिगत बनाने के लिए आपकी बातचीत शैली, रुचियों और व्यक्तित्व विशेषताओं का विश्लेषण करता है।';

  @override
  String get instructionsSection7Line2 => '• आप HowAI के साथ जितना अधिक चैट करेंगे, यह आपको उतना बेहतर समझेगा और अधिक प्रभावी ढंग से संवाद और समर्थन कर सकेगा।';

  @override
  String get instructionsSection7Line3 => '• सेटिंग्स > AI अंतर्दृष्टि अनुभाग में अपनी AI-जनित अंतर्दृष्टि देखें।';

  @override
  String get instructionsSection7Line4 => '• AI सुविधाएँ HowAI की Supabase और OpenAI सेवाओं के माध्यम से सामग्री को सुरक्षित रूप से संसाधित कर सकती हैं। निजीकरण को Memory सेटिंग्स में प्रबंधित करें।';

  @override
  String get instructionsSection7Line5 => '• आप इस डेटा को सेटिंग्स में कभी भी साफ कर सकते हैं।';

  @override
  String get instructionsSection8Title => 'गोपनीयता और डेटा';

  @override
  String get instructionsSection8Line1 => '• आपका सारा डेटा केवल आपके डिवाइस पर रहता है—बाहरी सर्वर पर कुछ भी नहीं भेजा जाता।';

  @override
  String get instructionsSection8Line2 => '• कोई बातचीत ट्रैकिंग या निगरानी नहीं।';

  @override
  String get instructionsSection8Line3 => '• आप अपना चैट इतिहास और AI अंतर्दृष्टि सेटिंग्स में कभी भी साफ कर सकते हैं।';

  @override
  String get instructionsSection8Line4 => '• आपकी गोपनीयता और सुरक्षा हमारी सर्वोच्च प्राथमिकताएं हैं।';

  @override
  String get instructionsSection9Title => 'संपर्क और अपडेट';

  @override
  String get instructionsSection9Line1 => 'सहायता, प्रतिक्रिया, या समर्थन के लिए, ईमेल करें:';

  @override
  String get instructionsSection9Line2 => 'support@haoyu.io';

  @override
  String get instructionsSection9Line3 => 'हम लगातार HowAI में सुधार कर रहे हैं और नई सुविधाएँ जोड़ रहे हैं—अपडेट के लिए बने रहें!';

  @override
  String get aiAgentReady => 'आपका बुद्धिमान AI एजेंट - किसी भी कार्य में सहायता के लिए तैयार';

  @override
  String get featureSmartChat => 'स्मार्ट चैट';

  @override
  String get featureSmartChatDesc => 'संदर्भ समझ के साथ प्राकृतिक AI बातचीत';

  @override
  String get featureLocalDiscovery => 'स्थानीय खोज';

  @override
  String get featureLocalDiscoveryDesc => 'AI अंतर्दृष्टि के साथ अपने पास रेस्तरां, आकर्षण और सेवाएं खोजें';

  @override
  String get featurePhotoAnalysis => 'फोटो विश्लेषण';

  @override
  String get featurePhotoAnalysisDesc => 'उन्नत छवि पहचान और OCR';

  @override
  String get featureDocumentAnalysis => 'दस्तावेज़ विश्लेषण';

  @override
  String get featureDocumentAnalysisDesc => 'PDF, Word दस्तावेज़ और स्प्रेडशीट का विश्लेषण करें';

  @override
  String get featureAiImageGeneration => 'छवि जेनरेटर';

  @override
  String get featureAiImageGenerationDesc => 'टेक्स्ट से शानदार कलाकृति बनाएं';

  @override
  String get featureProblemSolving => 'समस्या समाधान';

  @override
  String get featureProblemSolvingDesc => 'जटिल समस्याओं के लिए चरण-दर-चरण समाधान';

  @override
  String get featurePdfCreation => 'फोटो से PDF';

  @override
  String get featurePdfCreationDesc => 'तुरंत फोटो और छवियों को व्यवस्थित PDF दस्तावेज़ों में बदलें';

  @override
  String get featureProfessionalWriting => 'पेशेवर लेखन';

  @override
  String get featureProfessionalWritingDesc => 'व्यावसायिक सामग्री, रिपोर्ट, प्रस्ताव और पेशेवर दस्तावेज़';

  @override
  String get featureIdeaGeneration => 'विचार निर्माण';

  @override
  String get featureIdeaGenerationDesc => 'रचनात्मक विचार-मंथन और नवाचार';

  @override
  String get featureConceptExplanation => 'अवधारणा स्पष्टीकरण';

  @override
  String get featureConceptExplanationDesc => 'जटिल विषयों का स्पष्ट विश्लेषण';

  @override
  String get featureCreativeWriting => 'रचनात्मक लेखन';

  @override
  String get featureCreativeWritingDesc => 'कहानियां, कविता और रचनात्मक सामग्री';

  @override
  String get featureStepByStepGuides => 'चरण-दर-चरण गाइड';

  @override
  String get featureStepByStepGuidesDesc => 'विस्तृत ट्यूटोरियल और कैसे करें निर्देश';

  @override
  String get featureSmartPlanning => 'स्मार्ट प्लानिंग';

  @override
  String get featureSmartPlanningDesc => 'बुद्धिमान शेड्यूलिंग और संगठनात्मक सहायता';

  @override
  String get featureDailyProductivity => 'दैनिक उत्पादकता';

  @override
  String get featureDailyProductivityDesc => 'AI-संचालित दिन की योजना और प्राथमिकता';

  @override
  String get featureMorningOptimization => 'सुबह का अनुकूलन';

  @override
  String get featureMorningOptimizationDesc => 'उत्पादक सुबह की दिनचर्या डिज़ाइन करें';

  @override
  String get featureProfessionalEmail => 'पेशेवर ईमेल';

  @override
  String get featureProfessionalEmailDesc => 'सही टोन और संरचना के साथ AI-निर्मित व्यावसायिक ईमेल';

  @override
  String get featureSmartSummarization => 'स्मार्ट सारांश';

  @override
  String get featureSmartSummarizationDesc => 'जटिल दस्तावेज़ों और डेटा से मुख्य अंतर्दृष्टि निकालें';

  @override
  String get featureLeisurePlanning => 'अवकाश योजना';

  @override
  String get featureLeisurePlanningDesc => 'अपने खाली समय के लिए गतिविधियां, कार्यक्रम और अनुभव खोजें';

  @override
  String get featureEntertainmentGuide => 'मनोरंजन गाइड';

  @override
  String get featureEntertainmentGuideDesc => 'फिल्मों, किताबों, संगीत और अधिक के लिए व्यक्तिगत सिफारिशें';

  @override
  String get inputStartConversation => 'नमस्ते! मैं इस बारे में बातचीत करना चाहूंगा ';

  @override
  String get inputFindPlaces => 'मेरे पास सबसे अच्छी जगहें खोजें';

  @override
  String get inputAnalyzePhotos => 'मेरी फोटो का विश्लेषण करें';

  @override
  String get inputAnalyzeDocuments => 'दस्तावेज़ और फाइलों का विश्लेषण करें';

  @override
  String get inputGenerateImage => 'इसकी एक छवि बनाएं ';

  @override
  String get inputSolveProblem => 'इस समस्या को हल करने में मदद करें: ';

  @override
  String get inputConvertToPdf => 'फोटो को PDF में बदलें';

  @override
  String get inputProfessionalContent => 'इस बारे में पेशेवर सामग्री लिखें ';

  @override
  String get inputBrainstormIdeas => 'इसके लिए विचारों पर विचार-मंथन करने में मदद करें ';

  @override
  String get inputExplainConcept => 'इस अवधारणा को समझाएं ';

  @override
  String get inputCreativeStory => 'इस बारे में एक रचनात्मक कहानी लिखें ';

  @override
  String get inputShowHowTo => 'मुझे दिखाएं कि कैसे ';

  @override
  String get inputHelpPlan => 'योजना बनाने में मदद करें ';

  @override
  String get inputPlanDay => 'मेरे दिन की कुशलता से योजना बनाएं ';

  @override
  String get inputMorningRoutine => 'इसके लिए एक सुबह की दिनचर्या बनाएं ';

  @override
  String get inputDraftEmail => 'इस बारे में एक ईमेल का मसौदा तैयार करें ';

  @override
  String get inputSummarizeInfo => 'इस जानकारी का सारांश दें: ';

  @override
  String get inputWeekendActivities => 'इसके लिए सप्ताहांत गतिविधियों की योजना बनाएं ';

  @override
  String get inputRecommendMovies => 'इस बारे में फिल्में या किताबें सुझाएं ';

  @override
  String get premiumFeatureTitle => 'प्रीमियम सुविधा';

  @override
  String get premiumFeatureDesc => 'इस सुविधा के लिए प्रीमियम सदस्यता आवश्यक है। उन्नत क्षमताओं और बेहतर AI सुविधाओं को अनलॉक करने के लिए अपग्रेड करें।';

  @override
  String get maybeLater => 'शायद बाद में';

  @override
  String get upgradeNow => 'अभी अपग्रेड करें';

  @override
  String get welcomeMessage => 'नमस्ते! 👋 मैं हाओ हूँ, आपका AI साथी।\n\n- मुझसे कुछ भी पूछें, या बस मज़े के लिए चैट करें—मैं मदद करने के लिए यहाँ हूँ!\n- नीचे **📖 खोजें** टैब पर टैप करके सुविधाओं, टिप्स और अधिक का पता लगाएँ।\n- **सेटिंग्स** (⚙️) में अपने अनुभव को अनुकूलित करें।\n- शुरू करने के लिए एक वॉयस मैसेज भेजने या फोटो जोड़ने का प्रयास करें!\n\nचलिए चैट करना शुरू करें! 🚀\n';

  @override
  String get chooseFromGallery => 'गैलरी से चुनें';

  @override
  String get takePhoto => 'फोटो लें';

  @override
  String get profileUpdated => 'प्रोफाइल सफलतापूर्वक अपडेट किया गया';

  @override
  String get profileUpdateFailed => 'प्रोफाइल अपडेट करने में विफल';

  @override
  String get clearChatHistoryTitle => 'चैट इतिहास मिटाएँ';

  @override
  String get clearChatHistoryWarning => 'इस क्रिया को पूर्ववत नहीं किया जा सकता।';

  @override
  String get deleteCachedFilesDesc => 'HowAI द्वारा बनाई गई कैश्ड छवियां और PDF फाइलें हटाएं।';

  @override
  String get appLanguage => 'ऐप भाषा';

  @override
  String get systemDefault => 'सिस्टम डिफ़ॉल्ट';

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
  String get play => 'चलाएँ';

  @override
  String get playing => 'चल रहा है...';

  @override
  String get paused => 'रोका गया';

  @override
  String get voiceMessage => 'वॉयस मैसेज';

  @override
  String get switchToKeyboard => 'कीबोर्ड इनपुट पर स्विच करें';

  @override
  String get switchToVoiceInput => 'वॉयस इनपुट पर स्विच करें';

  @override
  String get couldNotPlayVoiceDemo => 'डेमो ऑडियो नहीं चला सका।';

  @override
  String get saveToPhotos => 'फोटो में सहेजें';

  @override
  String get voiceInputTipsTitle => 'वॉयस इनपुट टिप्स';

  @override
  String get voiceInputTipsPressHold => 'प्रेस करें और होल्ड करें';

  @override
  String get voiceInputTipsPressHoldDesc => 'रिकॉर्डिंग शुरू करने के लिए बटन को दबाए रखें';

  @override
  String get voiceInputTipsSpeakClearly => 'स्पष्ट रूप से बोलें';

  @override
  String get voiceInputTipsSpeakClearlyDesc => 'बोलना खत्म होने पर छोड़ दें';

  @override
  String get voiceInputTipsSwipeUp => 'रद्द करने के लिए ऊपर स्वाइप करें';

  @override
  String get voiceInputTipsSwipeUpDesc => 'यदि आप रिकॉर्डिंग रद्द करना चाहते हैं';

  @override
  String get voiceInputTipsSwitchInput => 'इनपुट मोड स्विच करें';

  @override
  String get voiceInputTipsSwitchInputDesc => 'वॉयस और कीबोर्ड के बीच स्विच करने के लिए बाईं ओर के आइकन पर टैप करें';

  @override
  String get voiceInputTipsDontShowAgain => 'फिर से न दिखाएं';

  @override
  String get voiceInputTipsGotIt => 'समझ गया';

  @override
  String get chatInputHint => 'HowAI से पूछें';

  @override
  String get appBarTitleHao => 'HowAI';

  @override
  String get chatUnlimitedDesc => 'HowAI के साथ जितना चाहें चैट करें।';

  @override
  String get playTooltip => 'हाओ की आवाज़ सुनें';

  @override
  String get pauseTooltip => 'रोकें';

  @override
  String get resumeTooltip => 'जारी रखें';

  @override
  String get stopTooltip => 'बंद करें';

  @override
  String get selectSectionTooltip => 'अनुभाग चुनें';

  @override
  String get voiceDemoHeader => 'मैंने आपके लिए एक वॉयस मैसेज छोड़ा है:';

  @override
  String get searchConversations => 'बातचीत खोजें';

  @override
  String get newConversation => 'नई बातचीत';

  @override
  String get pinnedSection => 'पिन किया गया';

  @override
  String get chatsSection => 'चैट';

  @override
  String get noConversationsYet => 'अभी तक कोई बातचीत नहीं है। संदेश भेजकर शुरू करें।';

  @override
  String noConversationsMatching(Object query) {
    return '\"$query\" से मेल खाने वाली कोई बातचीत नहीं';
  }

  @override
  String conversationCreated(Object timeAgo) {
    return '$timeAgo बनाया गया';
  }

  @override
  String yearAgo(Object count) {
    return '$count साल पहले';
  }

  @override
  String monthAgo(Object count) {
    return '$count महीने पहले';
  }

  @override
  String dayAgo(Object count) {
    return '$count दिन पहले';
  }

  @override
  String hourAgo(Object count) {
    return '$count घंटे पहले';
  }

  @override
  String minuteAgo(Object count) {
    return '$count मिनट पहले';
  }

  @override
  String get justNow => 'अभी अभी';

  @override
  String get welcomeToHowAI => '👋 चलिए शुरू करते हैं!';

  @override
  String get startNewConversationMessage => 'नई बातचीत शुरू करने के लिए नीचे एक संदेश भेजें';

  @override
  String get haoIsThinking => 'AI सोच रहा है...';

  @override
  String get stillGeneratingImage => 'अभी भी काम कर रहा है, आपकी छवि बना रहा है...';

  @override
  String get imageTookTooLong => 'क्षमा करें, छवि बनाने में बहुत समय लगा। कृपया पुनः प्रयास करें।';

  @override
  String get somethingWentWrong => 'कुछ गलत हो गया है। कृपया पुनः प्रयास करें।';

  @override
  String get sorryCouldNotRespond => 'क्षमा करें, मैं अभी इसका जवाब नहीं दे सकता।';

  @override
  String get guestAiLimitReached => 'आप आज की अतिथि AI सीमा तक पहुँच गए हैं। साइन इन करें या कल फिर प्रयास करें।';

  @override
  String get aiUsageLimitReached => 'आप वर्तमान AI सीमा तक पहुँच गए हैं। कृपया बाद में फिर प्रयास करें।';

  @override
  String errorWithMessage(Object error) {
    return 'त्रुटि: $error';
  }

  @override
  String get processingImage => 'छवि प्रोसेस कर रहा है...';

  @override
  String get whatYouCanDo => 'आप क्या कर सकते हैं:';

  @override
  String get smartConversations => 'स्मार्ट बातचीत';

  @override
  String get smartConversationsDesc => 'प्राकृतिक बातचीत के लिए टेक्स्ट या वॉयस इनपुट का उपयोग करके AI से चैट करें';

  @override
  String get photoAnalysis => 'फोटो विश्लेषण';

  @override
  String get photoAnalysisDesc => 'AI द्वारा विश्लेषण, वर्णन या प्रश्नों के उत्तर के लिए छवियां अपलोड करें';

  @override
  String get pdfConversion => 'PDF रूपांतरण';

  @override
  String get pdfConversionDesc => 'अपनी फोटो को तुरंत व्यवस्थित PDF दस्तावेज़ों में बदलें';

  @override
  String get voiceInput => 'वॉयस इनपुट';

  @override
  String get voiceInputDesc => 'स्वाभाविक रूप से बोलें - आपकी आवाज़ को ट्रांसक्राइब और समझा जाएगा';

  @override
  String get readyToGetStarted => 'शुरू करने के लिए तैयार हैं?';

  @override
  String get readyToGetStartedDesc => 'अपनी बातचीत शुरू करने के लिए नीचे एक संदेश लिखें या वॉयस बटन पर टैप करें!';

  @override
  String get startRealtimeConversation => 'रियल-टाइम बातचीत शुरू करें';

  @override
  String get realtimeFeatureComingSoon => 'रियल-टाइम बातचीत सुविधा जल्द आ रही है!';

  @override
  String get realtimeConversation => 'रियल-टाइम बातचीत';

  @override
  String get realtimeConversationDesc => 'रियल-टाइम में AI के साथ प्राकृतिक आवाज़ बातचीत करें';

  @override
  String get couldNotPlayDemoAudio => 'डेमो ऑडियो नहीं चला सका।';

  @override
  String get premiumFeatures => 'प्रीमियम सुविधाएं';

  @override
  String get freeUsersDeviceTts => 'मुफ्त उपयोगकर्ता डिवाइस टेक्स्ट-टू-स्पीच का उपयोग कर सकते हैं। प्रीमियम उपयोगकर्ताओं को मानव जैसी गुणवत्ता और स्वर के साथ प्राकृतिक AI आवाज़ प्रतिक्रियाएं मिलती हैं।';

  @override
  String get aiImageGeneration => 'AI छवि निर्माण';

  @override
  String get aiImageGenerationDesc => 'उन्नत AI तकनीक का उपयोग करके टेक्स्ट विवरण से शानदार, उच्च-गुणवत्ता वाली छवियां बनाएं।';

  @override
  String get unlimitedPhotoAnalysis => 'असीमित फोटो विश्लेषण';

  @override
  String get unlimitedPhotoAnalysisDesc => 'विस्तृत AI-संचालित अंतर्दृष्टि और विवरण के साथ एक साथ कई फोटो अपलोड और विश्लेषण करें।';

  @override
  String get realtimeInternetSearch => 'रियल-टाइम इंटरनेट खोज';

  @override
  String get realtimeInternetSearchDesc => 'वर्तमान घटनाओं और तथ्यों के लिए लाइव खोज एकीकरण के साथ वेब से नवीनतम जानकारी प्राप्त करें।';

  @override
  String get documentAnalysis => 'दस्तावेज़ विश्लेषण';

  @override
  String get documentAnalysisDesc => 'उन्नत AI के साथ PDF, Word दस्तावेज़, स्प्रेडशीट और अधिक का विश्लेषण करें';

  @override
  String get aiProfileInsights => 'AI प्रोफाइल अंतर्दृष्टि';

  @override
  String get aiProfileInsightsDesc => 'अपनी बातचीत पैटर्न का AI-संचालित विश्लेषण और अपनी संचार शैली और प्राथमिकताओं के बारे में व्यक्तिगत अंतर्दृष्टि प्राप्त करें।';

  @override
  String get freeVsPremium => 'मुफ्त बनाम प्रीमियम';

  @override
  String get unlimitedChatMessages => 'असीमित चैट संदेश';

  @override
  String get translationFeatures => 'अनुवाद सुविधाएं';

  @override
  String get basicVoiceDeviceTts => 'बेसिक वॉयस (डिवाइस TTS)';

  @override
  String get pdfCreationTools => 'PDF निर्माण टूल्स';

  @override
  String get profileUpdates => 'प्रोफाइल अपडेट';

  @override
  String get shareMessageAsPdf => 'संदेश को PDF के रूप में शेयर करें';

  @override
  String get premiumAiVoice => 'प्रीमियम AI आवाज़';

  @override
  String get fiveTotalLimit => 'कुल 5';

  @override
  String get tenTotalLimit => 'कुल 10';

  @override
  String get unlimited => 'असीमित';

  @override
  String get freeTrialInformation => 'मुफ्त परीक्षण जानकारी';

  @override
  String startFreeTrialThenPrice(Object price) {
    return 'मुफ्त परीक्षण शुरू करें, फिर $price/माह';
  }

  @override
  String get termsOfUse => 'उपयोग की शर्तें';

  @override
  String get privacyPolicy => 'गोपनीयता नीति';

  @override
  String get editProfileAndInsights => 'प्रोफाइल और AI अंतर्दृष्टि संपादित करें';

  @override
  String get quickActions => 'त्वरित क्रियाएं';

  @override
  String get quickActionTranslate => 'अनुवाद करें';

  @override
  String get quickActionAnalyze => 'विश्लेषण करें';

  @override
  String get quickActionDescribe => 'वर्णन करें';

  @override
  String get quickActionExtractText => 'टेक्स्ट निकालें';

  @override
  String get quickActionExplain => 'समझाएं';

  @override
  String get quickActionIdentify => 'पहचानें';

  @override
  String get textSize => 'टेक्स्ट साइज़';

  @override
  String get preferences => 'प्राथमिकताएं';

  @override
  String get speakerAudio => 'स्पीकर ऑडियो';

  @override
  String get speakerAudioDesc => 'ऑडियो के लिए डिवाइस स्पीकर का उपयोग करें';

  @override
  String get advanced => 'उन्नत';

  @override
  String get clearChatHistoryDesc => 'सभी बातचीत और संदेश हटाएं';

  @override
  String get clearCacheDesc => 'स्टोरेज स्पेस खाली करें';

  @override
  String get debugOptions => 'डीबग विकल्प';

  @override
  String get subscriptionDebug => 'सदस्यता डीबग';

  @override
  String get realStatus => 'वास्तविक स्थिति:';

  @override
  String get currentStatus => 'वर्तमान स्थिति:';

  @override
  String get premium => 'प्रीमियम';

  @override
  String get free => 'मुफ्त';

  @override
  String get supportAndInfo => 'समर्थन और जानकारी';

  @override
  String get colorScheme => 'रंग योजना';

  @override
  String get colorSchemeSystem => 'सिस्टम';

  @override
  String get colorSchemeLight => 'लाइट';

  @override
  String get colorSchemeDark => 'डार्क';

  @override
  String get helpAndInstructions => 'सहायता और निर्देश';

  @override
  String get learnHowToUseHowAI => 'HowAI को प्रभावी ढंग से उपयोग करना सीखें';

  @override
  String get language => 'भाषा';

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
  String get small => 'छोटा';

  @override
  String get smallPlus => 'छोटा+';

  @override
  String get defaultSize => 'डिफ़ॉल्ट';

  @override
  String get large => 'बड़ा';

  @override
  String get largePlus => 'बड़ा+';

  @override
  String get extraLarge => 'अतिरिक्त बड़ा';

  @override
  String get premiumFeaturesActive => 'प्रीमियम सुविधाएं सक्रिय';

  @override
  String get upgradeToUnlockFeatures => 'सभी सुविधाएं अनलॉक करने के लिए अपग्रेड करें';

  @override
  String get manualVoicePlayback => 'प्रति संदेश मैनुअल वॉयस प्लेबैक उपलब्ध';

  @override
  String get mapViewComingSoon => 'मैप व्यू जल्द आ रहा है';

  @override
  String get mapViewComingSoonDesc => 'हम मैप व्यू तैयार करने पर काम कर रहे हैं।\nअभी के लिए, स्थानों का पता लगाने के लिए Places व्यू का उपयोग करें।';

  @override
  String get viewPlaces => 'स्थान देखें';

  @override
  String foundPlaces(int count) {
    return '$count स्थान मिले';
  }

  @override
  String nearLocation(String location) {
    return '$location के पास';
  }

  @override
  String get places => 'स्थान';

  @override
  String get map => 'मैप';

  @override
  String get restaurants => 'रेस्तरां';

  @override
  String get hotels => 'होटल';

  @override
  String get attractions => 'आकर्षण';

  @override
  String get shopping => 'शॉपिंग';

  @override
  String get directions => 'दिशा-निर्देश';

  @override
  String get details => 'विवरण';

  @override
  String get copyAddress => 'पता कॉपी करें';

  @override
  String get getDirections => 'दिशा-निर्देश प्राप्त करें';

  @override
  String navigateTo(Object placeName) {
    return '$placeName पर नेविगेट करें';
  }

  @override
  String get addressCopied => '📋 पता क्लिपबोर्ड पर कॉपी किया गया!';

  @override
  String get noPlacesFound => 'कोई स्थान नहीं मिला';

  @override
  String get trySearchingElse => 'कुछ और खोजने का प्रयास करें या अपनी स्थान सेटिंग्स जांचें।';

  @override
  String get tryAgain => 'पुनः प्रयास करें';

  @override
  String get restaurantDining => '🍽️ रेस्तरां और डाइनिंग';

  @override
  String get accommodationLodging => '🏨 आवास और लॉजिंग';

  @override
  String get touristAttractionCulture => '🎭 पर्यटन आकर्षण और संस्कृति';

  @override
  String get shoppingRetail => '🛍️ शॉपिंग और रिटेल';

  @override
  String get healthcareMedical => '🏥 स्वास्थ्य सेवा और चिकित्सा';

  @override
  String get automotiveServices => '⛽ ऑटोमोटिव सेवाएं';

  @override
  String get financialServices => '🏦 वित्तीय सेवाएं';

  @override
  String get healthFitness => '💪 स्वास्थ्य और फिटनेस';

  @override
  String get educationLearning => '🎓 शिक्षा और सीखना';

  @override
  String get placesOfWorship => '⛪ पूजा स्थल';

  @override
  String get parksRecreation => '🌳 पार्क और मनोरंजन';

  @override
  String get entertainmentNightlife => '🎬 मनोरंजन और नाइटलाइफ';

  @override
  String get beautyPersonalCare => '💅 सौंदर्य और व्यक्तिगत देखभाल';

  @override
  String get cafeBakery => '☕ कैफे और बेकरी';

  @override
  String get localBusiness => '📍 स्थानीय व्यापार';

  @override
  String get open => 'खुला';

  @override
  String get closed => 'बंद';

  @override
  String get mapsNavigation => '🗺️ मैप्स और नेविगेशन';

  @override
  String get googleMaps => 'Google मैप्स';

  @override
  String get defaultNavigationTraffic => 'ट्रैफिक के साथ डिफ़ॉल्ट नेविगेशन';

  @override
  String get appleMaps => 'Apple मैप्स';

  @override
  String get nativeIosMapsApp => 'नेटिव iOS मैप्स ऐप';

  @override
  String get addressActions => '📋 पता क्रियाएं';

  @override
  String get copyAddressClipboard => 'आसान शेयरिंग के लिए क्लिपबोर्ड पर कॉपी करें';

  @override
  String get transportationOptions => '🚌 परिवहन विकल्प';

  @override
  String get publicTransit => 'सार्वजनिक परिवहन';

  @override
  String get busTrainSubway => 'बस, ट्रेन, और मेट्रो मार्ग';

  @override
  String get walkingDirections => 'पैदल दिशा-निर्देश';

  @override
  String get pedestrianRoute => 'पैदल यात्री-अनुकूल मार्ग';

  @override
  String get cyclingDirections => 'साइक्लिंग दिशा-निर्देश';

  @override
  String get bikeFriendlyRoute => 'साइकिल-अनुकूल मार्ग';

  @override
  String get rideshareOptions => '🚕 राइडशेयर विकल्प';

  @override
  String get uber => 'Uber';

  @override
  String get bookRideDestination => 'गंतव्य के लिए राइड बुक करें';

  @override
  String get lyft => 'Lyft';

  @override
  String get alternativeRideshare => 'वैकल्पिक राइडशेयर विकल्प';

  @override
  String get streetView => 'स्ट्रीट व्यू';

  @override
  String get streetViewNotAvailable => 'स्ट्रीट व्यू उपलब्ध नहीं';

  @override
  String get streetViewNoCoverage => 'इस स्थान पर स्ट्रीट व्यू कवरेज नहीं हो सकता है।';

  @override
  String get openExternal => 'बाहरी में खोलें';

  @override
  String get loadingStreetView => 'स्ट्रीट व्यू लोड हो रहा है...';

  @override
  String get apiKeyError => 'API की त्रुटि';

  @override
  String get retry => 'पुनः प्रयास करें';

  @override
  String get rating => 'रेटिंग';

  @override
  String get address => 'पता';

  @override
  String get distance => 'दूरी';

  @override
  String get priceLevel => 'मूल्य स्तर';

  @override
  String get reviews => 'समीक्षाएं';

  @override
  String get inexpensive => 'सस्ता';

  @override
  String get moderate => 'मध्यम';

  @override
  String get expensive => 'महंगा';

  @override
  String get veryExpensive => 'बहुत महंगा';

  @override
  String get status => 'स्थिति';

  @override
  String get unknownPriceLevel => 'अज्ञात';

  @override
  String get tapMarkerForDirections => 'दिशा-निर्देश और स्ट्रीट व्यू के लिए किसी भी मार्कर पर टैप करें';

  @override
  String get shareGetDirections => '🗺️ दिशा-निर्देश प्राप्त करें:';

  @override
  String get unlockBestAIExperience => 'सर्वोत्तम AI एजेंट अनुभव अनलॉक करें!';

  @override
  String get advancedAIMultiplePlatforms => 'उन्नत AI • एकाधिक प्लेटफॉर्म • असीमित संभावनाएं';

  @override
  String get chooseYourPlan => 'अपनी योजना चुनें';

  @override
  String get tapPlanToSubscribe => 'सदस्यता लेने के लिए किसी योजना पर टैप करें';

  @override
  String get yearlyPlan => 'वार्षिक योजना';

  @override
  String get monthlyPlan => 'मासिक योजना';

  @override
  String get perYear => 'प्रति वर्ष';

  @override
  String get perMonth => 'प्रति माह';

  @override
  String get saveThreeMonthsBestValue => '3 महीने बचाएं - सर्वोत्तम मूल्य!';

  @override
  String get recommended => 'अनुशंसित';

  @override
  String get startFreeMonthToday => 'आज ही अपना मुफ्त महीना शुरू करें • कभी भी रद्द करें';

  @override
  String get moreAIFeaturesWeekly => 'और AI एजेंट सुविधाएं साप्ताहिक आ रही हैं!';

  @override
  String get constantlyRollingOut => 'हम लगातार नई क्षमताएं और सुधार ला रहे हैं। कोई शानदार AI फीचर आइडिया है? हम आपसे सुनना चाहेंगे!';

  @override
  String get premiumActive => 'प्रीमियम सक्रिय';

  @override
  String get fullAccessToFeatures => 'आपके पास सभी प्रीमियम सुविधाओं तक पूर्ण पहुंच है';

  @override
  String get planType => 'योजना प्रकार';

  @override
  String get active => 'सक्रिय';

  @override
  String get billing => 'बिलिंग';

  @override
  String get managedThroughAppStore => 'ऐप स्टोर के माध्यम से प्रबंधित';

  @override
  String get features => 'सुविधाएं';

  @override
  String get unlimitedAccess => 'असीमित पहुंच';

  @override
  String get imageGenerations => 'छवि निर्माण';

  @override
  String get imageAnalysis => 'छवि विश्लेषण';

  @override
  String get pdfGenerations => 'PDF निर्माण';

  @override
  String get voiceGenerations => 'आवाज़ निर्माण';

  @override
  String get yourPremiumFeatures => 'आपकी प्रीमियम सुविधाएं';

  @override
  String get unlimitedAiImageGeneration => 'असीमित AI छवि निर्माण';

  @override
  String get createStunningImages => 'उन्नत AI के साथ शानदार छवियां बनाएं';

  @override
  String get unlimitedImageAnalysis => 'असीमित छवि विश्लेषण';

  @override
  String get analyzePhotosWithAi => 'उन्नत AI के साथ फोटो का विश्लेषण करें';

  @override
  String get unlimitedPdfCreation => 'असीमित PDF निर्माण';

  @override
  String get convertImagesToPdf => 'छवियों को पेशेवर PDF में बदलें';

  @override
  String get naturalVoiceResponses => 'उन्नत AI के साथ प्राकृतिक आवाज़ प्रतिक्रियाएं';

  @override
  String get realtimeWebSearch => 'रियल-टाइम वेब खोज';

  @override
  String get getLatestInformation => 'इंटरनेट से नवीनतम जानकारी प्राप्त करें';

  @override
  String get findNearbyPlaces => 'आस-पास की जगहें खोजें और सिफारिशें प्राप्त करें';

  @override
  String get subscriptionManagedMessage => 'आपकी सदस्यता ऐप स्टोर के माध्यम से प्रबंधित होती है। अपनी सदस्यता को संशोधित या रद्द करने के लिए, कृपया ऐप स्टोर सेटिंग्स का उपयोग करें।';

  @override
  String get manageInAppStore => 'ऐप स्टोर में प्रबंधित करें';

  @override
  String get debugPremiumFeaturesEnabled => '🔧 डीबग: प्रीमियम सुविधाएं सक्षम';

  @override
  String get debugUsingRealSubscriptionStatus => '🔧 डीबग: वास्तविक सदस्यता स्थिति का उपयोग';

  @override
  String get debugFreeModeEnabled => '🔧 डीबग: परीक्षण के लिए फ्री मोड सक्षम';

  @override
  String get resetUsageStatisticsTitle => 'उपयोग आंकड़े रीसेट करें';

  @override
  String get resetUsageStatisticsDesc => 'यह परीक्षण उद्देश्यों के लिए सभी उपयोग काउंटर रीसेट करेगा। यह क्रिया केवल डीबग मोड में उपलब्ध है।';

  @override
  String get debugUsageStatisticsResetSuccess => '🔧 डीबग: उपयोग आंकड़े सफलतापूर्वक रीसेट';

  @override
  String get debugUsageStatisticsResetFailed => 'उपयोग आंकड़े रीसेट करने में विफल';

  @override
  String get debugReviewThresholdTitle => 'डीबग: समीक्षा सीमा';

  @override
  String debugCurrentAiMessages(Object currentMessages) {
    return 'वर्तमान AI संदेश: $currentMessages';
  }

  @override
  String debugCurrentThreshold(Object currentThreshold) {
    return 'वर्तमान सीमा: $currentThreshold';
  }

  @override
  String get debugSetNewThreshold => 'नई सीमा सेट करें (1-20):';

  @override
  String get debugThresholdResetDefault => '🔧 डीबग: सीमा डिफ़ॉल्ट (5) पर रीसेट';

  @override
  String get reset => 'रीसेट';

  @override
  String debugReviewThresholdSet(int count) {
    return '🔧 डीबग: समीक्षा सीमा $count संदेशों पर सेट';
  }

  @override
  String get debugEnterValidNumber => 'कृपया 1 और 20 के बीच एक वैध संख्या दर्ज करें';

  @override
  String get aboutHowAiTitle => 'HowAI के बारे में';

  @override
  String get gotIt => 'समझ गया!';

  @override
  String get addressCopiedToClipboard => '📍 पता क्लिपबोर्ड पर कॉपी किया गया';

  @override
  String get searchForBusinessHere => 'यहां व्यापार खोजें';

  @override
  String get findRestaurantsShopsAndServicesAtThisLocation => 'इस स्थान पर रेस्तरां, दुकानें और सेवाएं खोजें';

  @override
  String get openInGoogleMaps => 'Google मैप्स में खोलें';

  @override
  String get viewInNativeGoogleMaps => 'इस स्थान को नेटिव Google मैप्स ऐप में देखें';

  @override
  String get getDirectionsTitle => 'दिशा-निर्देश प्राप्त करें';

  @override
  String get navigateToThisLocation => 'इस स्थान पर नेविगेट करें';

  @override
  String get couldNotOpenGoogleMaps => 'Google मैप्स नहीं खोल सका';

  @override
  String get couldNotOpenDirections => 'दिशा-निर्देश नहीं खोल सका';

  @override
  String mapTypeChanged(Object label) {
    return '🗺️ मैप प्रकार $label में बदला गया';
  }

  @override
  String get whatWouldYouLikeToDo => 'आप क्या करना चाहेंगे?';

  @override
  String get photos => 'फोटो';

  @override
  String get walk => 'चलें';

  @override
  String get transit => 'ट्रांज़िट';

  @override
  String get drive => 'ड्राइव';

  @override
  String get go => 'जाएं';

  @override
  String get info => 'जानकारी';

  @override
  String get street => 'सड़क';

  @override
  String get noPhotosAvailable => 'कोई फोटो उपलब्ध नहीं';

  @override
  String get mapsAndNavigation => 'मैप्स और नेविगेशन';

  @override
  String get waze => 'वेज़';

  @override
  String get walking => 'पैदल';

  @override
  String get cycling => 'साइक्लिंग';

  @override
  String get rideshare => 'राइडशेयर';

  @override
  String get locationAndContact => 'स्थान और संपर्क';

  @override
  String get hoursAndAvailability => 'समय और उपलब्धता';

  @override
  String get servicesAndAmenities => 'सेवाएं और सुविधाएं';

  @override
  String get openingHours => 'खुलने का समय';

  @override
  String get aiSummary => 'AI सारांश';

  @override
  String get currentlyOpen => 'वर्तमान में खुला';

  @override
  String get currentlyClosed => 'वर्तमान में बंद';

  @override
  String get tapToViewOpeningHours => 'खुलने का समय देखने के लिए टैप करें';

  @override
  String get facilityInformationNotAvailable => 'सुविधा जानकारी उपलब्ध नहीं';

  @override
  String get reservable => 'आरक्षण योग्य';

  @override
  String get bookAhead => 'पहले से बुक करें';

  @override
  String get aiGeneratedInsights => 'AI-जनित अंतर्दृष्टि';

  @override
  String get reviewAnalysis => 'समीक्षा विश्लेषण';

  @override
  String get phone => 'फोन';

  @override
  String get website => 'वेबसाइट';

  @override
  String get services => 'सेवाएं';

  @override
  String get amenities => 'सुविधाएं';

  @override
  String get serviceInformationNotAvailable => 'सेवा जानकारी उपलब्ध नहीं';

  @override
  String get unableToLoadPhoto => 'फोटो लोड करने में असमर्थ';

  @override
  String get loadingPhotos => 'फोटो लोड हो रहे हैं...';

  @override
  String get loadingPhoto => 'फोटो लोड हो रहा है...';

  @override
  String get aboutHowdyAgent => 'नमस्ते, मैं HowAI एजेंट हूं';

  @override
  String get aboutPocketCompanion => 'आपका पॉकेट AI साथी';

  @override
  String get aboutBio => 'ह्यूस्टन, टेक्सास से प्रसारण - मैं एक जन्मजात टेक्नोलॉजी प्रेमी हूं जिसे AI के प्रति लगभग अस्वस्थ जुनून है।\n\nकोड में खोई हुई बहुत सारी देर रातों के बाद, मैंने सोचना शुरू किया कि मैं क्या छोड़ सकता हूं... कुछ ऐसा जो साबित करे कि मैं अस्तित्व में था। जवाब? अपनी आवाज़ और व्यक्तित्व को क्लोन करें, और अपने आप की एक डिजिटल प्रति एक ऐप में रखें जो इंटरनेट पर हमेशा के लिए जी सके।\n\nतब से, HowAI ने रोड ट्रिप्स की योजना बनाई है, दोस्तों को छिपे हुए कॉफी शॉप्स तक ले गया है, और विदेशी यात्राओं के दौरान रेस्तरां मेनू का अनुवाद भी किया है।';

  @override
  String get aboutIdeasInvite => 'मेरे पास बहुत सारे विचार हैं और मैं इसे बेहतर बनाता रहूंगा। अगर आप ऐप का आनंद लेते हैं, समस्याओं का सामना करते हैं, या कोई शानदार विचार है, तो मुझसे संपर्क करें ';

  @override
  String get aboutLetsMakeBetter => 'यहां';

  @override
  String get aboutBotsEnjoyRide => ' — चलिए मिलकर मेरे डिजिटल जुड़वाँ को और बेहतर बनाते हैं!\n\nशायद एक दिन बॉट्स दुनिया चलाएं, लेकिन तब तक, चलिए इस सफर का आनंद लेते हैं। 🚀';

  @override
  String get aboutFriendlyDev => '— आपका मित्रवत डेवलपर';

  @override
  String get aboutBuiltWith => 'Flutter + कॉफी + AI जिज्ञासा के साथ बनाया गया';

  @override
  String get viewThisLocationInTheNativeGoogleMapsApp => 'इस स्थान को नेटिव Google मैप्स ऐप में देखें';

  @override
  String get featureSmartChatTitle => 'स्मार्ट चैट';

  @override
  String get featureSmartChatText => 'चैट शुरू करें';

  @override
  String get featureSmartChatInput => 'नमस्ते! मैं इस बारे में बात करना चाहूंगा ';

  @override
  String get featurePlacesExplorerTitle => 'स्थान खोजकर्ता';

  @override
  String get featurePlacesExplorerDesc => 'आस-पास रेस्तरां, आकर्षण और सेवाएं खोजें';

  @override
  String get quickActionAskFromPhoto => 'फोटो से पूछो';

  @override
  String get quickActionAskFromFile => 'फ़ाइल से पूछें';

  @override
  String get quickActionScanToPdf => 'पीडीएफ पर स्कैन करें';

  @override
  String get quickActionGenerateImage => 'छवि उत्पन्न करें';

  @override
  String get quickActionTranslateSubtitle => 'टेक्स्ट, फ़ोटो, या फ़ाइल';

  @override
  String get quickActionFindPlaces => 'स्थान खोजें';

  @override
  String get featurePhotoToPdfTitle => 'फोटो से PDF';

  @override
  String get featurePhotoToPdfDesc => 'फोटो को व्यवस्थित PDF दस्तावेज़ों में बदलें';

  @override
  String get featurePhotoToPdfText => 'फोटो को PDF में बदलें';

  @override
  String get featurePhotoToPdfInput => 'फोटो को PDF में बदलें';

  @override
  String get featurePresentationMakerTitle => 'प्रस्तुति निर्माता';

  @override
  String get featurePresentationMakerDesc => 'पेशेवर PowerPoint प्रस्तुतियां बनाएं';

  @override
  String get featurePresentationMakerText => 'प्रस्तुति बनाएं';

  @override
  String get featurePresentationMakerInput => 'कृपया इस विषय पर एक PowerPoint प्रस्तुति बनाएं ';

  @override
  String get featureAiTranslationTitle => 'अनुवाद';

  @override
  String get featureAiTranslationDesc => 'टेक्स्ट और छवियों का तुरंत अनुवाद करें';

  @override
  String get featureAiTranslationText => 'टेक्स्ट और फोटो का अनुवाद करें';

  @override
  String get featureAiTranslationInput => 'इस टेक्स्ट का अंग्रेजी में अनुवाद करें: ';

  @override
  String get featureMessageFineTuningTitle => 'संदेश फाइन-ट्यूनिंग';

  @override
  String get featureMessageFineTuningDesc => 'व्याकरण, टोन और स्पष्टता में सुधार करें';

  @override
  String get featureMessageFineTuningText => 'मेरे संदेश में सुधार करें';

  @override
  String get featureMessageFineTuningInput => 'कृपया बेहतर स्पष्टता और व्याकरण के लिए इस संदेश में सुधार करें: ';

  @override
  String get featureProfessionalWritingTitle => 'पेशेवर लेखन';

  @override
  String get featureProfessionalWritingText => 'पेशेवर सामग्री लिखें';

  @override
  String get featureProfessionalWritingInput => 'इस विषय पर एक पेशेवर ईमेल/रिपोर्ट/प्रस्ताव लिखें ';

  @override
  String get featureSmartSummarizationTitle => 'स्मार्ट सारांश';

  @override
  String get featureSmartSummarizationText => 'जानकारी का सारांश दें';

  @override
  String get featureSmartSummarizationInput => 'इस जानकारी का सारांश दें: ';

  @override
  String get featureSmartPlanningTitle => 'स्मार्ट प्लानिंग';

  @override
  String get featureSmartPlanningText => 'योजना में मदद करें';

  @override
  String get featureSmartPlanningInput => 'मेरी योजना बनाने में मदद करें ';

  @override
  String get featureEntertainmentGuideTitle => 'मनोरंजन गाइड';

  @override
  String get featureEntertainmentGuideText => 'सिफारिशें प्राप्त करें';

  @override
  String get featureEntertainmentGuideInput => 'इस बारे में फिल्में/किताबें/संगीत की सिफारिश करें ';

  @override
  String get proBadge => 'प्रो';

  @override
  String get localRecommendationDetected => 'मैंने पाया कि आप स्थानीय सिफारिशें खोज रहे हैं!';

  @override
  String get premiumFeaturesInclude => '✨ प्रीमियम सुविधाओं में शामिल हैं:';

  @override
  String get premiumLocationFeaturesList => '• स्मार्ट स्थान क्वेरी पहचान\n• रियल-टाइम स्थानीय खोज परिणाम\n• दिशा-निर्देशों के साथ मैप्स एकीकरण\n• फोटो, रेटिंग और समीक्षाएं\n• खुलने का समय और संपर्क जानकारी';

  @override
  String pdfLimitReached(Object limit) {
    return 'आपने सभी $limit आजीवन PDF निर्माण का उपयोग कर लिया है।';
  }

  @override
  String get upgradeToPremiumFor => '✨ इसके लिए प्रीमियम में अपग्रेड करें:';

  @override
  String get pdfPremiumFeaturesList => '• असीमित PDF निर्माण\n• पेशेवर-गुणवत्ता दस्तावेज़\n• कोई प्रतीक्षा अवधि नहीं\n• सभी प्रीमियम सुविधाएं';

  @override
  String docAnalysisLimitReached(Object limit) {
    return 'आपने सभी $limit आजीवन दस्तावेज़ विश्लेषण का उपयोग कर लिया है।';
  }

  @override
  String get docAnalysisPremiumFeaturesList => '• असीमित दस्तावेज़ विश्लेषण\n• उन्नत फ़ाइल प्रोसेसिंग\n• PDF, Word, Excel समर्थन\n• सभी प्रीमियम सुविधाएं';

  @override
  String placesLimitReached(Object limit) {
    return 'आपने सभी $limit आजीवन स्थान खोज का उपयोग कर लिया है।';
  }

  @override
  String get placesPremiumFeaturesList => '• असीमित स्थान खोज\n• उन्नत स्थान खोज\n• रियल-टाइम व्यवसाय जानकारी\n• सभी प्रीमियम सुविधाएं';

  @override
  String get pptxPremiumDesc => 'AI सहायता के साथ पेशेवर PowerPoint प्रस्तुतियां बनाएं। यह सुविधा केवल प्रीमियम सदस्यों के लिए उपलब्ध है।';

  @override
  String get premiumBenefits => '✨ प्रीमियम लाभ:';

  @override
  String get pptxPremiumBenefitsList => '• पेशेवर PPTX प्रस्तुतियां बनाएं\n• असीमित प्रस्तुति निर्माण\n• कस्टम थीम और लेआउट\n• सभी प्रीमियम AI सुविधाएं अनलॉक';

  @override
  String get aiImageGenerationTitle => 'AI छवि निर्माण';

  @override
  String get aiImageGenerationSubtitle => 'वर्णन करें कि आप क्या बनाना चाहते हैं';

  @override
  String get tipsTitle => '💡 टिप्स:';

  @override
  String get aiImageTips => '• शैली: यथार्थवादी, कार्टून, डिजिटल आर्ट\n• प्रकाश और मूड विवरण\n• रंग और संरचना';

  @override
  String get aiImagePremiumTitle => 'AI छवि निर्माण - प्रीमियम सुविधा';

  @override
  String get aiImagePremiumDesc => 'अपनी कल्पना से शानदार कलाकृति और छवियां बनाएं। यह सुविधा प्रीमियम सदस्यों के लिए उपलब्ध है।';

  @override
  String get aiPersonality => 'AI व्यक्तित्व';

  @override
  String get resetToDefault => 'डिफ़ॉल्ट पर रीसेट करें';

  @override
  String get resetToDefaultConfirm => 'क्या आप वाकई डिफ़ॉल्ट AI व्यक्तित्व सेटिंग्स पर रीसेट करना चाहते हैं? यह सभी कस्टम सेटिंग्स को ओवरराइट कर देगा।';

  @override
  String get aiPersonalitySettingsSaved => 'AI व्यक्तित्व सेटिंग्स सहेजी गईं';

  @override
  String get saveFailedTryAgain => 'सहेजना विफल, कृपया पुनः प्रयास करें';

  @override
  String errorSaving(String error) {
    return 'सहेजने में त्रुटि: $error';
  }

  @override
  String get resetToDefaultSettings => 'डिफ़ॉल्ट सेटिंग्स पर रीसेट करें';

  @override
  String resetFailed(String error) {
    return 'रीसेट विफल: $error';
  }

  @override
  String get aiAvatarUpdatedSaved => 'AI अवतार अपडेट और सहेजा गया!';

  @override
  String get failedUpdateAiAvatar => 'AI अवतार अपडेट करने में विफल। कृपया पुनः प्रयास करें।';

  @override
  String get friendly => 'मित्रवत';

  @override
  String get professional => 'पेशेवर';

  @override
  String get witty => 'मज़ाकिया';

  @override
  String get caring => 'देखभाल करने वाला';

  @override
  String get energetic => 'ऊर्जावान';

  @override
  String get serious => 'गंभीर';

  @override
  String get light => 'हल्का';

  @override
  String get dry => 'सूखा';

  @override
  String get heavy => 'भारी';

  @override
  String get casual => 'अनौपचारिक';

  @override
  String get formal => 'औपचारिक';

  @override
  String get techSavvy => 'तकनीक-प्रेमी';

  @override
  String get supportive => 'सहायक';

  @override
  String get concise => 'संक्षिप्त';

  @override
  String get detailed => 'विस्तृत';

  @override
  String get generalKnowledge => 'सामान्य ज्ञान';

  @override
  String get technology => 'प्रौद्योगिकी';

  @override
  String get business => 'व्यापार';

  @override
  String get creative => 'रचनात्मक';

  @override
  String get academic => 'शैक्षणिक';

  @override
  String get done => 'हो गया';

  @override
  String get previewTextSize => 'टेक्स्ट साइज़ प्रीव्यू';

  @override
  String get adjustSliderTextSize => 'टेक्स्ट साइज़ बदलने के लिए नीचे स्लाइडर को समायोजित करें';

  @override
  String get textSizeChangeNote => 'HowAI में टेक्स्ट का पूर्वावलोकन करने के लिए स्लाइडर का उपयोग करें।';

  @override
  String get resetToDefaultButton => 'डिफ़ॉल्ट पर रीसेट करें';

  @override
  String get defaultFontSize => 'डिफ़ॉल्ट';

  @override
  String get editProfile => 'प्रोफाइल संपादित करें';

  @override
  String get save => 'सहेजें';

  @override
  String get tapToChangePhoto => 'फोटो बदलने के लिए टैप करें';

  @override
  String get displayName => 'प्रदर्शन नाम';

  @override
  String get enterYourName => 'अपना नाम दर्ज करें';

  @override
  String get avatarUpdatedSaved => 'अवतार अपडेट और सहेजा गया!';

  @override
  String get failedUpdateAvatar => 'अवतार अपडेट करने में विफल। कृपया पुनः प्रयास करें।';

  @override
  String get premiumBadge => 'प्रीमियम';

  @override
  String get howAiUnderstandsYou => 'AI आपको कैसे समझता है';

  @override
  String get unlockPersonalizedAiAnalysis => 'व्यक्तिगत AI विश्लेषण अनलॉक करें';

  @override
  String get chatMoreToHelpAi => 'AI को आपकी प्राथमिकताएं समझने में मदद करने के लिए और चैट करें';

  @override
  String get friendlyDirectAnalytical => 'मित्रवत, सीधा, विश्लेषणात्मक...';

  @override
  String get interests => 'रुचियां';

  @override
  String get technologyProductivityAi => 'प्रौद्योगिकी, उत्पादकता, AI...';

  @override
  String get personality => 'व्यक्तित्व';

  @override
  String get curiousDetailOriented => 'जिज्ञासु, विस्तार-उन्मुख...';

  @override
  String get expertise => 'विशेषज्ञता';

  @override
  String get intermediateToAdvanced => 'मध्यवर्ती से उन्नत...';

  @override
  String get unlockAiInsights => 'AI अंतर्दृष्टि अनलॉक करें';

  @override
  String get upgradeToPremium => 'प्रीमियम में अपग्रेड करें';

  @override
  String get profileAndAbout => 'प्रोफाइल और हमारे बारे में';

  @override
  String get about => 'हमारे बारे में';

  @override
  String get aboutHowAi => 'HowAI के बारे में';

  @override
  String get learnStoryBehindApp => 'ऐप के पीछे की कहानी जानें';

  @override
  String get user => 'उपयोगकर्ता';

  @override
  String get howAiAgent => 'HowAI एजेंट';

  @override
  String get resetUsageStatistics => 'उपयोग आंकड़े रीसेट करें';

  @override
  String get failedResetUsageStatistics => 'उपयोग आंकड़े रीसेट करने में विफल';

  @override
  String get debugReviewThreshold => 'डीबग: समीक्षा सीमा';

  @override
  String currentAiMessages(int count) {
    return 'वर्तमान AI संदेश: $count';
  }

  @override
  String currentThreshold(int count) {
    return 'वर्तमान सीमा: $count';
  }

  @override
  String get setNewThreshold => 'नई सीमा सेट करें (1-20):';

  @override
  String get enterThreshold => 'सीमा दर्ज करें (1-20)';

  @override
  String get enterValidNumber => 'कृपया 1 और 20 के बीच एक वैध संख्या दर्ज करें';

  @override
  String get set => 'सेट करें';

  @override
  String get streetViewUrlCopied => 'स्ट्रीट व्यू URL कॉपी किया गया!';

  @override
  String get couldNotOpenStreetView => 'स्ट्रीट व्यू नहीं खोल सका';

  @override
  String get premiumAccount => 'प्रीमियम खाता';

  @override
  String get freeAccount => 'मुफ्त खाता';

  @override
  String get unlimitedAccessAllFeatures => 'सभी सुविधाओं तक असीमित पहुंच';

  @override
  String get weeklyUsageLimitsApply => 'साप्ताहिक उपयोग सीमाएं लागू होती हैं';

  @override
  String get featureAccess => 'सुविधा पहुंच';

  @override
  String get weeklyUsage => 'साप्ताहिक उपयोग';

  @override
  String get pdfGeneration => 'PDF निर्माण';

  @override
  String get placesExplorer => 'स्थान खोजकर्ता';

  @override
  String get presentationMaker => 'प्रस्तुति निर्माता';

  @override
  String get sharesDocumentAnalysisQuota => 'दस्तावेज़ विश्लेषण कोटा साझा करता है';

  @override
  String get usageReset => 'उपयोग रीसेट';

  @override
  String get weeklyResetSchedule => 'साप्ताहिक रीसेट शेड्यूल';

  @override
  String get usageWillResetSoon => 'उपयोग जल्द ही रीसेट होगा';

  @override
  String get resetsTomorrow => 'कल रीसेट होगा';

  @override
  String get voiceResponse => 'आवाज़ प्रतिक्रिया';

  @override
  String get automaticallyPlayAiResponses => 'आवाज़ के साथ AI प्रतिक्रियाएं स्वचालित रूप से चलाएं';

  @override
  String get systemVoice => 'सिस्टम आवाज़';

  @override
  String get selectedVoice => 'चयनित आवाज़';

  @override
  String get unknownVoice => 'अज्ञात';

  @override
  String get voiceSpeed => 'आवाज़ की गति';

  @override
  String get elevenLabsAiVoices => 'ElevenLabs AI आवाज़ें';

  @override
  String get premiumRequired => 'प्रीमियम आवश्यक';

  @override
  String get upgrade => 'अपग्रेड';

  @override
  String get premiumFeature => 'प्रीमियम सुविधा';

  @override
  String get upgradeToPremiumVoice => 'प्रीमियम में अपग्रेड करें';

  @override
  String get enterCityOrAddress => 'शहर या पता दर्ज करें';

  @override
  String get tokyoParisExample => 'जैसे \"टोक्यो\", \"पेरिस\", \"123 मेन स्ट्रीट\"';

  @override
  String get optionalBestPizza => 'वैकल्पिक: जैसे \"सबसे अच्छा पिज़्ज़ा\", \"लक्ज़री होटल\"';

  @override
  String get futuristicCityExample => 'जैसे, उड़ती कारों के साथ सूर्यास्त पर एक भविष्यवादी शहर';

  @override
  String searchFailed(String error) {
    return 'खोज विफल: $error';
  }

  @override
  String get aiAvatarNameHint => 'जैसे Alex, Agent, Helper, आदि।';

  @override
  String errorSavingAi(Object error) {
    return 'सहेजने में त्रुटि: $error';
  }

  @override
  String resetFailedAi(Object error) {
    return 'रीसेट विफल: $error';
  }

  @override
  String get aiAvatarUpdated => 'AI अवतार अपडेट और सहेजा गया!';

  @override
  String get failedUpdateAiAvatarMsg => 'AI अवतार अपडेट करने में विफल। कृपया पुनः प्रयास करें।';

  @override
  String get saveButton => 'सहेजें';

  @override
  String get resetToDefaultTooltip => 'डिफ़ॉल्ट पर रीसेट करें';

  @override
  String get featureShowcaseToolsModeTitle => '🔧 टूल्स मोड';

  @override
  String get featureShowcaseToolsModeDesc => 'बातचीत के लिए चैट मोड और छवि निर्माण, PDF निर्माण, और अधिक जैसी त्वरित क्रियाओं के लिए टूल्स मोड के बीच स्विच करें!';

  @override
  String get featureShowcaseQuickActionsTitle => '⚡ त्वरित क्रियाएँ';

  @override
  String get featureShowcaseQuickActionsDesc => 'छवि निर्माण, PDF निर्माण, अनुवाद, प्रस्तुतियां, और स्थान खोज जैसे त्वरित टूल्स तक पहुंचने के लिए यहां टैप करें।';

  @override
  String get featureShowcaseWebSearchTitle => '🌐 रियल-टाइम वेब सर्च';

  @override
  String get featureShowcaseWebSearchDesc => 'इंटरनेट से नवीनतम जानकारी प्राप्त करें! वर्तमान घटनाओं, स्टॉक मूल्यों और लाइव डेटा के लिए एकदम सही।';

  @override
  String get featureShowcaseDeepResearchTitle => '🧠 डीप रिसर्च मोड';

  @override
  String get featureShowcaseDeepResearchDesc => 'जटिल विश्लेषण और संपूर्ण समस्या-समाधान के लिए हमारे सबसे उन्नत रीज़निंग मॉडल तक पहुंचें।';

  @override
  String get featureShowcaseDrawerButtonTitle => '📋 बातचीत और सेटिंग्स';

  @override
  String get featureShowcaseDrawerButtonDesc => 'साइड पैनल खोलने के लिए यहां टैप करें जहां आप अपनी सभी बातचीत देख सकते हैं, उनमें खोज सकते हैं, और अपनी सेटिंग्स तक पहुंच सकते हैं।';

  @override
  String get placesExplorerTitle => 'स्थान खोजकर्ता';

  @override
  String get placesExplorerDesc => 'AI अंतर्दृष्टि के साथ कहीं भी रेस्तरां, आकर्षण और सेवाएं खोजें';

  @override
  String get documentAnalysisTitle => 'दस्तावेज़ विश्लेषण';

  @override
  String get webSearchUpgradeTitle => 'वेब खोज अपग्रेड';

  @override
  String get webSearchUpgradeDesc => 'इस सुविधा के लिए प्रीमियम सदस्यता आवश्यक है। इस सुविधा का उपयोग करने के लिए कृपया अपग्रेड करें।';

  @override
  String get deepResearchUpgradeTitle => 'डीप रिसर्च मोड';

  @override
  String get deepResearchUpgradeDesc => 'डीप रिसर्च मोड अधिक संपूर्ण विश्लेषण और अंतर्दृष्टि के लिए उच्च रीज़निंग प्रयास के साथ gpt-5.2 का उपयोग करता है। यह प्रीमियम सुविधा व्यापक स्पष्टीकरण, एकाधिक दृष्टिकोण और गहन तार्किक रीज़निंग प्रदान करती है।\n\nउन्नत AI क्षमताओं तक पहुंचने के लिए अपग्रेड करें!';

  @override
  String get hideKeyboard => 'कीबोर्ड छुपाएं';

  @override
  String get knowledgeHubTitle => 'नॉलेज हब';

  @override
  String get knowledgeHubPremiumDialogTitle => 'नॉलेज हब (प्रीमियम)';

  @override
  String get knowledgeHubPremiumDialogMessage => 'नॉलेज हब बातचीत के दौरान आपकी व्यक्तिगत प्राथमिकताओं, तथ्यों और लक्ष्यों को याद रखने में HowAI की मदद करता है।\n\nइस सुविधा का उपयोग करने के लिए प्रीमियम में अपग्रेड करें।';

  @override
  String get knowledgeHubReturn => 'वापस करना';

  @override
  String get knowledgeHubGoToSubscription => 'सब्सक्रिप्शन पर जाएं';

  @override
  String get knowledgeHubNewMemoryTitle => 'नई स्मृति';

  @override
  String get knowledgeHubEditMemoryTitle => 'मेमोरी संपादित करें';

  @override
  String get knowledgeHubDeleteDialogTitle => 'मेमोरी हटाएँ';

  @override
  String get knowledgeHubDeleteDialogMessage => 'यह मेमोरी आइटम हटाएं? इसे असंपादित नहीं किया जा सकता है।';

  @override
  String get knowledgeHubUseRecentChatMessage => 'हालिया चैट संदेश का उपयोग करें';

  @override
  String get knowledgeHubAttachDocument => 'दस्तावेज़ संलग्न करें';

  @override
  String get knowledgeHubAttachingDocument => 'दस्तावेज़ संलग्न किया जा रहा है...';

  @override
  String get knowledgeHubAttachedSources => 'संलग्न स्रोत';

  @override
  String get knowledgeHubFieldTitle => 'शीर्षक';

  @override
  String get knowledgeHubFieldShortTitleHint => 'संक्षिप्त स्मृति शीर्षक';

  @override
  String get knowledgeHubFieldContent => 'सामग्री';

  @override
  String get knowledgeHubFieldRememberContentHint => 'HowAI को क्या याद रखना चाहिए?';

  @override
  String get knowledgeHubDocumentTextHidden => 'दस्तावेज़ का टेक्स्ट यहां छिपा रहता है. हाउएआई मेमोरी संदर्भ में निकाली गई दस्तावेज़ सामग्री का उपयोग करेगा।';

  @override
  String get knowledgeHubFieldType => 'प्रकार';

  @override
  String get knowledgeHubFieldTags => 'टैग';

  @override
  String get knowledgeHubFieldTagsOptional => 'टैग (वैकल्पिक)';

  @override
  String get knowledgeHubFieldTagsHint => 'अल्पविराम, अलग, टैग';

  @override
  String get knowledgeHubPinned => 'पिन की गई';

  @override
  String get knowledgeHubPinnedOnly => 'केवल पिन किया गया';

  @override
  String get knowledgeHubUseInContext => 'एआई संदर्भ में उपयोग करें';

  @override
  String get knowledgeHubAllTypes => 'सभी प्रकार के';

  @override
  String get knowledgeHubApply => 'आवेदन करना';

  @override
  String get knowledgeHubEdit => 'संपादन करना';

  @override
  String get knowledgeHubPin => 'नत्थी करना';

  @override
  String get knowledgeHubUnpin => 'अनपिन';

  @override
  String get knowledgeHubDisableInContext => 'संदर्भ में अक्षम करें';

  @override
  String get knowledgeHubEnableInContext => 'संदर्भ में सक्षम करें';

  @override
  String get knowledgeHubFiltersTitle => 'फिल्टर';

  @override
  String get knowledgeHubFiltersTooltip => 'फिल्टर';

  @override
  String get knowledgeHubSearchHint => 'स्मृति खोजें';

  @override
  String get knowledgeHubNoMatches => 'कोई भी मेमोरी आइटम आपके फ़िल्टर से मेल नहीं खाता.';

  @override
  String get knowledgeHubModeFromChat => 'चैट से';

  @override
  String get knowledgeHubModeFromChatDesc => 'किसी हालिया संदेश को स्मृति के रूप में सहेजें';

  @override
  String get knowledgeHubModeTypeManually => 'मैन्युअल रूप से टाइप करें';

  @override
  String get knowledgeHubModeTypeManuallyDesc => 'एक कस्टम मेमोरी प्रविष्टि लिखें';

  @override
  String get knowledgeHubModeFromDocument => 'दस्तावेज़ से';

  @override
  String get knowledgeHubModeFromDocumentDesc => 'फ़ाइल संलग्न करें और निकाले गए ज्ञान को संग्रहीत करें';

  @override
  String get knowledgeHubSelectMessageToLink => 'लिंक करने के लिए एक संदेश चुनें';

  @override
  String get knowledgeHubSpeakerYou => 'आप';

  @override
  String get knowledgeHubSpeakerHowAi => 'हाउएआई';

  @override
  String get knowledgeHubMemoryTypePreference => 'वरीयता';

  @override
  String get knowledgeHubMemoryTypeFact => 'तथ्य';

  @override
  String get knowledgeHubMemoryTypeGoal => 'लक्ष्य';

  @override
  String get knowledgeHubMemoryTypeConstraint => 'बाधा';

  @override
  String get knowledgeHubMemoryTypeOther => 'अन्य';

  @override
  String get knowledgeHubSourceStatusProcessing => 'प्रसंस्करण';

  @override
  String get knowledgeHubSourceStatusReady => 'तैयार';

  @override
  String get knowledgeHubSourceStatusFailed => 'असफल';

  @override
  String get knowledgeHubDefaultSavedMemoryTitle => 'सहेजी गई मेमोरी';

  @override
  String get knowledgeHubDefaultDocumentMemoryTitle => 'दस्तावेज़ स्मृति';

  @override
  String get knowledgeHubPremiumBlockedTitle => 'नॉलेज हब एक प्रीमियम सुविधा है';

  @override
  String get knowledgeHubPremiumBlockedDesc => 'मुख्य विवरण एक बार सहेजें, और HowAI उन्हें भविष्य की चैट में याद रखता है ताकि आपको खुद को दोहराने की आवश्यकता न हो।';

  @override
  String get knowledgeHubFeatureCaptureTitle => 'जो मायने रखता है उसे पकड़ें';

  @override
  String get knowledgeHubFeatureCaptureDesc => 'प्राथमिकताओं, लक्ष्यों और बाधाओं को सीधे संदेशों से सहेजें।';

  @override
  String get knowledgeHubFeatureRepliesTitle => 'बेहतर उत्तर प्राप्त करें';

  @override
  String get knowledgeHubFeatureRepliesDesc => 'प्रासंगिक स्मृति का उपयोग संदर्भ में किया जाता है इसलिए प्रतिक्रियाएँ अधिक व्यक्तिगत और सुसंगत लगती हैं।';

  @override
  String get knowledgeHubFeatureControlTitle => 'अपनी याददाश्त पर नियंत्रण रखें';

  @override
  String get knowledgeHubFeatureControlDesc => 'किसी भी समय एक ही स्थान से आइटम संपादित करें, पिन करें, अक्षम करें या हटाएं।';

  @override
  String get knowledgeHubSettingsTitle => 'मेमोरी और वैयक्तिकरण';

  @override
  String get knowledgeHubSettingsDescription => 'चुनें कि HowAI स्थायी जानकारी का उपयोग या उसे कब सीख सकता है। गोपनीय और संवेदनशील जानकारी अपने आप सहेजी नहीं जाती।';

  @override
  String get knowledgeHubPersonalization => 'जवाबों में मेमोरी का उपयोग करें';

  @override
  String get knowledgeHubPersonalizationDesc => 'चैट और वॉइस को व्यक्तिगत बनाने के लिए सक्रिय नॉलेज हब आइटम का उपयोग करें।';

  @override
  String get knowledgeHubLearnChats => 'लंबी चैट से सीखें';

  @override
  String get knowledgeHubLearnChatsDesc => 'सार्थक बातचीत के बाद उपयोगकर्ता द्वारा बताई गई उपयोगी जानकारी की समीक्षा करें।';

  @override
  String get knowledgeHubLearnVoice => 'वॉइस कॉल के बाद सीखें';

  @override
  String get knowledgeHubLearnVoiceDesc => 'स्थायी जानकारी के लिए कम से कम पाँच उपयोगकर्ता टर्न वाली कॉल की समीक्षा करें।';

  @override
  String get knowledgeHubSettingsSave => 'सेटिंग सहेजें';

  @override
  String get knowledgeHubSettingsSaved => 'मेमोरी सेटिंग सहेजी गईं।';

  @override
  String knowledgeHubSuggestedTitle(int count) {
    return 'सुझाई गई मेमोरी ($count)';
  }

  @override
  String get knowledgeHubSuggestedDescription => 'HowAI द्वारा अनुमानित जानकारी का उपयोग होने से पहले उसकी समीक्षा करें।';

  @override
  String get knowledgeHubSuggestionAdd => 'जोड़ें';

  @override
  String get knowledgeHubSuggestionDismiss => 'खारिज करें';

  @override
  String get knowledgeHubSuggestionReviewFailed => 'उस सुझाई गई मेमोरी को अपडेट नहीं किया जा सका।';

  @override
  String get knowledgeHubUpgradeToPremium => 'प्रीमियम में अपग्रेड करें';

  @override
  String get knowledgeHubWhatIsTitle => 'नॉलेज हब क्या है?';

  @override
  String get knowledgeHubWhatIsDesc => 'एक व्यक्तिगत मेमोरी स्पेस जहां आप मुख्य विवरण एक बार सहेजते हैं, ताकि हाउएआई भविष्य के उत्तरों में उनका उपयोग कर सके।';

  @override
  String get knowledgeHubHowToStartTitle => 'शुरुआत कैसे करें';

  @override
  String get knowledgeHubStep1 => 'नई मेमोरी टैप करें या किसी भी चैट संदेश से सेव का उपयोग करें।';

  @override
  String get knowledgeHubStep2 => 'प्रकार चुनें (वरीयता, लक्ष्य, तथ्य, बाधा)।';

  @override
  String get knowledgeHubStep3 => 'मेमोरी को बाद में मिलान करना आसान बनाने के लिए टैग जोड़ें।';

  @override
  String get knowledgeHubStep4 => 'महत्वपूर्ण यादों को संदर्भ में प्राथमिकता देने के लिए उन्हें पिन करें।';

  @override
  String get knowledgeHubExampleTitle => 'उदाहरण यादें';

  @override
  String get knowledgeHubExamplePreferenceContent => 'मेरे सारांश संक्षिप्त और सटीक रखें।';

  @override
  String get knowledgeHubExampleGoalContent => 'मैं उत्पाद प्रबंधक साक्षात्कार की तैयारी कर रहा हूं।';

  @override
  String get knowledgeHubExampleConstraintContent => 'अनुवादित आउटपुट में स्थानीय फ़ाइल पथ शामिल न करें।';

  @override
  String get knowledgeHubSnackDuplicateMemory => 'ऐसी ही एक स्मृति पहले से मौजूद है.';

  @override
  String get knowledgeHubSnackCreateFailed => 'स्मृति बनाने में विफल.';

  @override
  String get knowledgeHubSnackUpdateFailed => 'मेमोरी अपडेट करने में विफल.';

  @override
  String get knowledgeHubSnackPinUpdateFailed => 'पिन स्थिति अपडेट करने में विफल.';

  @override
  String get knowledgeHubSnackActiveUpdateFailed => 'सक्रिय स्थिति अपडेट करने में विफल.';

  @override
  String get knowledgeHubSnackDeleteFailed => 'स्मृति हटाने में विफल.';

  @override
  String get knowledgeHubSnackLinkedTrimmed => 'लिंक किए गए संदेश को मेमोरी की लंबाई के अनुसार छोटा कर दिया गया था।';

  @override
  String get knowledgeHubSnackAttachExtractFailed => 'दस्तावेज़ संलग्न करने और निकालने में विफल.';

  @override
  String get knowledgeHubSnackAddTextOrAttach => 'सहेजने से पहले टेक्स्ट जोड़ें या पढ़ने योग्य दस्तावेज़ संलग्न करें।';

  @override
  String get knowledgeHubNoRecentMessages => 'कोई हालिया संदेश नहीं मिला.';

  @override
  String get knowledgeHubSnackNothingToSave => 'इस संदेश से बचाने के लिए कुछ भी नहीं है.';

  @override
  String get knowledgeHubSnackSaved => 'नॉलेज हब में सहेजा गया.';

  @override
  String get knowledgeHubSnackAlreadyExists => 'यह मेमोरी आपके नॉलेज हब में पहले से मौजूद है।';

  @override
  String get knowledgeHubSnackSaveFailed => 'स्मृति सहेजने में विफल. कृपया पुन: प्रयास करें।';

  @override
  String get knowledgeHubSnackTitleContentRequired => 'शीर्षक और सामग्री आवश्यक है.';

  @override
  String get knowledgeHubSaveDialogTitle => 'नॉलेज हब में सहेजें';

  @override
  String get knowledgeHubUpgradeLimitMessage => 'नॉलेज हब एक प्रीमियम सुविधा है। बातचीत के दौरान व्यक्तिगत यादों को सहेजने और उनका पुन: उपयोग करने के लिए अपग्रेड करें।';

  @override
  String get knowledgeHubUpgradeBenefit1 => 'चैट संदेशों से व्यक्तिगत स्मृति सहेजें';

  @override
  String get knowledgeHubUpgradeBenefit2 => 'एआई प्रतिक्रियाओं में सहेजे गए मेमोरी संदर्भ का उपयोग करें';

  @override
  String get knowledgeHubUpgradeBenefit3 => 'अपने ज्ञान केंद्र को प्रबंधित और व्यवस्थित करें';

  @override
  String get knowledgeHubMoreActions => 'अधिक';

  @override
  String get knowledgeHubAddToMemory => 'मेमोरी में जोड़ें';

  @override
  String get knowledgeHubAddToMemoryDesc => 'इस संदेश से तुरंत सेव करें';

  @override
  String get knowledgeHubReviewAndSave => 'समीक्षा करें और सहेजें';

  @override
  String get knowledgeHubReviewAndSaveDesc => 'शीर्षक, सामग्री, प्रकार और टैग संपादित करें';

  @override
  String get knowledgeHubQuickTranslate => 'त्वरित अनुवाद';

  @override
  String get knowledgeHubRecentTargets => 'हाल के लक्ष्य';

  @override
  String get knowledgeHubChooseLanguage => 'भाषा चुनें';

  @override
  String get knowledgeHubTranslateToAnotherLanguage => 'किसी अन्य भाषा में अनुवाद करें';

  @override
  String knowledgeHubTranslateTo(String language) {
    return '$language में अनुवाद करें';
  }

  @override
  String get leaveReview => 'समीक्षा छोड़ें';

  @override
  String get voiceSamplePreviewText => 'नमस्ते, यह हाउएआई की ओर से एक नमूना ध्वनि पूर्वावलोकन है।';

  @override
  String get voiceSampleGenerateFailed => 'नमूना ऑडियो उत्पन्न करने में असमर्थ.';

  @override
  String get voiceSampleUnavailable => 'आवाज का नमूना उपलब्ध नहीं है. कृपया इलेवनलैब्स सेटअप की जाँच करें।';

  @override
  String get voiceSamplePlayFailed => 'आवाज का नमूना नहीं चलाया जा सका.';

  @override
  String get voicePlaybackHowItWorksTitle => 'वॉइस प्लेबैक कैसे काम करता है';

  @override
  String get voicePlaybackHowItWorksFree => 'निःशुल्क: संदेश प्लेबैक के लिए अपने डिवाइस की आवाज़ का उपयोग करें।';

  @override
  String get voicePlaybackHowItWorksPremium => 'प्रीमियम: अधिक प्राकृतिक ध्वनि के लिए इलेवनलैब्स आवाज़ों पर स्विच करें।';

  @override
  String get voicePlaybackHowItWorksTrySample => 'चुनने से पहले आवाज़ों का परीक्षण करने के लिए नमूना प्ले बटन का उपयोग करें।';

  @override
  String get voicePlaybackHowItWorksSpeedNote => 'सिस्टम वॉयस स्पीड और इलेवनलैब्स स्पीड को अलग से कॉन्फ़िगर किया गया है।';

  @override
  String get voiceFreeSystemTitle => 'फ्री सिस्टम वॉयस';

  @override
  String get voiceDeviceTtsTitle => 'डिवाइस टेक्स्ट-टू-स्पीच';

  @override
  String get voiceDeviceTtsDescription => 'मुफ़्त आवाज़ जो आपके डिवाइस इंजन के साथ AI प्रतिक्रियाओं को पढ़ती है।';

  @override
  String get voiceStopSample => 'नमूना बंद करो';

  @override
  String get voicePlaySample => 'नमूना खेलें';

  @override
  String get voiceLoadingVoices => 'उपलब्ध आवाजें लोड हो रही हैं...';

  @override
  String voiceSystemSpeed(String speed) {
    return 'सिस्टम ध्वनि गति (${speed}x)';
  }

  @override
  String get voiceSystemSpeedDescription => 'निःशुल्क डिवाइस टेक्स्ट-टू-स्पीच प्लेबैक के लिए उपयोग किया जाता है।';

  @override
  String get voiceSpeedMinSystem => '0.5x';

  @override
  String get voiceSpeedMaxSystem => '1.2x';

  @override
  String get voicePremiumElevenLabsTitle => 'प्रीमियम इलेवनलैब्स वॉयस';

  @override
  String get voicePremiumElevenLabsDesc => 'समृद्ध स्वर और स्पष्टता के साथ स्टूडियो-गुणवत्ता वाली AI आवाज़ें।';

  @override
  String get voicePremiumEngineTitle => 'प्रीमियम प्लेबैक इंजन';

  @override
  String get voiceSystemTts => 'सिस्टम टीटीएस';

  @override
  String get voiceElevenLabs => 'इलेवनलैब्स';

  @override
  String voiceElevenLabsSpeed(String speed) {
    return 'इलेवनलैब्स गति (${speed}x)';
  }

  @override
  String get voiceSpeedMinElevenLabs => '0.8x';

  @override
  String get voiceSpeedMaxElevenLabs => '1.5x';

  @override
  String get voicePremiumUpgradeDescription => 'प्राकृतिक इलेवनलैब्स आवाज़ों और ध्वनि पूर्वावलोकन को अनलॉक करने के लिए प्रीमियम में अपग्रेड करें।';

  @override
  String get account => 'खाता';

  @override
  String get signedIn => 'साइन इन है';

  @override
  String get signIn => 'साइन इन';

  @override
  String get signUp => 'साइन अप';

  @override
  String get signInToHowAI => 'HowAI में साइन इन करें';

  @override
  String get signUpToHowAI => 'HowAI में साइन अप करें';

  @override
  String get continueWithGoogle => 'Google के साथ जारी रखें';

  @override
  String get continueWithApple => 'Apple के साथ जारी रखें';

  @override
  String get orContinueWithEmail => 'या ईमेल से जारी रखें';

  @override
  String get emailAddress => 'ईमेल पता';

  @override
  String get emailPlaceholder => 'you@example.com';

  @override
  String get password => 'पासवर्ड';

  @override
  String get pleaseEnterYourEmail => 'कृपया अपना ईमेल दर्ज करें';

  @override
  String get pleaseEnterValidEmail => 'कृपया मान्य ईमेल दर्ज करें';

  @override
  String get pleaseEnterYourPassword => 'कृपया अपना पासवर्ड दर्ज करें';

  @override
  String get passwordMustBeAtLeast6Characters => 'पासवर्ड कम से कम 6 अक्षरों का होना चाहिए';

  @override
  String get alreadyHaveAnAccountSignIn => 'क्या आपका पहले से खाता है? साइन इन करें';

  @override
  String get dontHaveAnAccountSignUp => 'खाता नहीं है? साइन अप करें';

  @override
  String get continueWithoutAccount => 'बिना खाते के जारी रखें';

  @override
  String get yourDataWillOnlyBeStoredLocallyOnThisDevice => 'आपका डेटा केवल इस डिवाइस पर स्थानीय रूप से संग्रहीत होगा';

  @override
  String get syncYourDataAcrossDevices => 'अपने डेटा को सभी डिवाइसों में सिंक करें';

  @override
  String get userProfile => 'यूज़र प्रोफ़ाइल';

  @override
  String get defaultUserName => 'यूज़र';

  @override
  String get knowledgeHubManageSavedMemory => 'सहेजी गई मेमोरी प्रबंधित करें';

  @override
  String get chatLandingTitle => 'मैं आपकी कैसे मदद कर सकता हूँ?';

  @override
  String get chatLandingSubtitle => 'लिखें, बोलें या मुझे दिखाएँ कि आप क्या देख रहे हैं।';

  @override
  String get chatLandingTipCompact => 'टिप: फ़ोटो, फाइलें, PDF और इमेज टूल्स के लिए + दबाएं।';

  @override
  String get chatLandingTipFull => 'टिप: फ़ोटो, फाइलें, PDF स्कैन, अनुवाद और इमेज जनरेशन के लिए + दबाएं।';

  @override
  String get premiumBannerTitle1 => 'अपनी पूरी क्षमता खोलें';

  @override
  String get premiumBannerSubtitle1 => 'प्रीमियम फीचर्स आपका इंतज़ार कर रहे हैं';

  @override
  String get premiumBannerTitle2 => 'असीमित रचनात्मकता के लिए तैयार हैं?';

  @override
  String get premiumBannerSubtitle2 => 'प्रीमियम के साथ सभी सीमाएँ हटाएँ';

  @override
  String get premiumBannerTitle3 => 'अपना AI अनुभव और आगे बढ़ाएँ';

  @override
  String get premiumBannerSubtitle3 => 'प्रीमियम सब कुछ अनलॉक करता है';

  @override
  String get premiumBannerTitle4 => 'प्रीमियम फीचर्स खोजें';

  @override
  String get premiumBannerSubtitle4 => 'उन्नत AI तक असीमित पहुंच';

  @override
  String get premiumBannerTitle5 => 'अपने वर्कफ़्लो को तेज करें';

  @override
  String get premiumBannerSubtitle5 => 'प्रीमियम सब कुछ संभव बनाता है';

  @override
  String get voiceCallFeatureTitle => 'आवाज़ और विज़न';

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
  String get voiceCallOneMinuteRemaining => 'इस कॉल में 1 मिनट शेष है';

  @override
  String get voiceCallSelectProfileFirst => 'कृपया पहले एक प्रोफ़ाइल चुनें।';

  @override
  String get voiceCallMicrophoneDeniedPermanently => 'माइक्रोफ़ोन की अनुमति अस्वीकृत है। कृपया इसे सेटिंग्स > प्राइवेसी > माइक्रोफ़ोन में सक्षम करें।';

  @override
  String get voiceCallMicrophoneRequired => 'वॉइस कॉल के लिए माइक्रोफ़ोन अनुमति आवश्यक है।';

  @override
  String get voiceCallNotConfigured => 'वॉइस कॉल कॉन्फ़िगर नहीं है। कृपया अपनी सेटिंग्स जांचें।';

  @override
  String get voiceCallConnectionTimedOut => 'कनेक्शन का समय समाप्त हो गया। कृपया फिर से प्रयास करें।';

  @override
  String get voiceCallConnectionFailed => 'वॉइस कॉल से कनेक्ट नहीं हो सका। कृपया फिर से प्रयास करें।';

  @override
  String get voiceCallConnectionIssue => 'वॉइस कॉल के दौरान कनेक्शन समस्या हुई। कृपया फिर से प्रयास करें।';

  @override
  String get voiceCallEndedTitle => 'कॉल समाप्त';

  @override
  String voiceCallSaveTranscriptPrompt(String duration) {
    return 'आपकी $duration की कॉल रिकॉर्ड हो गई है।\n\nक्या आप ट्रांसक्रिप्ट को नई बातचीत के रूप में सहेजना चाहेंगे?';
  }

  @override
  String get voiceCallDiscard => 'हटाएँ';

  @override
  String get voiceCallSaveAndView => 'सहेजें और देखें';

  @override
  String get voiceCallTranscriptSaveFailed => 'ट्रांसक्रिप्ट सहेजा नहीं जा सका। कृपया फिर से प्रयास करें।';

  @override
  String get voiceCallSavingTranscript => 'ट्रांसक्रिप्ट सहेजा जा रहा है...';

  @override
  String get voiceCallMicMuted => 'माइक म्यूट है';

  @override
  String get voiceCallAiSpeaking => 'एआई बोल रहा है...';

  @override
  String get voiceCallConnecting => 'कनेक्ट हो रहा है...';

  @override
  String get voiceCallTapToStart => 'शुरू करने के लिए टैप करें';

  @override
  String voiceCallElapsed(String time) {
    return 'बीता समय: $time';
  }

  @override
  String get voiceCallFreeTier => 'फ्री प्लान';

  @override
  String get voiceCallCalling => 'कॉल हो रही है...';

  @override
  String get voiceCallConnected => 'कनेक्टेड';

  @override
  String get voiceCallUnmute => 'अनम्यूट';

  @override
  String get voiceCallMute => 'म्यूट';

  @override
  String get voiceCallEndCall => 'कॉल समाप्त करें';

  @override
  String voiceCallConversationTitle(String time) {
    return 'वॉइस कॉल - $time';
  }

  @override
  String get speakButtonLabel => 'बोलें';

  @override
  String get speakButtonTooltip => 'वॉइस कॉल शुरू करें';

  @override
  String get back => 'वापस';

  @override
  String get menu => 'मेन्यू';

  @override
  String get voiceNoVoicesAvailable => 'इस डिवाइस पर कोई आवाज़ उपलब्ध नहीं है';

  @override
  String get memory => 'मेमोरी';

  @override
  String get research => 'शोध';

  @override
  String get thinkingLevel => 'सोचने का स्तर';

  @override
  String get thinkingAuto => 'अपने आप';

  @override
  String get thinkingFast => 'तेज़';

  @override
  String get thinkingBalanced => 'संतुलित';

  @override
  String get thinkingDeep => 'गहरा';

  @override
  String get thinkingLevelNote => 'ऊँचे स्तरों में अधिक समय और अधिक रीजनिंग टोकन लगते हैं।';

  @override
  String get deleteAccount => 'खाता हटाएँ';

  @override
  String get deleteAccountTitle => 'अपना खाता हटाएँ?';

  @override
  String get deleteAccountWarning => 'आपके खाते से जुड़ा सारा सर्वर डेटा स्थायी रूप से हटा दिया जाएगा: वार्तालाप, संदेश, अटैचमेंट, यादें, रिमाइंडर और ऑटोमेशन। स्टोर सब्सक्रिप्शन रद्द नहीं होते — आगे शुल्क रोकने के लिए Google Play या App Store में रद्द करें।';

  @override
  String get deleteAccountConfirm => 'खाता हटाएँ';

  @override
  String get deleteAccountFailed => 'खाता हटाना विफल रहा। कृपया फिर कोशिश करें।';

  @override
  String get exportMyData => 'मेरा डेटा निर्यात करें';

  @override
  String get exportMyDataSuccess => 'डेटा निर्यात हुआ।';

  @override
  String get exportMyDataFailed => 'आपका डेटा निर्यात नहीं हो सका। कृपया फिर कोशिश करें।';

  @override
  String get restorePurchasesSuccess => 'आपकी सदस्यता बहाल हो गई।';
}
