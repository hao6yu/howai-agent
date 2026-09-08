// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get appTitle => 'HowAI';

  @override
  String get settings => 'Cài đặt';

  @override
  String get chat => 'Trò chuyện';

  @override
  String get discover => 'Khám phá';

  @override
  String get send => 'Gửi';

  @override
  String get attachPhoto => 'Đính kèm ảnh';

  @override
  String get instructions => 'Hướng dẫn & Tính năng';

  @override
  String get profile => 'Hồ sơ';

  @override
  String get voiceSettings => 'Cài đặt Giọng nói';

  @override
  String get subscription => 'Đăng ký';

  @override
  String get usageStatistics => 'Thống kê Sử dụng';

  @override
  String get usageStatisticsDesc => 'Xem sử dụng và giới hạn hàng tuần của bạn';

  @override
  String get dataManagement => 'Quản lý Dữ liệu';

  @override
  String get clearChatHistory => 'Xóa Lịch sử Trò chuyện';

  @override
  String get cleanCachedFiles => 'Dọn dẹp Tệp Đã lưu';

  @override
  String get updateProfile => 'Cập nhật Hồ sơ';

  @override
  String get edit => 'Sửa';

  @override
  String get delete => 'Xóa';

  @override
  String get selectAll => 'Chọn Tất cả';

  @override
  String get unselectAll => 'Bỏ chọn Tất cả';

  @override
  String get translate => 'Dịch';

  @override
  String get drawerClearSearch => 'Xóa tìm kiếm';

  @override
  String drawerArchivedSection(Object count) {
    return 'Đã lưu trữ ($count)';
  }

  @override
  String get drawerConversationActionsTooltip => 'Thao tác hội thoại';

  @override
  String get drawerPin => 'Ghim';

  @override
  String get drawerUnpin => 'Bỏ ghim';

  @override
  String get drawerRename => 'Đổi tên';

  @override
  String get drawerArchive => 'Lưu trữ';

  @override
  String get drawerRestore => 'Khôi phục';

  @override
  String get drawerRenameTitle => 'Đổi tên hội thoại';

  @override
  String get drawerDeleteTitle => 'Xóa hội thoại?';

  @override
  String drawerDeleteBody(Object name) {
    return '“$name” và các tin nhắn sẽ bị xóa vĩnh viễn.';
  }

  @override
  String get drawerGroupToday => 'Hôm nay';

  @override
  String get drawerGroup7 => '7 ngày qua';

  @override
  String get drawerGroup30 => '30 ngày qua';

  @override
  String get drawerGroupOlder => 'Cũ hơn';

  @override
  String get drawerTierPro => 'Pro';

  @override
  String get drawerTierFree => 'Miễn phí';

  @override
  String get automationsTitle => 'Tự động hóa';

  @override
  String get refreshTooltip => 'Làm mới';

  @override
  String get actionsWaitingForReview => 'Đang chờ xem xét';

  @override
  String get actionsUpcoming => 'Sắp tới';

  @override
  String get actionsPaused => 'Tạm dừng';

  @override
  String get actionsCompleted => 'Đã hoàn thành';

  @override
  String automationNextRun(Object time) {
    return 'Tiếp theo: $time';
  }

  @override
  String automationLastRun(Object time) {
    return 'Lần hẹn cuối: $time';
  }

  @override
  String get automationOptionsTooltip => 'Tùy chọn tự động hóa';

  @override
  String get actionRunNow => 'Chạy ngay';

  @override
  String get actionSkipNext => 'Bỏ qua lần tới';

  @override
  String get actionComplete => 'Hoàn tất';

  @override
  String get actionSnooze => 'Khò…';

  @override
  String get actionDismissed => 'Đã bỏ qua hành động.';

  @override
  String get deliveryNoDevices => 'Thông báo không được gửi vì không có thiết bị nào được đăng ký.';

  @override
  String get deliveryFailed => 'Không thể gửi thông báo cuối cùng.';

  @override
  String snoozeSheetTitle(Object name) {
    return 'Khò $name';
  }

  @override
  String get snoozeSheetHint => 'Bạn vẫn xác nhận thời gian mới chính xác.';

  @override
  String get snoozeTenMinutes => 'Sau 10 phút';

  @override
  String get snoozeOneHour => 'Sau 1 giờ';

  @override
  String get snoozeTonight => 'Tối nay';

  @override
  String get snoozeTomorrowMorning => 'Sáng mai';

  @override
  String get noAutomationsTitle => 'Chưa có tự động hóa';

  @override
  String get noAutomationsBody => 'Hãy hỏi HowAI lời nhắc hoặc bản tin, rồi xem xét trước khi mọi thứ được kích hoạt.';

  @override
  String get createInChat => 'Tạo trong Chat';

  @override
  String get createAnotherInChat => 'Tạo cái khác trong Chat';

  @override
  String get backToChat => 'Quay lại Chat';

  @override
  String get automationsBetaTitle => 'Tự động hóa đang beta nội bộ';

  @override
  String get automationsBetaBody => 'Đăng nhập bằng tài khoản thử đã bật để tạo và quản lý tự động hóa.';

  @override
  String get pushDisabledTitle => 'Thông báo đang tắt';

  @override
  String get pushBannerTitle => 'Nhận cảnh báo tự động hóa trên thiết bị này';

  @override
  String get pushBannerBody => 'Cho phép HowAI thông báo khi một tự động hóa sẵn sàng.';

  @override
  String get enableAction => 'Bật';

  @override
  String get editMessage => 'Chỉnh sửa tin nhắn';

  @override
  String get copy => 'Sao chép';

  @override
  String get share => 'Chia sẻ';

  @override
  String get select => 'Chọn';

  @override
  String get cancel => 'Hủy';

  @override
  String get confirm => 'Xác nhận';

  @override
  String get ok => 'OK';

  @override
  String get holdToTalk => 'Giữ để Nói';

  @override
  String get listening => 'Đang lắng nghe...';

  @override
  String get processing => 'Đang xử lý...';

  @override
  String get couldNotAccessMic => 'Không thể truy cập micrô';

  @override
  String get cancelRecording => 'Hủy Ghi âm';

  @override
  String get pressAndHoldToSpeak => 'Nhấn và giữ để nói';

  @override
  String get releaseToCancel => 'Thả ra để hủy';

  @override
  String get swipeUpToCancel => '↑ Vuốt lên để hủy';

  @override
  String get copied => 'Đã sao chép!';

  @override
  String get translationFailed => 'Dịch không thành công.';

  @override
  String translatingTo(Object lang) {
    return 'Đang dịch sang $lang...';
  }

  @override
  String get messageDeleted => 'Đã xóa tin nhắn.';

  @override
  String error(Object error) {
    return 'Lỗi: $error';
  }

  @override
  String get playHaoVoice => 'Phát Giọng nói của Hao';

  @override
  String get pause => 'Tạm dừng';

  @override
  String get resume => 'Tiếp tục';

  @override
  String get stop => 'Dừng';

  @override
  String get startFreeTrial => 'Bắt đầu Dùng thử Miễn phí';

  @override
  String get subscriptionDetails => 'Chi tiết Đăng ký';

  @override
  String get firstMonthFree => '• Tháng đầu tiên miễn phí';

  @override
  String get cancelAnytime => '• Hủy bất cứ lúc nào';

  @override
  String get unlockBestAiChat => 'Mở khóa trải nghiệm trò chuyện AI tốt nhất!';

  @override
  String get allFeaturesAllPlatforms => 'Tất cả tính năng. Tất cả nền tảng. Hủy bất cứ lúc nào.';

  @override
  String get yourDataStays => 'Dữ liệu của bạn ở lại trên thiết bị. Không theo dõi. Không quảng cáo. Bạn luôn kiểm soát được.';

  @override
  String get viewFullGuide => 'Xem Hướng dẫn Đầy đủ';

  @override
  String get learnAboutFeatures => 'Tìm hiểu về tất cả tính năng và cách sử dụng chúng';

  @override
  String get aiInsights => 'Phân tích AI';

  @override
  String get privacyNote => 'Lưu ý về Quyền riêng tư';

  @override
  String get aiAnalyzes => 'AI phân tích các cuộc trò chuyện của bạn để cung cấp phản hồi tốt hơn, nhưng:';

  @override
  String get allDataStays => 'Tất cả dữ liệu chỉ lưu trên thiết bị của bạn';

  @override
  String get noConversationTracking => 'Không theo dõi hoặc giám sát cuộc trò chuyện';

  @override
  String get noDataSent => 'Không có dữ liệu nào được gửi đến máy chủ bên ngoài';

  @override
  String get clearDataAnytime => 'Bạn có thể xóa dữ liệu này bất cứ lúc nào';

  @override
  String get pleaseSelectProfile => 'Vui lòng chọn hồ sơ để xem đặc điểm';

  @override
  String get aiStillLearning => 'AI vẫn đang tìm hiểu về bạn. Tiếp tục trò chuyện để thấy đặc điểm của bạn ở đây!';

  @override
  String get communicationStyle => 'Phong cách Giao tiếp';

  @override
  String get topicsOfInterest => 'Chủ đề Quan tâm';

  @override
  String get personalityTraits => 'Đặc điểm Tính cách';

  @override
  String get expertiseAndInterests => 'Chuyên môn & Sở thích';

  @override
  String get conversationStyle => 'Phong cách Trò chuyện';

  @override
  String get enableVoiceResponses => 'Bật Phản hồi Giọng nói';

  @override
  String get voiceRepliesSpoken => 'Khi bật, tất cả phản hồi của HowAI sẽ được đọc to bằng giọng nói thật của Hao. Hãy thử xem—khá thú vị!';

  @override
  String get playVoiceRepliesSpeaker => 'Sử dụng Loa cho Tất cả Tính năng Giọng nói';

  @override
  String get enableToPlaySpeaker => 'Bật để phát tất cả âm thanh giọng nói (phản hồi và cuộc trò chuyện thời gian thực) qua loa thiết bị thay vì tai nghe.';

  @override
  String get manageSubscription => 'Quản lý Đăng ký';

  @override
  String get clear => 'Xóa';

  @override
  String get failedToClearChat => 'Không thể xóa lịch sử trò chuyện';

  @override
  String get chatHistoryCleared => 'Đã xóa lịch sử trò chuyện';

  @override
  String get failedToCleanCache => 'Không thể dọn dẹp tệp đã lưu.';

  @override
  String cleanedCachedFiles(Object count) {
    return 'Đã dọn dẹp $count tệp đã lưu.';
  }

  @override
  String get deleteProfile => 'Xóa Hồ sơ';

  @override
  String get updateProfileSuccess => 'Cập nhật hồ sơ thành công';

  @override
  String get updateProfileFailed => 'Cập nhật hồ sơ thất bại';

  @override
  String get tapAvatarToChange => 'Chạm vào ảnh đại diện để thay đổi';

  @override
  String get yourName => 'Tên của Bạn';

  @override
  String get saveChanges => 'Nhấn \"Cập nhật Hồ sơ\" bên dưới để lưu thay đổi';

  @override
  String get viewGuide => 'Xem Hướng dẫn Đầy đủ';

  @override
  String get learnFeatures => 'Tìm hiểu về tất cả tính năng và cách sử dụng chúng';

  @override
  String get convertToPdf => 'Chuyển đổi sang PDF';

  @override
  String get pdfCreated => 'Đã tạo PDF và liên kết trong trò chuyện!';

  @override
  String get generatingPdf => 'Đang tạo PDF...';

  @override
  String get messagePdfReady => '📄 PDF tin nhắn của bạn đã sẵn sàng! [Nhấn vào đây để mở]';

  @override
  String failedToGenerateMessagePdf(Object error) {
    return 'Không thể tạo PDF tin nhắn: $error';
  }

  @override
  String failedToCreatePdf(Object error) {
    return 'Không thể tạo PDF: $error';
  }

  @override
  String get imageSaved => 'Đã lưu ảnh vào Thư viện Ảnh!';

  @override
  String get failedToSaveImage => 'Không thể lưu ảnh.';

  @override
  String get failedToDownloadImage => 'Không thể tải xuống ảnh.';

  @override
  String get errorProcessingAudio => 'Lỗi xử lý âm thanh. Vui lòng thử lại.';

  @override
  String get recordingFailed => 'Ghi âm thất bại. Vui lòng thử lại.';

  @override
  String get errorProcessingVoice => 'Lỗi xử lý giọng nói của bạn. Vui lòng thử lại.';

  @override
  String get iCouldntHear => 'Tôi không thể nghe những gì bạn nói. Vui lòng thử lại.';

  @override
  String get selectMessages => 'Chọn Tin nhắn';

  @override
  String selected(Object count) {
    return 'Đã chọn $count';
  }

  @override
  String deleteMessages(Object count) {
    return 'Đã xóa $count tin nhắn.';
  }

  @override
  String get premiumTitle => 'HowAI Premium';

  @override
  String get imageGeneration => 'Tạo Hình ảnh';

  @override
  String get imageGenerationDesc => 'Tạo hình ảnh với DALL·E 3 và Vision AI.';

  @override
  String get multiImageAttachments => 'Đính kèm Nhiều Ảnh';

  @override
  String get multiImageAttachmentsDesc => 'Gửi, xem trước, và quản lý nhiều ảnh.';

  @override
  String get pdfTools => 'Công cụ PDF';

  @override
  String get pdfToolsDesc => 'Chuyển đổi ảnh sang PDF, lưu & chia sẻ.';

  @override
  String get continuousUpdates => 'Cập nhật Liên tục';

  @override
  String get continuousUpdatesDesc => 'Tính năng mới và cải tiến liên tục!';

  @override
  String get privacyBanner => 'Bạn luôn kiểm soát dữ liệu của mình. Yêu cầu AI và các tính năng đồng bộ được bật được xử lý an toàn qua dịch vụ HowAI. Không quảng cáo.';

  @override
  String get subscriptionDetailsTitle => 'Chi tiết Đăng ký';

  @override
  String get restorePurchases => 'Khôi phục Mua hàng';

  @override
  String loadingMonthAfterTrial(Object price) {
    return '$price/tháng sau dùng thử';
  }

  @override
  String get playHaosVoice => 'Phát Giọng nói của Hao';

  @override
  String get personalizeProfileDesc => 'Cá nhân hóa trò chuyện của bạn với biểu tượng riêng.';

  @override
  String get selectDeleteMessagesDesc => 'Chọn và xóa nhiều tin nhắn.';

  @override
  String get instructionsSection1Title => 'Trò chuyện & Giọng nói';

  @override
  String get instructionsSection1Line1 => '• Trò chuyện với HowAI bằng văn bản hoặc giọng nói để có trải nghiệm giao tiếp tự nhiên.';

  @override
  String get instructionsSection1Line2 => '• Nhấn biểu tượng micrô để chuyển sang chế độ giọng nói, sau đó giữ để ghi âm và gửi tin nhắn.';

  @override
  String get instructionsSection1Line3 => '• Khi sử dụng bàn phím: Enter gửi tin nhắn, Shift+Enter tạo dòng mới.';

  @override
  String get instructionsSection1Line4 => '• HowAI có thể trả lời bằng văn bản và (tùy chọn) giọng nói. Bật/tắt phản hồi giọng nói trong Cài đặt.';

  @override
  String get instructionsSection1Line5 => '• Nhấn tiêu đề thanh ứng dụng (\"HowAI\") để cuộn nhanh lên trên trong trò chuyện.';

  @override
  String get instructionsSection2Title => 'Đính kèm Hình ảnh';

  @override
  String get instructionsSection2Line1 => '• Nhấn biểu tượng kẹp giấy để đính kèm ảnh từ thư viện hoặc máy ảnh.';

  @override
  String get instructionsSection2Line2 => '• Thêm tin nhắn văn bản cùng với ảnh để giúp AI phân tích, hiểu, hoặc phản hồi về hình ảnh của bạn.';

  @override
  String get instructionsSection2Line3 => '• Xem trước, xóa, hoặc gửi nhiều ảnh cùng lúc trước khi gửi.';

  @override
  String get instructionsSection2Line4 => '• Hình ảnh được tự động nén để tải lên nhanh hơn và hiệu suất tốt hơn.';

  @override
  String get instructionsSection2Line5 => '• Nhấn vào ảnh trong trò chuyện để xem toàn màn hình, vuốt giữa các ảnh, hoặc lưu vào thiết bị.';

  @override
  String get instructionsSection3Title => 'Tạo Hình ảnh';

  @override
  String get instructionsSection3Line1 => '• Yêu cầu HowAI tạo hình ảnh bằng cách đề cập từ khóa như \"vẽ\", \"hình ảnh\", \"vẽ tranh\", \"phác thảo\", \"tạo\", \"nghệ thuật\", \"trực quan\", \"cho tôi xem\", \"tạo ra\" hoặc \"thiết kế\".';

  @override
  String get instructionsSection3Line2 => '• Ví dụ yêu cầu: \"Vẽ một con mèo trong bộ đồ phi hành gia\", \"Cho tôi xem hình ảnh thành phố tương lai\", \"Tạo hình ảnh góc đọc sách ấm cúng\".';

  @override
  String get instructionsSection3Line3 => '• HowAI sẽ tạo và hiển thị hình ảnh trực tiếp trong trò chuyện.';

  @override
  String get instructionsSection3Line4 => '• Tinh chỉnh hình ảnh với hướng dẫn tiếp theo, ví dụ, \"Làm nó thành đêm\", \"Thêm nhiều màu sắc\" hoặc \"Làm cho con mèo trông hạnh phúc hơn\".';

  @override
  String get instructionsSection3Line5 => '• Càng cung cấp nhiều chi tiết, kết quả càng tốt! Nhấn vào hình ảnh đã tạo để xem toàn màn hình.';

  @override
  String get instructionsSection4Title => 'Công cụ PDF';

  @override
  String get instructionsSection4Line1 => '• Sau khi đính kèm hình ảnh, nhấn \"Chuyển đổi sang PDF\" để kết hợp chúng thành một tệp PDF.';

  @override
  String get instructionsSection4Line2 => '• PDF được lưu vào thiết bị và một liên kết có thể nhấn xuất hiện trong trò chuyện.';

  @override
  String get instructionsSection4Line3 => '• Nhấn vào liên kết để mở PDF trong trình xem mặc định của bạn.';

  @override
  String get instructionsSection5Title => 'Thao tác Hàng loạt';

  @override
  String get instructionsSection5Line1 => '• Nhấn giữ bất kỳ tin nhắn nào và nhấn \"Chọn\" để vào chế độ chọn.';

  @override
  String get instructionsSection5Line2 => '• Chọn nhiều tin nhắn để xóa hàng loạt.';

  @override
  String get instructionsSection5Line3 => '• Sử dụng \"Chọn Tất cả\" hoặc \"Bỏ chọn Tất cả\" để chọn nhanh.';

  @override
  String get instructionsSection6Title => 'Dịch thuật';

  @override
  String get instructionsSection6Line1 => '• Nhấn giữ bất kỳ tin nhắn nào và nhấn \"Dịch\" để dịch ngay lập tức sang ngôn ngữ ưa thích.';

  @override
  String get instructionsSection6Line2 => '• Bản dịch xuất hiện bên dưới tin nhắn với tùy chọn ẩn.';

  @override
  String get instructionsSection6Line3 => '• Hoạt động với bất kỳ ngôn ngữ nào—HowAI tự động phát hiện và dịch giữa tiếng Anh, tiếng Trung, hoặc các ngôn ngữ khác khi cần.';

  @override
  String get instructionsSection7Title => 'Phân tích AI';

  @override
  String get instructionsSection7Line1 => '• HowAI phân tích phong cách giao tiếp, sở thích, và đặc điểm tính cách để cá nhân hóa trải nghiệm.';

  @override
  String get instructionsSection7Line2 => '• Càng trò chuyện với HowAI, nó càng hiểu bạn hơn và có thể giao tiếp và hỗ trợ bạn hiệu quả hơn.';

  @override
  String get instructionsSection7Line3 => '• Xem phân tích AI trong phần Cài đặt > Phân tích AI.';

  @override
  String get instructionsSection7Line4 => '• Các tính năng AI có thể xử lý nội dung an toàn qua dịch vụ Supabase và OpenAI của HowAI. Quản lý cá nhân hóa trong cài đặt Bộ nhớ.';

  @override
  String get instructionsSection7Line5 => '• Bạn có thể xóa dữ liệu này bất cứ lúc nào trong Cài đặt.';

  @override
  String get instructionsSection8Title => 'Quyền riêng tư & Dữ liệu';

  @override
  String get instructionsSection8Line1 => '• Tất cả dữ liệu của bạn chỉ ở trên thiết bị—không có gì được gửi đến máy chủ bên ngoài.';

  @override
  String get instructionsSection8Line2 => '• Không theo dõi hoặc giám sát cuộc trò chuyện.';

  @override
  String get instructionsSection8Line3 => '• Bạn có thể xóa lịch sử trò chuyện và phân tích AI bất cứ lúc nào trong Cài đặt.';

  @override
  String get instructionsSection8Line4 => '• Quyền riêng tư và bảo mật của bạn là ưu tiên hàng đầu.';

  @override
  String get instructionsSection9Title => 'Liên hệ & Cập nhật';

  @override
  String get instructionsSection9Line1 => 'Để được trợ giúp, phản hồi hoặc hỗ trợ, email:';

  @override
  String get instructionsSection9Line2 => 'support@haoyu.io';

  @override
  String get instructionsSection9Line3 => 'Chúng tôi liên tục cải thiện HowAI và thêm tính năng mới—hãy theo dõi các cập nhật!';

  @override
  String get aiAgentReady => 'Trợ lý AI thông minh của bạn - sẵn sàng hỗ trợ mọi nhiệm vụ';

  @override
  String get featureSmartChat => 'Trò chuyện Thông minh';

  @override
  String get featureSmartChatDesc => 'Cuộc hội thoại AI tự nhiên với hiểu biết ngữ cảnh';

  @override
  String get featureLocalDiscovery => 'Khám phá Địa phương';

  @override
  String get featureLocalDiscoveryDesc => 'Tìm nhà hàng, điểm tham quan & dịch vụ gần bạn với phân tích AI';

  @override
  String get featurePhotoAnalysis => 'Phân tích Ảnh';

  @override
  String get featurePhotoAnalysisDesc => 'Nhận dạng hình ảnh nâng cao và OCR';

  @override
  String get featureDocumentAnalysis => 'Phân tích Tài liệu';

  @override
  String get featureDocumentAnalysisDesc => 'Phân tích PDF, tài liệu Word và bảng tính';

  @override
  String get featureAiImageGeneration => 'Trình Tạo Hình ảnh';

  @override
  String get featureAiImageGenerationDesc => 'Tạo tác phẩm nghệ thuật tuyệt đẹp từ văn bản';

  @override
  String get featureProblemSolving => 'Giải quyết Vấn đề';

  @override
  String get featureProblemSolvingDesc => 'Giải pháp từng bước cho các vấn đề phức tạp';

  @override
  String get featurePdfCreation => 'Ảnh sang PDF';

  @override
  String get featurePdfCreationDesc => 'Chuyển đổi ảnh và hình ảnh thành tài liệu PDF có tổ chức ngay lập tức';

  @override
  String get featureProfessionalWriting => 'Viết Chuyên nghiệp';

  @override
  String get featureProfessionalWritingDesc => 'Nội dung kinh doanh, báo cáo, đề xuất & tài liệu chuyên nghiệp';

  @override
  String get featureIdeaGeneration => 'Tạo Ý tưởng';

  @override
  String get featureIdeaGenerationDesc => 'Động não sáng tạo và đổi mới';

  @override
  String get featureConceptExplanation => 'Giải thích Khái niệm';

  @override
  String get featureConceptExplanationDesc => 'Phân tích rõ ràng các chủ đề phức tạp';

  @override
  String get featureCreativeWriting => 'Viết Sáng tạo';

  @override
  String get featureCreativeWritingDesc => 'Truyện, thơ và nội dung sáng tạo';

  @override
  String get featureStepByStepGuides => 'Hướng dẫn Từng bước';

  @override
  String get featureStepByStepGuidesDesc => 'Hướng dẫn chi tiết và hướng dẫn cách làm';

  @override
  String get featureSmartPlanning => 'Lập kế hoạch Thông minh';

  @override
  String get featureSmartPlanningDesc => 'Hỗ trợ lập lịch và tổ chức thông minh';

  @override
  String get featureDailyProductivity => 'Năng suất Hàng ngày';

  @override
  String get featureDailyProductivityDesc => 'Lập kế hoạch ngày và ưu tiên được hỗ trợ bởi AI';

  @override
  String get featureMorningOptimization => 'Tối ưu hóa Buổi sáng';

  @override
  String get featureMorningOptimizationDesc => 'Thiết kế thói quen buổi sáng hiệu quả';

  @override
  String get featureProfessionalEmail => 'Email Chuyên nghiệp';

  @override
  String get featureProfessionalEmailDesc => 'Email kinh doanh được AI soạn thảo với giọng điệu và cấu trúc hoàn hảo';

  @override
  String get featureSmartSummarization => 'Tóm tắt Thông minh';

  @override
  String get featureSmartSummarizationDesc => 'Trích xuất thông tin quan trọng từ tài liệu và dữ liệu phức tạp';

  @override
  String get featureLeisurePlanning => 'Lập kế hoạch Giải trí';

  @override
  String get featureLeisurePlanningDesc => 'Khám phá hoạt động, sự kiện và trải nghiệm cho thời gian rảnh của bạn';

  @override
  String get featureEntertainmentGuide => 'Hướng dẫn Giải trí';

  @override
  String get featureEntertainmentGuideDesc => 'Gợi ý cá nhân hóa cho phim, sách, nhạc & nhiều hơn nữa';

  @override
  String get inputStartConversation => 'Xin chào! Tôi muốn có cuộc trò chuyện về ';

  @override
  String get inputFindPlaces => 'Tìm địa điểm tốt nhất gần tôi';

  @override
  String get inputAnalyzePhotos => 'Phân tích ảnh của tôi';

  @override
  String get inputAnalyzeDocuments => 'Phân tích tài liệu & tệp';

  @override
  String get inputGenerateImage => 'Tạo hình ảnh về ';

  @override
  String get inputSolveProblem => 'Giúp tôi giải quyết vấn đề này: ';

  @override
  String get inputConvertToPdf => 'Chuyển đổi ảnh sang PDF';

  @override
  String get inputProfessionalContent => 'Viết nội dung chuyên nghiệp về ';

  @override
  String get inputBrainstormIdeas => 'Giúp tôi động não ý tưởng cho ';

  @override
  String get inputExplainConcept => 'Giải thích khái niệm này ';

  @override
  String get inputCreativeStory => 'Viết một câu chuyện sáng tạo về ';

  @override
  String get inputShowHowTo => 'Hướng dẫn tôi cách ';

  @override
  String get inputHelpPlan => 'Giúp tôi lập kế hoạch ';

  @override
  String get inputPlanDay => 'Lập kế hoạch ngày hiệu quả ';

  @override
  String get inputMorningRoutine => 'Tạo thói quen buổi sáng cho ';

  @override
  String get inputDraftEmail => 'Soạn email về ';

  @override
  String get inputSummarizeInfo => 'Tóm tắt thông tin này: ';

  @override
  String get inputWeekendActivities => 'Lập kế hoạch hoạt động cuối tuần cho ';

  @override
  String get inputRecommendMovies => 'Gợi ý phim hoặc sách về ';

  @override
  String get premiumFeatureTitle => 'Tính năng Premium';

  @override
  String get premiumFeatureDesc => 'Tính năng này yêu cầu đăng ký premium. Nâng cấp để mở khóa các khả năng nâng cao và tính năng AI được cải thiện.';

  @override
  String get maybeLater => 'Để sau';

  @override
  String get upgradeNow => 'Nâng cấp Ngay';

  @override
  String get welcomeMessage => 'Xin chào! 👋 Tôi là Hao, trợ lý AI của bạn.\n\n- Hỏi tôi bất cứ điều gì, hoặc chỉ trò chuyện vui vẻ—tôi ở đây để giúp đỡ!\n- Nhấn vào tab **📖 Khám phá** bên dưới để khám phá tính năng, mẹo và nhiều hơn nữa.\n- Cá nhân hóa trải nghiệm của bạn trong **Cài đặt** (⚙️).\n- Hãy thử gửi tin nhắn thoại hoặc đính kèm ảnh để bắt đầu!\n\nHãy bắt đầu trò chuyện! 🚀\n';

  @override
  String get chooseFromGallery => 'Chọn từ Thư viện';

  @override
  String get takePhoto => 'Chụp Ảnh';

  @override
  String get profileUpdated => 'Cập nhật hồ sơ thành công';

  @override
  String get profileUpdateFailed => 'Cập nhật hồ sơ thất bại';

  @override
  String get clearChatHistoryTitle => 'Xóa Lịch sử Trò chuyện';

  @override
  String get clearChatHistoryWarning => 'Hành động này không thể hoàn tác.';

  @override
  String get deleteCachedFilesDesc => 'Xóa ảnh đã lưu và tệp PDF được tạo bởi HowAI.';

  @override
  String get appLanguage => 'Ngôn ngữ Ứng dụng';

  @override
  String get systemDefault => 'Mặc định Hệ thống';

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
  String get play => 'Phát';

  @override
  String get playing => 'Đang phát...';

  @override
  String get paused => 'Đã tạm dừng';

  @override
  String get voiceMessage => 'Tin nhắn Thoại';

  @override
  String get switchToKeyboard => 'Chuyển sang nhập bàn phím';

  @override
  String get switchToVoiceInput => 'Chuyển sang nhập giọng nói';

  @override
  String get couldNotPlayVoiceDemo => 'Không thể phát âm thanh demo.';

  @override
  String get saveToPhotos => 'Lưu vào Ảnh';

  @override
  String get voiceInputTipsTitle => 'Mẹo Nhập Giọng nói';

  @override
  String get voiceInputTipsPressHold => 'Nhấn và giữ';

  @override
  String get voiceInputTipsPressHoldDesc => 'Giữ nút để bắt đầu ghi âm';

  @override
  String get voiceInputTipsSpeakClearly => 'Nói rõ ràng';

  @override
  String get voiceInputTipsSpeakClearlyDesc => 'Thả ra khi bạn đã nói xong';

  @override
  String get voiceInputTipsSwipeUp => 'Vuốt lên để hủy';

  @override
  String get voiceInputTipsSwipeUpDesc => 'Nếu bạn muốn hủy ghi âm';

  @override
  String get voiceInputTipsSwitchInput => 'Chuyển đổi chế độ nhập';

  @override
  String get voiceInputTipsSwitchInputDesc => 'Nhấn biểu tượng bên trái để chuyển đổi giữa giọng nói và bàn phím';

  @override
  String get voiceInputTipsDontShowAgain => 'Không hiển thị lại';

  @override
  String get voiceInputTipsGotIt => 'Đã hiểu';

  @override
  String get chatInputHint => 'Hỏi HowAI';

  @override
  String get appBarTitleHao => 'HowAI';

  @override
  String get chatUnlimitedDesc => 'Trò chuyện không giới hạn với HowAI.';

  @override
  String get playTooltip => 'Phát Giọng nói của Hao';

  @override
  String get pauseTooltip => 'Tạm dừng';

  @override
  String get resumeTooltip => 'Tiếp tục';

  @override
  String get stopTooltip => 'Dừng';

  @override
  String get selectSectionTooltip => 'Chọn phần';

  @override
  String get voiceDemoHeader => 'Tôi đã để lại tin nhắn thoại cho bạn:';

  @override
  String get searchConversations => 'Tìm kiếm cuộc trò chuyện';

  @override
  String get newConversation => 'Cuộc Trò chuyện Mới';

  @override
  String get pinnedSection => 'Đã ghim';

  @override
  String get chatsSection => 'Trò chuyện';

  @override
  String get noConversationsYet => 'Chưa có cuộc trò chuyện nào. Bắt đầu bằng cách gửi tin nhắn.';

  @override
  String noConversationsMatching(Object query) {
    return 'Không có cuộc trò chuyện nào khớp với \"$query\"';
  }

  @override
  String conversationCreated(Object timeAgo) {
    return 'Đã tạo $timeAgo';
  }

  @override
  String yearAgo(Object count) {
    return '$count năm trước';
  }

  @override
  String monthAgo(Object count) {
    return '$count tháng trước';
  }

  @override
  String dayAgo(Object count) {
    return '$count ngày trước';
  }

  @override
  String hourAgo(Object count) {
    return '$count giờ trước';
  }

  @override
  String minuteAgo(Object count) {
    return '$count phút trước';
  }

  @override
  String get justNow => 'vừa xong';

  @override
  String get welcomeToHowAI => '👋 Hãy bắt đầu nào!';

  @override
  String get startNewConversationMessage => 'Gửi tin nhắn bên dưới để bắt đầu cuộc trò chuyện mới';

  @override
  String get haoIsThinking => 'AI đang suy nghĩ...';

  @override
  String get stillGeneratingImage => 'Vẫn đang làm việc, đang tạo hình ảnh của bạn...';

  @override
  String get imageTookTooLong => 'Xin lỗi, việc tạo hình ảnh mất quá nhiều thời gian. Vui lòng thử lại.';

  @override
  String get somethingWentWrong => 'Đã xảy ra lỗi. Vui lòng thử lại.';

  @override
  String get sorryCouldNotRespond => 'Xin lỗi, tôi không thể phản hồi ngay lúc này.';

  @override
  String get guestAiLimitReached => 'Bạn đã đạt giới hạn AI dành cho khách hôm nay. Hãy đăng nhập hoặc thử lại vào ngày mai.';

  @override
  String get aiUsageLimitReached => 'Bạn đã đạt giới hạn AI hiện tại. Vui lòng thử lại sau.';

  @override
  String errorWithMessage(Object error) {
    return 'Lỗi: $error';
  }

  @override
  String get processingImage => 'Đang xử lý ảnh...';

  @override
  String get whatYouCanDo => 'Những gì bạn có thể làm:';

  @override
  String get smartConversations => 'Trò chuyện Thông minh';

  @override
  String get smartConversationsDesc => 'Trò chuyện với AI bằng văn bản hoặc giọng nói cho cuộc hội thoại tự nhiên';

  @override
  String get photoAnalysis => 'Phân tích Ảnh';

  @override
  String get photoAnalysisDesc => 'Tải lên hình ảnh để AI phân tích, mô tả hoặc trả lời câu hỏi về chúng';

  @override
  String get pdfConversion => 'Chuyển đổi PDF';

  @override
  String get pdfConversionDesc => 'Chuyển đổi ảnh của bạn thành tài liệu PDF có tổ chức ngay lập tức';

  @override
  String get voiceInput => 'Nhập Giọng nói';

  @override
  String get voiceInputDesc => 'Nói tự nhiên - giọng nói của bạn sẽ được chuyển thành văn bản và hiểu';

  @override
  String get readyToGetStarted => 'Sẵn sàng bắt đầu?';

  @override
  String get readyToGetStartedDesc => 'Nhập tin nhắn bên dưới hoặc nhấn nút giọng nói để bắt đầu cuộc trò chuyện!';

  @override
  String get startRealtimeConversation => 'Bắt đầu Hội thoại Thời gian Thực';

  @override
  String get realtimeFeatureComingSoon => 'Tính năng hội thoại thời gian thực sắp ra mắt!';

  @override
  String get realtimeConversation => 'Hội thoại Thời gian Thực';

  @override
  String get realtimeConversationDesc => 'Có cuộc hội thoại bằng giọng nói tự nhiên với AI trong thời gian thực';

  @override
  String get couldNotPlayDemoAudio => 'Không thể phát âm thanh demo.';

  @override
  String get premiumFeatures => 'Tính năng Premium';

  @override
  String get freeUsersDeviceTts => 'Người dùng miễn phí có thể sử dụng chuyển văn bản thành giọng nói của thiết bị. Người dùng Premium được phản hồi giọng nói AI tự nhiên với chất lượng và ngữ điệu giống người thật.';

  @override
  String get aiImageGeneration => 'Tạo Hình ảnh AI';

  @override
  String get aiImageGenerationDesc => 'Tạo hình ảnh tuyệt đẹp, chất lượng cao từ mô tả văn bản sử dụng công nghệ AI tiên tiến.';

  @override
  String get unlimitedPhotoAnalysis => 'Phân tích Ảnh Không giới hạn';

  @override
  String get unlimitedPhotoAnalysisDesc => 'Tải lên và phân tích nhiều ảnh đồng thời với phân tích chi tiết được hỗ trợ bởi AI và mô tả.';

  @override
  String get realtimeInternetSearch => 'Tìm kiếm Internet Thời gian Thực';

  @override
  String get realtimeInternetSearchDesc => 'Nhận thông tin cập nhật từ web với tích hợp tìm kiếm trực tiếp cho sự kiện hiện tại và dữ liệu thực tế.';

  @override
  String get documentAnalysis => 'Phân tích Tài liệu';

  @override
  String get documentAnalysisDesc => 'Phân tích PDF, tài liệu Word, bảng tính & nhiều hơn nữa với AI tiên tiến';

  @override
  String get aiProfileInsights => 'Phân tích Hồ sơ AI';

  @override
  String get aiProfileInsightsDesc => 'Nhận phân tích được hỗ trợ bởi AI về các mẫu hội thoại của bạn và thông tin cá nhân hóa về phong cách giao tiếp và sở thích của bạn.';

  @override
  String get freeVsPremium => 'Miễn phí vs Premium';

  @override
  String get unlimitedChatMessages => 'Tin nhắn Trò chuyện Không giới hạn';

  @override
  String get translationFeatures => 'Tính năng Dịch thuật';

  @override
  String get basicVoiceDeviceTts => 'Giọng nói Cơ bản (TTS Thiết bị)';

  @override
  String get pdfCreationTools => 'Công cụ Tạo PDF';

  @override
  String get profileUpdates => 'Cập nhật Hồ sơ';

  @override
  String get shareMessageAsPdf => 'Chia sẻ Tin nhắn dưới dạng PDF';

  @override
  String get premiumAiVoice => 'Giọng nói AI Premium';

  @override
  String get fiveTotalLimit => '5 tổng cộng';

  @override
  String get tenTotalLimit => '10 tổng cộng';

  @override
  String get unlimited => 'Không giới hạn';

  @override
  String get freeTrialInformation => 'Thông tin Dùng thử Miễn phí';

  @override
  String startFreeTrialThenPrice(Object price) {
    return 'Bắt đầu Dùng thử Miễn phí, sau đó $price/tháng';
  }

  @override
  String get termsOfUse => 'Điều khoản Sử dụng';

  @override
  String get privacyPolicy => 'Chính sách Bảo mật';

  @override
  String get editProfileAndInsights => 'Chỉnh sửa hồ sơ & phân tích AI';

  @override
  String get quickActions => 'Thao tác Nhanh';

  @override
  String get quickActionTranslate => 'Dịch';

  @override
  String get quickActionAnalyze => 'Phân tích';

  @override
  String get quickActionDescribe => 'Mô tả';

  @override
  String get quickActionExtractText => 'Trích xuất Văn bản';

  @override
  String get quickActionExplain => 'Giải thích';

  @override
  String get quickActionIdentify => 'Nhận dạng';

  @override
  String get textSize => 'Kích thước Văn bản';

  @override
  String get preferences => 'Tùy chọn';

  @override
  String get speakerAudio => 'Âm thanh Loa';

  @override
  String get speakerAudioDesc => 'Sử dụng loa thiết bị cho âm thanh';

  @override
  String get advanced => 'Nâng cao';

  @override
  String get clearChatHistoryDesc => 'Xóa tất cả cuộc hội thoại và tin nhắn';

  @override
  String get clearCacheDesc => 'Giải phóng dung lượng lưu trữ';

  @override
  String get debugOptions => 'Tùy chọn Debug';

  @override
  String get subscriptionDebug => 'Debug Đăng ký';

  @override
  String get realStatus => 'Trạng thái Thực:';

  @override
  String get currentStatus => 'Trạng thái Hiện tại:';

  @override
  String get premium => 'Premium';

  @override
  String get free => 'Miễn phí';

  @override
  String get supportAndInfo => 'Hỗ trợ & Thông tin';

  @override
  String get colorScheme => 'Bảng màu';

  @override
  String get colorSchemeSystem => 'Hệ thống';

  @override
  String get colorSchemeLight => 'Sáng';

  @override
  String get colorSchemeDark => 'Tối';

  @override
  String get helpAndInstructions => 'Trợ giúp & Hướng dẫn';

  @override
  String get learnHowToUseHowAI => 'Tìm hiểu cách sử dụng HowAI hiệu quả';

  @override
  String get language => 'Ngôn ngữ';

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
  String get small => 'Nhỏ';

  @override
  String get smallPlus => 'Nhỏ+';

  @override
  String get defaultSize => 'Mặc định';

  @override
  String get large => 'Lớn';

  @override
  String get largePlus => 'Lớn+';

  @override
  String get extraLarge => 'Cực lớn';

  @override
  String get premiumFeaturesActive => 'Tính năng premium đang hoạt động';

  @override
  String get upgradeToUnlockFeatures => 'Nâng cấp để mở khóa tất cả tính năng';

  @override
  String get manualVoicePlayback => 'Phát giọng nói thủ công cho mỗi tin nhắn';

  @override
  String get mapViewComingSoon => 'Chế độ Xem Bản đồ Sắp ra mắt';

  @override
  String get mapViewComingSoonDesc => 'Chúng tôi đang chuẩn bị chế độ xem bản đồ.\nHiện tại, hãy sử dụng chế độ xem Địa điểm để khám phá.';

  @override
  String get viewPlaces => 'Xem Địa điểm';

  @override
  String foundPlaces(int count) {
    return 'Tìm thấy $count địa điểm';
  }

  @override
  String nearLocation(String location) {
    return 'Gần $location';
  }

  @override
  String get places => 'Địa điểm';

  @override
  String get map => 'Bản đồ';

  @override
  String get restaurants => 'Nhà hàng';

  @override
  String get hotels => 'Khách sạn';

  @override
  String get attractions => 'Điểm tham quan';

  @override
  String get shopping => 'Mua sắm';

  @override
  String get directions => 'Chỉ đường';

  @override
  String get details => 'Chi tiết';

  @override
  String get copyAddress => 'Sao chép Địa chỉ';

  @override
  String get getDirections => 'Xem Chỉ đường';

  @override
  String navigateTo(Object placeName) {
    return 'Điều hướng đến $placeName';
  }

  @override
  String get addressCopied => '📋 Đã sao chép địa chỉ vào bộ nhớ tạm!';

  @override
  String get noPlacesFound => 'Không tìm thấy địa điểm';

  @override
  String get trySearchingElse => 'Thử tìm kiếm thứ khác hoặc kiểm tra cài đặt vị trí của bạn.';

  @override
  String get tryAgain => 'Thử lại';

  @override
  String get restaurantDining => '🍽️ Nhà hàng & Ẩm thực';

  @override
  String get accommodationLodging => '🏨 Chỗ ở & Nhà nghỉ';

  @override
  String get touristAttractionCulture => '🎭 Điểm Du lịch & Văn hóa';

  @override
  String get shoppingRetail => '🛍️ Mua sắm & Bán lẻ';

  @override
  String get healthcareMedical => '🏥 Y tế & Chăm sóc Sức khỏe';

  @override
  String get automotiveServices => '⛽ Dịch vụ Ô tô';

  @override
  String get financialServices => '🏦 Dịch vụ Tài chính';

  @override
  String get healthFitness => '💪 Sức khỏe & Thể dục';

  @override
  String get educationLearning => '🎓 Giáo dục & Học tập';

  @override
  String get placesOfWorship => '⛪ Nơi Thờ cúng';

  @override
  String get parksRecreation => '🌳 Công viên & Giải trí';

  @override
  String get entertainmentNightlife => '🎬 Giải trí & Cuộc sống về Đêm';

  @override
  String get beautyPersonalCare => '💅 Làm đẹp & Chăm sóc Cá nhân';

  @override
  String get cafeBakery => '☕ Quán Cà phê & Bánh';

  @override
  String get localBusiness => '📍 Doanh nghiệp Địa phương';

  @override
  String get open => 'Mở';

  @override
  String get closed => 'Đã đóng';

  @override
  String get mapsNavigation => '🗺️ Bản đồ & Điều hướng';

  @override
  String get googleMaps => 'Google Maps';

  @override
  String get defaultNavigationTraffic => 'Điều hướng mặc định với giao thông';

  @override
  String get appleMaps => 'Apple Maps';

  @override
  String get nativeIosMapsApp => 'Ứng dụng bản đồ iOS gốc';

  @override
  String get addressActions => '📋 Thao tác Địa chỉ';

  @override
  String get copyAddressClipboard => 'Sao chép vào bộ nhớ tạm để chia sẻ dễ dàng';

  @override
  String get transportationOptions => '🚌 Tùy chọn Giao thông';

  @override
  String get publicTransit => 'Giao thông Công cộng';

  @override
  String get busTrainSubway => 'Tuyến xe buýt, tàu hỏa và tàu điện ngầm';

  @override
  String get walkingDirections => 'Chỉ đường Đi bộ';

  @override
  String get pedestrianRoute => 'Tuyến đường thân thiện với người đi bộ';

  @override
  String get cyclingDirections => 'Chỉ đường Đạp xe';

  @override
  String get bikeFriendlyRoute => 'Tuyến đường thân thiện với xe đạp';

  @override
  String get rideshareOptions => '🚕 Tùy chọn Đi chung Xe';

  @override
  String get uber => 'Uber';

  @override
  String get bookRideDestination => 'Đặt chuyến đi đến điểm đến';

  @override
  String get lyft => 'Lyft';

  @override
  String get alternativeRideshare => 'Lựa chọn đi chung xe thay thế';

  @override
  String get streetView => 'Street View';

  @override
  String get streetViewNotAvailable => 'Street View Không khả dụng';

  @override
  String get streetViewNoCoverage => 'Vị trí này có thể không có Street View.';

  @override
  String get openExternal => 'Mở Bên ngoài';

  @override
  String get loadingStreetView => 'Đang tải Street View...';

  @override
  String get apiKeyError => 'Lỗi Khóa API';

  @override
  String get retry => 'Thử lại';

  @override
  String get rating => 'Đánh giá';

  @override
  String get address => 'Địa chỉ';

  @override
  String get distance => 'Khoảng cách';

  @override
  String get priceLevel => 'Mức Giá';

  @override
  String get reviews => 'đánh giá';

  @override
  String get inexpensive => 'Rẻ';

  @override
  String get moderate => 'Trung bình';

  @override
  String get expensive => 'Đắt';

  @override
  String get veryExpensive => 'Rất Đắt';

  @override
  String get status => 'Trạng thái';

  @override
  String get unknownPriceLevel => 'Không rõ';

  @override
  String get tapMarkerForDirections => 'Nhấn vào bất kỳ điểm đánh dấu nào để xem chỉ đường & Street View';

  @override
  String get shareGetDirections => '🗺️ Xem Chỉ đường:';

  @override
  String get unlockBestAIExperience => 'Mở khóa trải nghiệm AI Agent tốt nhất!';

  @override
  String get advancedAIMultiplePlatforms => 'AI tiên tiến • Nhiều nền tảng • Khả năng không giới hạn';

  @override
  String get chooseYourPlan => 'Chọn Gói của Bạn';

  @override
  String get tapPlanToSubscribe => 'Nhấn vào gói để đăng ký';

  @override
  String get yearlyPlan => 'Gói Hàng năm';

  @override
  String get monthlyPlan => 'Gói Hàng tháng';

  @override
  String get perYear => 'mỗi năm';

  @override
  String get perMonth => 'mỗi tháng';

  @override
  String get saveThreeMonthsBestValue => 'Tiết kiệm 3 tháng - Giá trị Tốt nhất!';

  @override
  String get recommended => 'Được đề xuất';

  @override
  String get startFreeMonthToday => 'Bắt đầu tháng MIỄN PHÍ hôm nay • Hủy bất cứ lúc nào';

  @override
  String get moreAIFeaturesWeekly => 'Thêm tính năng AI Agent hàng tuần!';

  @override
  String get constantlyRollingOut => 'Chúng tôi liên tục ra mắt các tính năng và cải tiến mới. Có ý tưởng tính năng AI hay? Chúng tôi rất muốn nghe từ bạn!';

  @override
  String get premiumActive => 'Premium Đang hoạt động';

  @override
  String get fullAccessToFeatures => 'Bạn có quyền truy cập đầy đủ vào tất cả tính năng premium';

  @override
  String get planType => 'Loại Gói';

  @override
  String get active => 'Đang hoạt động';

  @override
  String get billing => 'Thanh toán';

  @override
  String get managedThroughAppStore => 'Quản lý qua App Store';

  @override
  String get features => 'Tính năng';

  @override
  String get unlimitedAccess => 'Truy cập Không giới hạn';

  @override
  String get imageGenerations => 'Số lần Tạo Hình ảnh';

  @override
  String get imageAnalysis => 'Phân tích Hình ảnh';

  @override
  String get pdfGenerations => 'Số lần Tạo PDF';

  @override
  String get voiceGenerations => 'Số lần Tạo Giọng nói';

  @override
  String get yourPremiumFeatures => 'Tính năng Premium của Bạn';

  @override
  String get unlimitedAiImageGeneration => 'Tạo Hình ảnh AI Không giới hạn';

  @override
  String get createStunningImages => 'Tạo hình ảnh tuyệt đẹp với AI tiên tiến';

  @override
  String get unlimitedImageAnalysis => 'Phân tích Hình ảnh Không giới hạn';

  @override
  String get analyzePhotosWithAi => 'Phân tích ảnh với AI tiên tiến';

  @override
  String get unlimitedPdfCreation => 'Tạo PDF Không giới hạn';

  @override
  String get convertImagesToPdf => 'Chuyển đổi hình ảnh sang PDF chuyên nghiệp';

  @override
  String get naturalVoiceResponses => 'Phản hồi giọng nói tự nhiên với AI tiên tiến';

  @override
  String get realtimeWebSearch => 'Tìm kiếm Web Thời gian Thực';

  @override
  String get getLatestInformation => 'Nhận thông tin mới nhất từ internet';

  @override
  String get findNearbyPlaces => 'Tìm địa điểm gần đây và nhận gợi ý';

  @override
  String get subscriptionManagedMessage => 'Đăng ký của bạn được quản lý qua App Store. Để sửa đổi hoặc hủy đăng ký, vui lòng sử dụng cài đặt App Store.';

  @override
  String get manageInAppStore => 'Quản lý trong App Store';

  @override
  String get debugPremiumFeaturesEnabled => '🔧 Debug: Đã bật tính năng Premium';

  @override
  String get debugUsingRealSubscriptionStatus => '🔧 Debug: Đang sử dụng trạng thái đăng ký thực';

  @override
  String get debugFreeModeEnabled => '🔧 Debug: Đã bật chế độ miễn phí để kiểm tra';

  @override
  String get resetUsageStatisticsTitle => 'Đặt lại Thống kê Sử dụng';

  @override
  String get resetUsageStatisticsDesc => 'Điều này sẽ đặt lại tất cả bộ đếm sử dụng cho mục đích kiểm tra. Hành động này chỉ khả dụng trong chế độ debug.';

  @override
  String get debugUsageStatisticsResetSuccess => '🔧 Debug: Đã đặt lại thống kê sử dụng thành công';

  @override
  String get debugUsageStatisticsResetFailed => 'Không thể đặt lại thống kê sử dụng';

  @override
  String get debugReviewThresholdTitle => 'Debug: Ngưỡng Đánh giá';

  @override
  String debugCurrentAiMessages(Object currentMessages) {
    return 'Tin nhắn AI hiện tại: $currentMessages';
  }

  @override
  String debugCurrentThreshold(Object currentThreshold) {
    return 'Ngưỡng hiện tại: $currentThreshold';
  }

  @override
  String get debugSetNewThreshold => 'Đặt ngưỡng mới (1-20):';

  @override
  String get debugThresholdResetDefault => '🔧 Debug: Đã đặt lại ngưỡng về mặc định (5)';

  @override
  String get reset => 'Đặt lại';

  @override
  String debugReviewThresholdSet(int count) {
    return '🔧 Debug: Đã đặt ngưỡng đánh giá thành $count tin nhắn';
  }

  @override
  String get debugEnterValidNumber => 'Vui lòng nhập số hợp lệ từ 1 đến 20';

  @override
  String get aboutHowAiTitle => 'Về HowAI';

  @override
  String get gotIt => 'Đã hiểu!';

  @override
  String get addressCopiedToClipboard => '📍 Đã sao chép địa chỉ vào bộ nhớ tạm';

  @override
  String get searchForBusinessHere => 'Tìm kiếm Doanh nghiệp Tại đây';

  @override
  String get findRestaurantsShopsAndServicesAtThisLocation => 'Tìm nhà hàng, cửa hàng và dịch vụ tại địa điểm này';

  @override
  String get openInGoogleMaps => 'Mở trong Google Maps';

  @override
  String get viewInNativeGoogleMaps => 'Xem vị trí này trong ứng dụng Google Maps gốc';

  @override
  String get getDirectionsTitle => 'Xem Chỉ đường';

  @override
  String get navigateToThisLocation => 'Điều hướng đến vị trí này';

  @override
  String get couldNotOpenGoogleMaps => 'Không thể mở Google Maps';

  @override
  String get couldNotOpenDirections => 'Không thể mở chỉ đường';

  @override
  String mapTypeChanged(Object label) {
    return '🗺️ Đã đổi loại bản đồ thành $label';
  }

  @override
  String get whatWouldYouLikeToDo => 'Bạn muốn làm gì?';

  @override
  String get photos => 'Ảnh';

  @override
  String get walk => 'Đi bộ';

  @override
  String get transit => 'Phương tiện Công cộng';

  @override
  String get drive => 'Lái xe';

  @override
  String get go => 'Đi';

  @override
  String get info => 'Thông tin';

  @override
  String get street => 'Đường';

  @override
  String get noPhotosAvailable => 'Không có ảnh';

  @override
  String get mapsAndNavigation => 'Bản đồ & Điều hướng';

  @override
  String get waze => 'Waze';

  @override
  String get walking => 'Đi bộ';

  @override
  String get cycling => 'Đạp xe';

  @override
  String get rideshare => 'Đi chung Xe';

  @override
  String get locationAndContact => 'Vị trí & Liên hệ';

  @override
  String get hoursAndAvailability => 'Giờ hoạt động & Tình trạng';

  @override
  String get servicesAndAmenities => 'Dịch vụ & Tiện nghi';

  @override
  String get openingHours => 'Giờ Mở cửa';

  @override
  String get aiSummary => 'Tóm tắt AI';

  @override
  String get currentlyOpen => 'Hiện tại Đang mở';

  @override
  String get currentlyClosed => 'Hiện tại Đã đóng';

  @override
  String get tapToViewOpeningHours => 'Nhấn để xem giờ mở cửa';

  @override
  String get facilityInformationNotAvailable => 'Không có thông tin cơ sở vật chất';

  @override
  String get reservable => 'Có thể Đặt chỗ';

  @override
  String get bookAhead => 'Đặt trước';

  @override
  String get aiGeneratedInsights => 'Phân tích do AI Tạo ra';

  @override
  String get reviewAnalysis => 'Phân tích Đánh giá';

  @override
  String get phone => 'Điện thoại';

  @override
  String get website => 'Trang web';

  @override
  String get services => 'Dịch vụ';

  @override
  String get amenities => 'Tiện nghi';

  @override
  String get serviceInformationNotAvailable => 'Không có thông tin dịch vụ';

  @override
  String get unableToLoadPhoto => 'Không thể tải ảnh';

  @override
  String get loadingPhotos => 'Đang tải ảnh...';

  @override
  String get loadingPhoto => 'Đang tải ảnh...';

  @override
  String get aboutHowdyAgent => 'Xin chào, tôi là HowAI Agent';

  @override
  String get aboutPocketCompanion => 'Người bạn đồng hành AI bỏ túi của bạn';

  @override
  String get aboutBio => 'Phát sóng từ Houston, Texas - Tôi là một người đam mê công nghệ suốt đời với niềm đam mê AI gần như không lành mạnh.\n\nSau quá nhiều đêm thức khuya chìm đắm trong code, tôi bắt đầu tự hỏi mình có thể để lại gì... thứ gì đó chứng minh tôi đã tồn tại. Câu trả lời? Nhân bản giọng nói và tính cách của mình, và lưu trữ một bản sao kỹ thuật số của chính tôi trong một ứng dụng có thể tồn tại mãi mãi trên internet.\n\nKể từ đó, HowAI đã lên kế hoạch các chuyến đi đường, dẫn bạn bè đến những quán cà phê ẩn giấu, và thậm chí dịch thực đơn nhà hàng ngay lập tức trong các chuyến phiêu lưu ở nước ngoài.';

  @override
  String get aboutIdeasInvite => 'Tôi có rất nhiều ý tưởng và sẽ tiếp tục cải thiện nó. Nếu bạn thích ứng dụng, gặp vấn đề, hoặc có ý tưởng tuyệt vời, hãy liên hệ với tôi tại ';

  @override
  String get aboutLetsMakeBetter => 'đây';

  @override
  String get aboutBotsEnjoyRide => ' — hãy cùng nhau làm cho bản sao kỹ thuật số của tôi tốt hơn!\n\nCác bot có thể sẽ thống trị thế giới một ngày nào đó, nhưng cho đến lúc đó, hãy tận hưởng chuyến đi. 🚀';

  @override
  String get aboutFriendlyDev => '— Nhà phát triển thân thiện của bạn';

  @override
  String get aboutBuiltWith => 'Được xây dựng với Flutter + cà phê + sự tò mò về AI';

  @override
  String get viewThisLocationInTheNativeGoogleMapsApp => 'Xem vị trí này trong ứng dụng Google Maps gốc';

  @override
  String get featureSmartChatTitle => 'Trò chuyện Thông minh';

  @override
  String get featureSmartChatText => 'Bắt đầu trò chuyện';

  @override
  String get featureSmartChatInput => 'Xin chào! Tôi muốn trò chuyện về ';

  @override
  String get featurePlacesExplorerTitle => 'Khám phá Địa điểm';

  @override
  String get featurePlacesExplorerDesc => 'Tìm nhà hàng, điểm tham quan & dịch vụ gần đây';

  @override
  String get quickActionAskFromPhoto => 'Ask from photo';

  @override
  String get quickActionAskFromFile => 'Ask from file';

  @override
  String get quickActionScanToPdf => 'Scan to PDF';

  @override
  String get quickActionGenerateImage => 'Generate image';

  @override
  String get quickActionTranslateSubtitle => 'Text, photo, or file';

  @override
  String get quickActionFindPlaces => 'Find places';

  @override
  String get featurePhotoToPdfTitle => 'Ảnh sang PDF';

  @override
  String get featurePhotoToPdfDesc => 'Chuyển đổi ảnh thành tài liệu PDF có tổ chức';

  @override
  String get featurePhotoToPdfText => 'Chuyển đổi ảnh sang PDF';

  @override
  String get featurePhotoToPdfInput => 'Chuyển đổi ảnh sang PDF';

  @override
  String get featurePresentationMakerTitle => 'Trình Tạo Bài thuyết trình';

  @override
  String get featurePresentationMakerDesc => 'Tạo bài thuyết trình PowerPoint chuyên nghiệp';

  @override
  String get featurePresentationMakerText => 'Tạo bài thuyết trình';

  @override
  String get featurePresentationMakerInput => 'Vui lòng tạo bài thuyết trình PowerPoint về ';

  @override
  String get featureAiTranslationTitle => 'Dịch thuật';

  @override
  String get featureAiTranslationDesc => 'Dịch văn bản và hình ảnh ngay lập tức';

  @override
  String get featureAiTranslationText => 'Dịch văn bản & ảnh';

  @override
  String get featureAiTranslationInput => 'Dịch văn bản này sang tiếng Anh: ';

  @override
  String get featureMessageFineTuningTitle => 'Tinh chỉnh Tin nhắn';

  @override
  String get featureMessageFineTuningDesc => 'Cải thiện ngữ pháp, giọng điệu và độ rõ ràng';

  @override
  String get featureMessageFineTuningText => 'Cải thiện tin nhắn của tôi';

  @override
  String get featureMessageFineTuningInput => 'Vui lòng cải thiện tin nhắn này để rõ ràng và đúng ngữ pháp hơn: ';

  @override
  String get featureProfessionalWritingTitle => 'Viết Chuyên nghiệp';

  @override
  String get featureProfessionalWritingText => 'Viết nội dung chuyên nghiệp';

  @override
  String get featureProfessionalWritingInput => 'Viết email/báo cáo/đề xuất chuyên nghiệp về ';

  @override
  String get featureSmartSummarizationTitle => 'Tóm tắt Thông minh';

  @override
  String get featureSmartSummarizationText => 'Tóm tắt thông tin';

  @override
  String get featureSmartSummarizationInput => 'Tóm tắt thông tin này: ';

  @override
  String get featureSmartPlanningTitle => 'Lập kế hoạch Thông minh';

  @override
  String get featureSmartPlanningText => 'Giúp lập kế hoạch';

  @override
  String get featureSmartPlanningInput => 'Giúp tôi lập kế hoạch ';

  @override
  String get featureEntertainmentGuideTitle => 'Hướng dẫn Giải trí';

  @override
  String get featureEntertainmentGuideText => 'Nhận gợi ý';

  @override
  String get featureEntertainmentGuideInput => 'Gợi ý phim/sách/nhạc về ';

  @override
  String get proBadge => 'PRO';

  @override
  String get localRecommendationDetected => 'Tôi phát hiện bạn đang tìm kiếm gợi ý địa phương!';

  @override
  String get premiumFeaturesInclude => '✨ Tính năng premium bao gồm:';

  @override
  String get premiumLocationFeaturesList => '• Phát hiện truy vấn vị trí thông minh\n• Kết quả tìm kiếm địa phương thời gian thực\n• Tích hợp bản đồ với chỉ đường\n• Ảnh, đánh giá và nhận xét\n• Giờ mở cửa và thông tin liên hệ';

  @override
  String pdfLimitReached(Object limit) {
    return 'Bạn đã sử dụng hết $limit lượt tạo PDF trọn đời.';
  }

  @override
  String get upgradeToPremiumFor => '✨ Nâng cấp lên Premium để:';

  @override
  String get pdfPremiumFeaturesList => '• Tạo PDF không giới hạn\n• Tài liệu chất lượng chuyên nghiệp\n• Không có thời gian chờ\n• Tất cả tính năng premium';

  @override
  String docAnalysisLimitReached(Object limit) {
    return 'Bạn đã sử dụng hết $limit lượt phân tích tài liệu trọn đời.';
  }

  @override
  String get docAnalysisPremiumFeaturesList => '• Phân tích tài liệu không giới hạn\n• Xử lý tệp nâng cao\n• Hỗ trợ PDF, Word, Excel\n• Tất cả tính năng premium';

  @override
  String placesLimitReached(Object limit) {
    return 'Bạn đã sử dụng hết $limit lượt tìm kiếm địa điểm trọn đời.';
  }

  @override
  String get placesPremiumFeaturesList => '• Khám phá địa điểm không giới hạn\n• Tìm kiếm vị trí nâng cao\n• Thông tin doanh nghiệp thời gian thực\n• Tất cả tính năng premium';

  @override
  String get pptxPremiumDesc => 'Tạo bài thuyết trình PowerPoint chuyên nghiệp với sự hỗ trợ của AI. Tính năng này chỉ dành cho người đăng ký Premium.';

  @override
  String get premiumBenefits => '✨ Quyền lợi Premium:';

  @override
  String get pptxPremiumBenefitsList => '• Tạo bài thuyết trình PPTX chuyên nghiệp\n• Tạo bài thuyết trình không giới hạn\n• Chủ đề và bố cục tùy chỉnh\n• Mở khóa tất cả tính năng AI premium';

  @override
  String get aiImageGenerationTitle => 'Tạo Hình ảnh AI';

  @override
  String get aiImageGenerationSubtitle => 'Mô tả những gì bạn muốn tạo';

  @override
  String get tipsTitle => '💡 Mẹo:';

  @override
  String get aiImageTips => '• Phong cách: thực tế, hoạt hình, nghệ thuật số\n• Chi tiết ánh sáng & tâm trạng\n• Màu sắc & bố cục';

  @override
  String get aiImagePremiumTitle => 'Tạo Hình ảnh AI - Tính năng Premium';

  @override
  String get aiImagePremiumDesc => 'Tạo tác phẩm nghệ thuật và hình ảnh tuyệt đẹp từ trí tưởng tượng của bạn. Tính năng này dành cho người đăng ký Premium.';

  @override
  String get aiPersonality => 'Tính cách AI';

  @override
  String get resetToDefault => 'Đặt lại về Mặc định';

  @override
  String get resetToDefaultConfirm => 'Bạn có chắc muốn đặt lại về cài đặt tính cách AI mặc định? Điều này sẽ ghi đè tất cả cài đặt tùy chỉnh.';

  @override
  String get aiPersonalitySettingsSaved => 'Đã lưu cài đặt tính cách AI';

  @override
  String get saveFailedTryAgain => 'Lưu thất bại, vui lòng thử lại';

  @override
  String errorSaving(String error) {
    return 'Lỗi khi lưu: $error';
  }

  @override
  String get resetToDefaultSettings => 'Đặt lại về cài đặt mặc định';

  @override
  String resetFailed(String error) {
    return 'Đặt lại thất bại: $error';
  }

  @override
  String get aiAvatarUpdatedSaved => 'Đã cập nhật và lưu ảnh đại diện AI!';

  @override
  String get failedUpdateAiAvatar => 'Không thể cập nhật ảnh đại diện AI. Vui lòng thử lại.';

  @override
  String get friendly => 'Thân thiện';

  @override
  String get professional => 'Chuyên nghiệp';

  @override
  String get witty => 'Dí dỏm';

  @override
  String get caring => 'Chu đáo';

  @override
  String get energetic => 'Năng động';

  @override
  String get serious => 'Nghiêm túc';

  @override
  String get light => 'Nhẹ';

  @override
  String get dry => 'Khô';

  @override
  String get heavy => 'Nặng';

  @override
  String get casual => 'Thân mật';

  @override
  String get formal => 'Trang trọng';

  @override
  String get techSavvy => 'Am hiểu Công nghệ';

  @override
  String get supportive => 'Hỗ trợ';

  @override
  String get concise => 'Ngắn gọn';

  @override
  String get detailed => 'Chi tiết';

  @override
  String get generalKnowledge => 'Kiến thức Chung';

  @override
  String get technology => 'Công nghệ';

  @override
  String get business => 'Doanh nghiệp';

  @override
  String get creative => 'Sáng tạo';

  @override
  String get academic => 'Học thuật';

  @override
  String get done => 'Xong';

  @override
  String get previewTextSize => 'Xem trước kích thước văn bản';

  @override
  String get adjustSliderTextSize => 'Điều chỉnh thanh trượt bên dưới để thay đổi kích thước văn bản';

  @override
  String get textSizeChangeNote => 'Dùng thanh trượt để xem trước văn bản trong HowAI.';

  @override
  String get resetToDefaultButton => 'Đặt lại về Mặc định';

  @override
  String get defaultFontSize => 'Mặc định';

  @override
  String get editProfile => 'Chỉnh sửa Hồ sơ';

  @override
  String get save => 'Lưu';

  @override
  String get tapToChangePhoto => 'Nhấn để đổi ảnh';

  @override
  String get displayName => 'Tên Hiển thị';

  @override
  String get enterYourName => 'Nhập tên của bạn';

  @override
  String get avatarUpdatedSaved => 'Đã cập nhật và lưu ảnh đại diện!';

  @override
  String get failedUpdateAvatar => 'Không thể cập nhật ảnh đại diện. Vui lòng thử lại.';

  @override
  String get premiumBadge => 'PREMIUM';

  @override
  String get howAiUnderstandsYou => 'Cách AI hiểu bạn';

  @override
  String get unlockPersonalizedAiAnalysis => 'Mở khóa phân tích AI cá nhân hóa';

  @override
  String get chatMoreToHelpAi => 'Trò chuyện thêm để AI hiểu sở thích của bạn';

  @override
  String get friendlyDirectAnalytical => 'Thân thiện, thẳng thắn, phân tích...';

  @override
  String get interests => 'Sở thích';

  @override
  String get technologyProductivityAi => 'Công nghệ, năng suất, AI...';

  @override
  String get personality => 'Tính cách';

  @override
  String get curiousDetailOriented => 'Tò mò, chú trọng chi tiết...';

  @override
  String get expertise => 'Chuyên môn';

  @override
  String get intermediateToAdvanced => 'Trung cấp đến nâng cao...';

  @override
  String get unlockAiInsights => 'Mở khóa Phân tích AI';

  @override
  String get upgradeToPremium => 'Nâng cấp lên Premium';

  @override
  String get profileAndAbout => 'Hồ sơ & Giới thiệu';

  @override
  String get about => 'Giới thiệu';

  @override
  String get aboutHowAi => 'Về HowAI';

  @override
  String get learnStoryBehindApp => 'Tìm hiểu câu chuyện đằng sau ứng dụng';

  @override
  String get user => 'Người dùng';

  @override
  String get howAiAgent => 'HowAI Agent';

  @override
  String get resetUsageStatistics => 'Đặt lại Thống kê Sử dụng';

  @override
  String get failedResetUsageStatistics => 'Không thể đặt lại thống kê sử dụng';

  @override
  String get debugReviewThreshold => 'Debug: Ngưỡng Đánh giá';

  @override
  String currentAiMessages(int count) {
    return 'Tin nhắn AI hiện tại: $count';
  }

  @override
  String currentThreshold(int count) {
    return 'Ngưỡng hiện tại: $count';
  }

  @override
  String get setNewThreshold => 'Đặt ngưỡng mới (1-20):';

  @override
  String get enterThreshold => 'Nhập ngưỡng (1-20)';

  @override
  String get enterValidNumber => 'Vui lòng nhập số hợp lệ từ 1 đến 20';

  @override
  String get set => 'Đặt';

  @override
  String get streetViewUrlCopied => 'Đã sao chép URL Street View!';

  @override
  String get couldNotOpenStreetView => 'Không thể mở Street View';

  @override
  String get premiumAccount => 'Tài khoản Premium';

  @override
  String get freeAccount => 'Tài khoản Miễn phí';

  @override
  String get unlimitedAccessAllFeatures => 'Truy cập không giới hạn tất cả tính năng';

  @override
  String get weeklyUsageLimitsApply => 'Áp dụng giới hạn sử dụng hàng tuần';

  @override
  String get featureAccess => 'Quyền truy cập Tính năng';

  @override
  String get weeklyUsage => 'Sử dụng Hàng tuần';

  @override
  String get pdfGeneration => 'Tạo PDF';

  @override
  String get placesExplorer => 'Khám phá Địa điểm';

  @override
  String get presentationMaker => 'Trình Tạo Bài thuyết trình';

  @override
  String get sharesDocumentAnalysisQuota => 'Dùng chung hạn mức Phân tích Tài liệu';

  @override
  String get usageReset => 'Đặt lại Sử dụng';

  @override
  String get weeklyResetSchedule => 'Lịch Đặt lại Hàng tuần';

  @override
  String get usageWillResetSoon => 'Sử dụng sẽ được đặt lại sớm';

  @override
  String get resetsTomorrow => 'Đặt lại vào ngày mai';

  @override
  String get voiceResponse => 'Phản hồi Giọng nói';

  @override
  String get automaticallyPlayAiResponses => 'Tự động phát phản hồi AI bằng giọng nói';

  @override
  String get systemVoice => 'Giọng nói Hệ thống';

  @override
  String get selectedVoice => 'Giọng nói Đã chọn';

  @override
  String get unknownVoice => 'Không rõ';

  @override
  String get voiceSpeed => 'Tốc độ Giọng nói';

  @override
  String get elevenLabsAiVoices => 'Giọng nói AI ElevenLabs';

  @override
  String get premiumRequired => 'Yêu cầu Premium';

  @override
  String get upgrade => 'Nâng cấp';

  @override
  String get premiumFeature => 'Tính năng Premium';

  @override
  String get upgradeToPremiumVoice => 'Nâng cấp lên Premium';

  @override
  String get enterCityOrAddress => 'Nhập thành phố hoặc địa chỉ';

  @override
  String get tokyoParisExample => 'ví dụ: \"Tokyo\", \"Paris\", \"123 Đường Chính\"';

  @override
  String get optionalBestPizza => 'Tùy chọn: ví dụ, \"pizza ngon nhất\", \"khách sạn sang trọng\"';

  @override
  String get futuristicCityExample => 'ví dụ: Thành phố tương lai lúc hoàng hôn với xe bay';

  @override
  String searchFailed(String error) {
    return 'Tìm kiếm thất bại: $error';
  }

  @override
  String get aiAvatarNameHint => 'ví dụ: Alex, Agent, Helper, v.v.';

  @override
  String errorSavingAi(Object error) {
    return 'Lỗi khi lưu: $error';
  }

  @override
  String resetFailedAi(Object error) {
    return 'Đặt lại thất bại: $error';
  }

  @override
  String get aiAvatarUpdated => 'Đã cập nhật và lưu ảnh đại diện AI!';

  @override
  String get failedUpdateAiAvatarMsg => 'Không thể cập nhật ảnh đại diện AI. Vui lòng thử lại.';

  @override
  String get saveButton => 'Lưu';

  @override
  String get resetToDefaultTooltip => 'Đặt lại về Mặc định';

  @override
  String get featureShowcaseToolsModeTitle => '🔧 Chế độ Công cụ';

  @override
  String get featureShowcaseToolsModeDesc => 'Chuyển đổi giữa chế độ Trò chuyện cho cuộc hội thoại và chế độ Công cụ cho các thao tác nhanh như tạo hình ảnh, tạo PDF, và nhiều hơn nữa!';

  @override
  String get featureShowcaseQuickActionsTitle => '⚡ Thao tác Nhanh';

  @override
  String get featureShowcaseQuickActionsDesc => 'Nhấn vào đây để truy cập các công cụ nhanh như tạo hình ảnh, tạo PDF, dịch thuật, thuyết trình, và khám phá địa điểm.';

  @override
  String get featureShowcaseWebSearchTitle => '🌐 Tìm kiếm Web Thời gian Thực';

  @override
  String get featureShowcaseWebSearchDesc => 'Nhận thông tin cập nhật từ internet! Hoàn hảo cho sự kiện hiện tại, giá cổ phiếu, và dữ liệu trực tiếp.';

  @override
  String get featureShowcaseDeepResearchTitle => '🧠 Chế độ Nghiên cứu Chuyên sâu';

  @override
  String get featureShowcaseDeepResearchDesc => 'Truy cập mô hình suy luận tiên tiến nhất của chúng tôi cho phân tích phức tạp và giải quyết vấn đề kỹ lưỡng.';

  @override
  String get featureShowcaseDrawerButtonTitle => '📋 Cuộc trò chuyện & Cài đặt';

  @override
  String get featureShowcaseDrawerButtonDesc => 'Nhấn vào đây để mở bảng điều khiển bên, nơi bạn có thể xem tất cả cuộc trò chuyện, tìm kiếm trong đó, và truy cập cài đặt.';

  @override
  String get placesExplorerTitle => 'Khám phá Địa điểm';

  @override
  String get placesExplorerDesc => 'Tìm nhà hàng, điểm tham quan & dịch vụ ở bất cứ đâu với phân tích AI';

  @override
  String get documentAnalysisTitle => 'Phân tích Tài liệu';

  @override
  String get webSearchUpgradeTitle => 'Nâng cấp Tìm kiếm Web';

  @override
  String get webSearchUpgradeDesc => 'Tính năng này yêu cầu đăng ký premium. Vui lòng nâng cấp để sử dụng tính năng này.';

  @override
  String get deepResearchUpgradeTitle => 'Chế độ Nghiên cứu Chuyên sâu';

  @override
  String get deepResearchUpgradeDesc => 'Chế độ Nghiên cứu Chuyên sâu sử dụng gpt-5.2 với nỗ lực suy luận cao để phân tích và hiểu biết kỹ lưỡng hơn. Tính năng premium này cung cấp giải thích toàn diện, nhiều góc nhìn, và suy luận logic sâu hơn.\n\nNâng cấp để truy cập khả năng AI nâng cao!';

  @override
  String get hideKeyboard => 'Ẩn bàn phím';

  @override
  String get knowledgeHubTitle => 'Trung tâm kiến ​​thức';

  @override
  String get knowledgeHubPremiumDialogTitle => 'Trung tâm kiến ​​thức (Cao cấp)';

  @override
  String get knowledgeHubPremiumDialogMessage => 'Trung tâm Kiến thức giúp HowAI ghi nhớ các sở thích, sự kiện và mục tiêu cá nhân của bạn trong các cuộc trò chuyện.\n\nNâng cấp lên Premium để sử dụng tính năng này.';

  @override
  String get knowledgeHubReturn => 'Trở lại';

  @override
  String get knowledgeHubGoToSubscription => 'Đi tới Đăng ký';

  @override
  String get knowledgeHubNewMemoryTitle => 'Bộ nhớ mới';

  @override
  String get knowledgeHubEditMemoryTitle => 'Chỉnh sửa bộ nhớ';

  @override
  String get knowledgeHubDeleteDialogTitle => 'Xóa bộ nhớ';

  @override
  String get knowledgeHubDeleteDialogMessage => 'Xóa mục kỷ niệm này? Điều này không thể hoàn tác được.';

  @override
  String get knowledgeHubUseRecentChatMessage => 'Sử dụng tin nhắn trò chuyện gần đây';

  @override
  String get knowledgeHubAttachDocument => 'Đính kèm tài liệu';

  @override
  String get knowledgeHubAttachingDocument => 'Đang đính kèm tài liệu...';

  @override
  String get knowledgeHubAttachedSources => 'Nguồn đính kèm';

  @override
  String get knowledgeHubFieldTitle => 'Tiêu đề';

  @override
  String get knowledgeHubFieldShortTitleHint => 'Tiêu đề bộ nhớ ngắn';

  @override
  String get knowledgeHubFieldContent => 'Nội dung';

  @override
  String get knowledgeHubFieldRememberContentHint => 'HowAI nên nhớ những gì?';

  @override
  String get knowledgeHubDocumentTextHidden => 'Văn bản tài liệu vẫn bị ẩn ở đây. HowAI sẽ sử dụng nội dung tài liệu được trích xuất trong ngữ cảnh bộ nhớ.';

  @override
  String get knowledgeHubFieldType => 'Kiểu';

  @override
  String get knowledgeHubFieldTags => 'Thẻ';

  @override
  String get knowledgeHubFieldTagsOptional => 'Thẻ (tùy chọn)';

  @override
  String get knowledgeHubFieldTagsHint => 'dấu phẩy, phân tách, thẻ';

  @override
  String get knowledgeHubPinned => 'Đã ghim';

  @override
  String get knowledgeHubPinnedOnly => 'Chỉ được ghim';

  @override
  String get knowledgeHubUseInContext => 'Sử dụng trong bối cảnh AI';

  @override
  String get knowledgeHubAllTypes => 'Tất cả các loại';

  @override
  String get knowledgeHubApply => 'Áp dụng';

  @override
  String get knowledgeHubEdit => 'Biên tập';

  @override
  String get knowledgeHubPin => 'Ghim';

  @override
  String get knowledgeHubUnpin => 'Bỏ ghim';

  @override
  String get knowledgeHubDisableInContext => 'Vô hiệu hóa trong ngữ cảnh';

  @override
  String get knowledgeHubEnableInContext => 'Kích hoạt trong ngữ cảnh';

  @override
  String get knowledgeHubFiltersTitle => 'Bộ lọc';

  @override
  String get knowledgeHubFiltersTooltip => 'Bộ lọc';

  @override
  String get knowledgeHubSearchHint => 'Tìm kiếm bộ nhớ';

  @override
  String get knowledgeHubNoMatches => 'Không có mục bộ nhớ nào phù hợp với bộ lọc của bạn.';

  @override
  String get knowledgeHubModeFromChat => 'Từ Trò chuyện';

  @override
  String get knowledgeHubModeFromChatDesc => 'Lưu tin nhắn gần đây làm bộ nhớ';

  @override
  String get knowledgeHubModeTypeManually => 'Nhập thủ công';

  @override
  String get knowledgeHubModeTypeManuallyDesc => 'Viết một mục bộ nhớ tùy chỉnh';

  @override
  String get knowledgeHubModeFromDocument => 'Từ tài liệu';

  @override
  String get knowledgeHubModeFromDocumentDesc => 'Đính kèm file và lưu trữ kiến ​​thức đã trích xuất';

  @override
  String get knowledgeHubSelectMessageToLink => 'Chọn tin nhắn để liên kết';

  @override
  String get knowledgeHubSpeakerYou => 'Bạn';

  @override
  String get knowledgeHubSpeakerHowAi => 'AI thế nào';

  @override
  String get knowledgeHubMemoryTypePreference => 'Sự ưa thích';

  @override
  String get knowledgeHubMemoryTypeFact => 'Sự thật';

  @override
  String get knowledgeHubMemoryTypeGoal => 'Mục tiêu';

  @override
  String get knowledgeHubMemoryTypeConstraint => 'ràng buộc';

  @override
  String get knowledgeHubMemoryTypeOther => 'Khác';

  @override
  String get knowledgeHubSourceStatusProcessing => 'Xử lý';

  @override
  String get knowledgeHubSourceStatusReady => 'Sẵn sàng';

  @override
  String get knowledgeHubSourceStatusFailed => 'Thất bại';

  @override
  String get knowledgeHubDefaultSavedMemoryTitle => 'Bộ nhớ đã lưu';

  @override
  String get knowledgeHubDefaultDocumentMemoryTitle => 'Bộ nhớ tài liệu';

  @override
  String get knowledgeHubPremiumBlockedTitle => 'Trung tâm kiến ​​thức là một tính năng cao cấp';

  @override
  String get knowledgeHubPremiumBlockedDesc => 'Lưu các chi tiết chính một lần và HowAI sẽ ghi nhớ chúng trong các cuộc trò chuyện trong tương lai để bạn không cần phải lặp lại.';

  @override
  String get knowledgeHubFeatureCaptureTitle => 'Nắm bắt những gì quan trọng';

  @override
  String get knowledgeHubFeatureCaptureDesc => 'Lưu tùy chọn, mục tiêu và ràng buộc trực tiếp từ tin nhắn.';

  @override
  String get knowledgeHubFeatureRepliesTitle => 'Nhận câu trả lời thông minh hơn';

  @override
  String get knowledgeHubFeatureRepliesDesc => 'Trí nhớ liên quan được sử dụng theo ngữ cảnh để các câu trả lời mang lại cảm giác cá nhân và nhất quán hơn.';

  @override
  String get knowledgeHubFeatureControlTitle => 'Kiểm soát trí nhớ của bạn';

  @override
  String get knowledgeHubFeatureControlDesc => 'Chỉnh sửa, ghim, vô hiệu hóa hoặc xóa các mục bất kỳ lúc nào từ một nơi.';

  @override
  String get knowledgeHubSettingsTitle => 'Bộ nhớ và cá nhân hóa';

  @override
  String get knowledgeHubSettingsDescription => 'Chọn thời điểm HowAI có thể sử dụng hoặc học thông tin lâu dài. Bí mật và thông tin nhạy cảm không được tự động lưu.';

  @override
  String get knowledgeHubPersonalization => 'Dùng bộ nhớ trong câu trả lời';

  @override
  String get knowledgeHubPersonalizationDesc => 'Dùng các mục Trung tâm kiến thức đang hoạt động để cá nhân hóa trò chuyện và giọng nói.';

  @override
  String get knowledgeHubLearnChats => 'Học từ các cuộc trò chuyện dài';

  @override
  String get knowledgeHubLearnChatsDesc => 'Xem lại thông tin hữu ích do người dùng nêu sau các cuộc trò chuyện có ý nghĩa.';

  @override
  String get knowledgeHubLearnVoice => 'Học sau cuộc gọi thoại';

  @override
  String get knowledgeHubLearnVoiceDesc => 'Xem lại các cuộc gọi có ít nhất năm lượt người dùng để tìm thông tin lâu dài.';

  @override
  String get knowledgeHubSettingsSave => 'Lưu cài đặt';

  @override
  String get knowledgeHubSettingsSaved => 'Đã lưu cài đặt bộ nhớ.';

  @override
  String knowledgeHubSuggestedTitle(int count) {
    return 'Ký ức được đề xuất ($count)';
  }

  @override
  String get knowledgeHubSuggestedDescription => 'Xem lại thông tin HowAI suy ra trước khi sử dụng.';

  @override
  String get knowledgeHubSuggestionAdd => 'Thêm';

  @override
  String get knowledgeHubSuggestionDismiss => 'Bỏ qua';

  @override
  String get knowledgeHubSuggestionReviewFailed => 'Không thể cập nhật ký ức được đề xuất.';

  @override
  String get knowledgeHubUpgradeToPremium => 'Nâng cấp lên Premium';

  @override
  String get knowledgeHubWhatIsTitle => 'Trung tâm Kiến thức là gì?';

  @override
  String get knowledgeHubWhatIsDesc => 'Không gian bộ nhớ cá nhân nơi bạn lưu các chi tiết chính một lần để HowAI có thể sử dụng chúng trong các câu trả lời trong tương lai.';

  @override
  String get knowledgeHubHowToStartTitle => 'Làm thế nào để bắt đầu';

  @override
  String get knowledgeHubStep1 => 'Nhấn vào Kỷ niệm mới hoặc sử dụng Lưu từ bất kỳ tin nhắn trò chuyện nào.';

  @override
  String get knowledgeHubStep2 => 'Chọn loại (Ưu tiên, Mục tiêu, Thực tế, Ràng buộc).';

  @override
  String get knowledgeHubStep3 => 'Thêm thẻ để giúp bộ nhớ dễ dàng khớp hơn sau này.';

  @override
  String get knowledgeHubStep4 => 'Ghim những kỷ niệm quan trọng để ưu tiên chúng theo ngữ cảnh.';

  @override
  String get knowledgeHubExampleTitle => 'Ký ức mẫu';

  @override
  String get knowledgeHubExamplePreferenceContent => 'Giữ cho phần tóm tắt của tôi ngắn gọn và có dấu đầu dòng.';

  @override
  String get knowledgeHubExampleGoalContent => 'Tôi đang chuẩn bị cho cuộc phỏng vấn giám đốc sản phẩm.';

  @override
  String get knowledgeHubExampleConstraintContent => 'Không bao gồm đường dẫn tệp cục bộ trong bản dịch đầu ra.';

  @override
  String get knowledgeHubSnackDuplicateMemory => 'Một ký ức tương tự đã tồn tại.';

  @override
  String get knowledgeHubSnackCreateFailed => 'Không tạo được bộ nhớ.';

  @override
  String get knowledgeHubSnackUpdateFailed => 'Không thể cập nhật bộ nhớ.';

  @override
  String get knowledgeHubSnackPinUpdateFailed => 'Không cập nhật được trạng thái mã pin.';

  @override
  String get knowledgeHubSnackActiveUpdateFailed => 'Không cập nhật được trạng thái hoạt động.';

  @override
  String get knowledgeHubSnackDeleteFailed => 'Không thể xóa bộ nhớ.';

  @override
  String get knowledgeHubSnackLinkedTrimmed => 'Tin nhắn được liên kết đã được cắt bớt để phù hợp với độ dài bộ nhớ.';

  @override
  String get knowledgeHubSnackAttachExtractFailed => 'Không thể đính kèm và trích xuất tài liệu.';

  @override
  String get knowledgeHubSnackAddTextOrAttach => 'Thêm văn bản hoặc đính kèm tài liệu có thể đọc được trước khi lưu.';

  @override
  String get knowledgeHubNoRecentMessages => 'Không tìm thấy tin nhắn gần đây.';

  @override
  String get knowledgeHubSnackNothingToSave => 'Không có gì để lưu từ tin nhắn này.';

  @override
  String get knowledgeHubSnackSaved => 'Đã lưu vào Trung tâm kiến ​​thức.';

  @override
  String get knowledgeHubSnackAlreadyExists => 'Bộ nhớ này đã tồn tại trong Trung tâm Kiến thức của bạn.';

  @override
  String get knowledgeHubSnackSaveFailed => 'Không lưu được bộ nhớ. Vui lòng thử lại.';

  @override
  String get knowledgeHubSnackTitleContentRequired => 'Tiêu đề và nội dung là bắt buộc.';

  @override
  String get knowledgeHubSaveDialogTitle => 'Lưu vào Trung tâm kiến ​​thức';

  @override
  String get knowledgeHubUpgradeLimitMessage => 'Trung tâm Kiến thức là một tính năng Cao cấp. Nâng cấp để lưu và sử dụng lại những kỷ niệm cá nhân trong các cuộc trò chuyện.';

  @override
  String get knowledgeHubUpgradeBenefit1 => 'Lưu bộ nhớ cá nhân từ tin nhắn trò chuyện';

  @override
  String get knowledgeHubUpgradeBenefit2 => 'Sử dụng bối cảnh bộ nhớ đã lưu trong phản hồi AI';

  @override
  String get knowledgeHubUpgradeBenefit3 => 'Quản lý và sắp xếp trung tâm kiến ​​thức của bạn';

  @override
  String get knowledgeHubMoreActions => 'Hơn';

  @override
  String get knowledgeHubAddToMemory => 'Thêm vào bộ nhớ';

  @override
  String get knowledgeHubAddToMemoryDesc => 'Lưu ngay lập tức từ tin nhắn này';

  @override
  String get knowledgeHubReviewAndSave => 'Xem lại và lưu';

  @override
  String get knowledgeHubReviewAndSaveDesc => 'Chỉnh sửa tiêu đề, nội dung, loại và thẻ';

  @override
  String get knowledgeHubQuickTranslate => 'Dịch nhanh';

  @override
  String get knowledgeHubRecentTargets => 'Mục tiêu gần đây';

  @override
  String get knowledgeHubChooseLanguage => 'Chọn ngôn ngữ';

  @override
  String get knowledgeHubTranslateToAnotherLanguage => 'Dịch sang ngôn ngữ khác';

  @override
  String knowledgeHubTranslateTo(String language) {
    return 'Dịch sang $language';
  }

  @override
  String get leaveReview => 'Để lại đánh giá';

  @override
  String get voiceSamplePreviewText => 'Xin chào, đây là bản xem trước giọng nói mẫu từ HowAI.';

  @override
  String get voiceSampleGenerateFailed => 'Không thể tạo âm thanh mẫu.';

  @override
  String get voiceSampleUnavailable => 'Mẫu giọng nói không có sẵn. Vui lòng kiểm tra thiết lập ElevenLabs.';

  @override
  String get voiceSamplePlayFailed => 'Không thể phát mẫu giọng nói.';

  @override
  String get voicePlaybackHowItWorksTitle => 'Cách phát lại giọng nói hoạt động';

  @override
  String get voicePlaybackHowItWorksFree => 'Miễn phí: sử dụng giọng nói của thiết bị để phát lại tin nhắn.';

  @override
  String get voicePlaybackHowItWorksPremium => 'Premium: chuyển sang giọng nói của ElevenLabs để có âm thanh tự nhiên hơn.';

  @override
  String get voicePlaybackHowItWorksTrySample => 'Sử dụng nút phát mẫu để kiểm tra giọng nói trước khi chọn.';

  @override
  String get voicePlaybackHowItWorksSpeedNote => 'Tốc độ giọng nói của hệ thống và tốc độ ElevenLabs được cấu hình riêng.';

  @override
  String get voiceFreeSystemTitle => 'Giọng nói hệ thống miễn phí';

  @override
  String get voiceDeviceTtsTitle => 'Chuyển văn bản thành giọng nói của thiết bị';

  @override
  String get voiceDeviceTtsDescription => 'Giọng nói miễn phí đọc phản hồi AI bằng công cụ thiết bị của bạn.';

  @override
  String get voiceStopSample => 'Dừng mẫu';

  @override
  String get voicePlaySample => 'Chơi mẫu';

  @override
  String get voiceLoadingVoices => 'Đang tải các giọng nói có sẵn...';

  @override
  String voiceSystemSpeed(String speed) {
    return 'Tốc độ giọng nói của hệ thống (${speed}x)';
  }

  @override
  String get voiceSystemSpeedDescription => 'Được sử dụng để phát lại văn bản thành giọng nói miễn phí trên thiết bị.';

  @override
  String get voiceSpeedMinSystem => '0,5 lần';

  @override
  String get voiceSpeedMaxSystem => '1,2 lần';

  @override
  String get voicePremiumElevenLabsTitle => 'Giọng nói ElevenLabs cao cấp';

  @override
  String get voicePremiumElevenLabsDesc => 'Giọng nói AI chất lượng phòng thu với âm sắc phong phú và rõ ràng hơn.';

  @override
  String get voicePremiumEngineTitle => 'Công cụ phát lại cao cấp';

  @override
  String get voiceSystemTts => 'TTS hệ thống';

  @override
  String get voiceElevenLabs => 'ElevenLabs';

  @override
  String voiceElevenLabsSpeed(String speed) {
    return 'Tốc độ ElevenLabs (${speed}x)';
  }

  @override
  String get voiceSpeedMinElevenLabs => '0,8 lần';

  @override
  String get voiceSpeedMaxElevenLabs => '1,5 lần';

  @override
  String get voicePremiumUpgradeDescription => 'Nâng cấp lên Premium để mở khóa giọng nói ElevenLabs tự nhiên và xem trước giọng nói.';

  @override
  String get account => 'Tài khoản';

  @override
  String get signedIn => 'Đã đăng nhập';

  @override
  String get signIn => 'Đăng nhập';

  @override
  String get signUp => 'Đăng ký';

  @override
  String get signInToHowAI => 'Đăng nhập vào HowAI';

  @override
  String get signUpToHowAI => 'Đăng ký HowAI';

  @override
  String get continueWithGoogle => 'Tiếp tục với Google';

  @override
  String get continueWithApple => 'Tiếp tục với Apple';

  @override
  String get orContinueWithEmail => 'Hoặc tiếp tục bằng email';

  @override
  String get emailAddress => 'Địa chỉ email';

  @override
  String get emailPlaceholder => 'you@example.com';

  @override
  String get password => 'Mật khẩu';

  @override
  String get pleaseEnterYourEmail => 'Vui lòng nhập email của bạn';

  @override
  String get pleaseEnterValidEmail => 'Vui lòng nhập email hợp lệ';

  @override
  String get pleaseEnterYourPassword => 'Vui lòng nhập mật khẩu của bạn';

  @override
  String get passwordMustBeAtLeast6Characters => 'Mật khẩu phải có ít nhất 6 ký tự';

  @override
  String get alreadyHaveAnAccountSignIn => 'Đã có tài khoản? Đăng nhập';

  @override
  String get dontHaveAnAccountSignUp => 'Chưa có tài khoản? Đăng ký';

  @override
  String get continueWithoutAccount => 'Tiếp tục không cần tài khoản';

  @override
  String get yourDataWillOnlyBeStoredLocallyOnThisDevice => 'Dữ liệu của bạn sẽ chỉ được lưu cục bộ trên thiết bị này';

  @override
  String get syncYourDataAcrossDevices => 'Đồng bộ dữ liệu của bạn trên các thiết bị';

  @override
  String get userProfile => 'Hồ sơ người dùng';

  @override
  String get defaultUserName => 'Người dùng';

  @override
  String get knowledgeHubManageSavedMemory => 'Quản lý bộ nhớ đã lưu';

  @override
  String get chatLandingTitle => 'Tôi có thể giúp gì cho bạn?';

  @override
  String get chatLandingSubtitle => 'Nhập, nói hoặc cho tôi xem những gì bạn thấy.';

  @override
  String get chatLandingTipCompact => 'Mẹo: Nhấn + để dùng ảnh, tệp, PDF và công cụ hình ảnh.';

  @override
  String get chatLandingTipFull => 'Mẹo: Nhấn + để dùng ảnh, tệp, quét sang PDF, dịch và tạo hình ảnh.';

  @override
  String get premiumBannerTitle1 => 'Mở khóa toàn bộ tiềm năng của bạn';

  @override
  String get premiumBannerSubtitle1 => 'Các tính năng Premium đang chờ bạn';

  @override
  String get premiumBannerTitle2 => 'Sẵn sàng cho sự sáng tạo không giới hạn?';

  @override
  String get premiumBannerSubtitle2 => 'Gỡ mọi giới hạn với Premium';

  @override
  String get premiumBannerTitle3 => 'Nâng tầm trải nghiệm AI của bạn';

  @override
  String get premiumBannerSubtitle3 => 'Premium mở khóa mọi thứ';

  @override
  String get premiumBannerTitle4 => 'Khám phá các tính năng Premium';

  @override
  String get premiumBannerSubtitle4 => 'Truy cập không giới hạn vào AI nâng cao';

  @override
  String get premiumBannerTitle5 => 'Tăng tốc quy trình làm việc';

  @override
  String get premiumBannerSubtitle5 => 'Premium giúp mọi thứ trở nên khả thi';

  @override
  String get voiceCallFeatureTitle => 'Giọng nói & hình ảnh';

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
  String get voiceCallOneMinuteRemaining => 'Còn 1 phút trong cuộc gọi này';

  @override
  String get voiceCallSelectProfileFirst => 'Vui lòng chọn hồ sơ trước.';

  @override
  String get voiceCallMicrophoneDeniedPermanently => 'Quyền truy cập micrô đã bị từ chối. Hãy bật trong Cài đặt > Quyền riêng tư > Micrô.';

  @override
  String get voiceCallMicrophoneRequired => 'Cần quyền micrô để gọi giọng nói.';

  @override
  String get voiceCallNotConfigured => 'Cuộc gọi giọng nói chưa được cấu hình. Vui lòng kiểm tra cài đặt.';

  @override
  String get voiceCallConnectionTimedOut => 'Kết nối đã hết thời gian chờ. Vui lòng thử lại.';

  @override
  String get voiceCallConnectionFailed => 'Không thể kết nối cuộc gọi giọng nói. Vui lòng thử lại.';

  @override
  String get voiceCallConnectionIssue => 'Đã xảy ra sự cố kết nối trong cuộc gọi giọng nói. Vui lòng thử lại.';

  @override
  String get voiceCallEndedTitle => 'Cuộc gọi đã kết thúc';

  @override
  String voiceCallSaveTranscriptPrompt(String duration) {
    return 'Cuộc gọi $duration của bạn đã được ghi lại.\n\nBạn có muốn lưu bản ghi thành cuộc trò chuyện mới không?';
  }

  @override
  String get voiceCallDiscard => 'Bỏ';

  @override
  String get voiceCallSaveAndView => 'Lưu và xem';

  @override
  String get voiceCallTranscriptSaveFailed => 'Không thể lưu bản ghi. Vui lòng thử lại.';

  @override
  String get voiceCallSavingTranscript => 'Đang lưu bản ghi...';

  @override
  String get voiceCallMicMuted => 'Micrô đã tắt tiếng';

  @override
  String get voiceCallAiSpeaking => 'AI đang nói...';

  @override
  String get voiceCallConnecting => 'Đang kết nối...';

  @override
  String get voiceCallTapToStart => 'Chạm để bắt đầu';

  @override
  String voiceCallElapsed(String time) {
    return 'Đã trôi qua: $time';
  }

  @override
  String get voiceCallFreeTier => 'Gói miễn phí';

  @override
  String get voiceCallCalling => 'Đang gọi...';

  @override
  String get voiceCallConnected => 'Đã kết nối';

  @override
  String get voiceCallUnmute => 'Bật tiếng micrô';

  @override
  String get voiceCallMute => 'Tắt tiếng';

  @override
  String get voiceCallEndCall => 'Kết thúc cuộc gọi';

  @override
  String voiceCallConversationTitle(String time) {
    return 'Cuộc gọi giọng nói - $time';
  }

  @override
  String get speakButtonLabel => 'Nói';

  @override
  String get speakButtonTooltip => 'Bắt đầu cuộc gọi giọng nói';

  @override
  String get back => 'Quay lại';

  @override
  String get menu => 'Trình đơn';

  @override
  String get voiceNoVoicesAvailable => 'Không có giọng nói nào khả dụng trên thiết bị này';

  @override
  String get memory => 'Bộ nhớ';

  @override
  String get research => 'Nghiên cứu';

  @override
  String get thinkingLevel => 'Mức suy luận';

  @override
  String get thinkingAuto => 'Tự động';

  @override
  String get thinkingFast => 'Nhanh';

  @override
  String get thinkingBalanced => 'Cân bằng';

  @override
  String get thinkingDeep => 'Sâu';

  @override
  String get thinkingLevelNote => 'Mức cao hơn mất nhiều thời gian và dùng nhiều token suy luận hơn.';

  @override
  String get deleteAccount => 'Xóa tài khoản';

  @override
  String get deleteAccountTitle => 'Xóa tài khoản của bạn?';

  @override
  String get deleteAccountWarning => 'Mọi dữ liệu máy chủ gắn với tài khoản của bạn sẽ bị xóa vĩnh viễn: cuộc trò chuyện, tin nhắn, tệp đính kèm, ký ức, lời nhắc và tự động hóa. Đăng ký trên cửa hàng không bị hủy — hãy hủy trong Google Play hoặc App Store để tránh bị tính phí sau này.';

  @override
  String get deleteAccountConfirm => 'Xóa tài khoản';

  @override
  String get deleteAccountFailed => 'Không xóa được tài khoản. Vui lòng thử lại.';

  @override
  String get exportMyData => 'Xuất dữ liệu của tôi';

  @override
  String get exportMyDataSuccess => 'Đã xuất dữ liệu.';

  @override
  String get exportMyDataFailed => 'Không xuất được dữ liệu. Vui lòng thử lại.';

  @override
  String get restorePurchasesSuccess => 'Gói đăng ký của bạn đã được khôi phục.';
}
