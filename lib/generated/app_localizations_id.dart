// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get appTitle => 'HowAI';

  @override
  String get settings => 'Pengaturan';

  @override
  String get chat => 'Obrolan';

  @override
  String get discover => 'Jelajahi';

  @override
  String get send => 'Kirim';

  @override
  String get attachPhoto => 'Lampirkan foto';

  @override
  String get instructions => 'Petunjuk & Fitur';

  @override
  String get profile => 'Profil';

  @override
  String get voiceSettings => 'Pengaturan Suara';

  @override
  String get subscription => 'Langganan';

  @override
  String get usageStatistics => 'Statistik Penggunaan';

  @override
  String get usageStatisticsDesc => 'Lihat penggunaan dan batas mingguan Anda';

  @override
  String get dataManagement => 'Pengelolaan Data';

  @override
  String get clearChatHistory => 'Hapus Riwayat Obrolan';

  @override
  String get cleanCachedFiles => 'Bersihkan File Cache';

  @override
  String get updateProfile => 'Perbarui Profil';

  @override
  String get edit => 'Edit';

  @override
  String get delete => 'Hapus';

  @override
  String get selectAll => 'Pilih Semua';

  @override
  String get unselectAll => 'Batalkan Semua';

  @override
  String get translate => 'Terjemahkan';

  @override
  String get drawerClearSearch => 'Hapus pencarian';

  @override
  String drawerArchivedSection(Object count) {
    return 'Diarsipkan ($count)';
  }

  @override
  String get drawerConversationActionsTooltip => 'Tindakan percakapan';

  @override
  String get drawerPin => 'Sematkan';

  @override
  String get drawerUnpin => 'Lepas sematan';

  @override
  String get drawerRename => 'Ganti nama';

  @override
  String get drawerArchive => 'Arsipkan';

  @override
  String get drawerRestore => 'Pulihkan';

  @override
  String get drawerRenameTitle => 'Ganti nama percakapan';

  @override
  String get drawerDeleteTitle => 'Hapus percakapan?';

  @override
  String drawerDeleteBody(Object name) {
    return '“$name” dan pesannya akan dihapus permanen.';
  }

  @override
  String get drawerGroupToday => 'Hari ini';

  @override
  String get drawerGroup7 => '7 hari terakhir';

  @override
  String get drawerGroup30 => '30 hari terakhir';

  @override
  String get drawerGroupOlder => 'Lebih lama';

  @override
  String get drawerTierPro => 'Pro';

  @override
  String get drawerTierFree => 'Gratis';

  @override
  String get automationsTitle => 'Otomasi';

  @override
  String get refreshTooltip => 'Muat ulang';

  @override
  String get actionsWaitingForReview => 'Menunggu tinjauan';

  @override
  String get actionsUpcoming => 'Akan datang';

  @override
  String get actionsPaused => 'Dijeda';

  @override
  String get actionsCompleted => 'Selesai';

  @override
  String automationNextRun(Object time) {
    return 'Berikutnya: $time';
  }

  @override
  String automationLastRun(Object time) {
    return 'Terakhir dijadwalkan: $time';
  }

  @override
  String get automationOptionsTooltip => 'Pilihan otomasi';

  @override
  String get actionRunNow => 'Jalankan sekarang';

  @override
  String get actionSkipNext => 'Lewati berikutnya';

  @override
  String get actionComplete => 'Selesaikan';

  @override
  String get actionSnooze => 'Tunda…';

  @override
  String get actionDismissed => 'Aksi diabaikan.';

  @override
  String get deliveryNoDevices => 'Notifikasi tidak terkirim karena tidak ada perangkat yang terdaftar.';

  @override
  String get deliveryFailed => 'Notifikasi terakhir tidak dapat dikirim.';

  @override
  String snoozeSheetTitle(Object name) {
    return 'Tunda $name';
  }

  @override
  String get snoozeSheetHint => 'Anda tetap mengonfirmasi waktu baru yang pasti.';

  @override
  String get snoozeTenMinutes => 'Dalam 10 menit';

  @override
  String get snoozeOneHour => 'Dalam 1 jam';

  @override
  String get snoozeTonight => 'Malam ini';

  @override
  String get snoozeTomorrowMorning => 'Besok pagi';

  @override
  String get noAutomationsTitle => 'Belum ada otomasi';

  @override
  String get noAutomationsBody => 'Minta pengingat atau briefing ke HowAI, lalu tinjau sebelum apa pun diaktifkan.';

  @override
  String get createInChat => 'Buat di Chat';

  @override
  String get createAnotherInChat => 'Buat lagi di Chat';

  @override
  String get backToChat => 'Kembali ke Chat';

  @override
  String get automationsBetaTitle => 'Otomasi dalam beta internal';

  @override
  String get automationsBetaBody => 'Masuk dengan akun uji yang diaktifkan untuk membuat dan mengelola otomasi.';

  @override
  String get pushDisabledTitle => 'Notifikasi mati';

  @override
  String get pushBannerTitle => 'Dapatkan peringatan otomasi di perangkat ini';

  @override
  String get pushBannerBody => 'Izinkan HowAI memberi tahu Anda saat otomasi siap.';

  @override
  String get enableAction => 'Aktifkan';

  @override
  String get editMessage => 'Ubah pesan';

  @override
  String get copy => 'Salin';

  @override
  String get share => 'Bagikan';

  @override
  String get select => 'Pilih';

  @override
  String get cancel => 'Batal';

  @override
  String get confirm => 'Konfirmasi';

  @override
  String get ok => 'OK';

  @override
  String get holdToTalk => 'Tahan untuk Bicara';

  @override
  String get listening => 'Mendengarkan...';

  @override
  String get processing => 'Memproses...';

  @override
  String get couldNotAccessMic => 'Tidak dapat mengakses mikrofon';

  @override
  String get cancelRecording => 'Batalkan Perekaman';

  @override
  String get pressAndHoldToSpeak => 'Tekan dan tahan untuk bicara';

  @override
  String get releaseToCancel => 'Lepas untuk membatalkan';

  @override
  String get swipeUpToCancel => '↑ Geser ke atas untuk membatalkan';

  @override
  String get copied => 'Disalin!';

  @override
  String get translationFailed => 'Terjemahan gagal.';

  @override
  String translatingTo(Object lang) {
    return 'Menerjemahkan ke $lang...';
  }

  @override
  String get messageDeleted => 'Pesan dihapus.';

  @override
  String error(Object error) {
    return 'Kesalahan: $error';
  }

  @override
  String get playHaoVoice => 'Putar Suara Hao';

  @override
  String get pause => 'Jeda';

  @override
  String get resume => 'Lanjutkan';

  @override
  String get stop => 'Berhenti';

  @override
  String get startFreeTrial => 'Mulai Uji Coba Gratis';

  @override
  String get subscriptionDetails => 'Detail Langganan';

  @override
  String get firstMonthFree => '• Bulan pertama gratis';

  @override
  String get cancelAnytime => '• Batalkan kapan saja';

  @override
  String get unlockBestAiChat => 'Buka pengalaman obrolan AI terbaik!';

  @override
  String get allFeaturesAllPlatforms => 'Semua fitur. Semua platform. Batalkan kapan saja.';

  @override
  String get yourDataStays => 'Data Anda tetap di perangkat Anda. Tanpa pelacakan. Tanpa iklan. Anda selalu memegang kendali.';

  @override
  String get viewFullGuide => 'Lihat Panduan Lengkap';

  @override
  String get learnAboutFeatures => 'Pelajari semua fitur dan cara menggunakannya';

  @override
  String get aiInsights => 'Wawasan AI';

  @override
  String get privacyNote => 'Catatan Privasi';

  @override
  String get aiAnalyzes => 'AI menganalisis percakapan Anda untuk memberikan respons yang lebih baik, tetapi:';

  @override
  String get allDataStays => 'Semua data tetap hanya di perangkat Anda';

  @override
  String get noConversationTracking => 'Tidak ada pelacakan atau pemantauan percakapan';

  @override
  String get noDataSent => 'Tidak ada data yang dikirim ke server eksternal';

  @override
  String get clearDataAnytime => 'Anda dapat menghapus data ini kapan saja';

  @override
  String get pleaseSelectProfile => 'Silakan pilih profil untuk melihat karakteristik';

  @override
  String get aiStillLearning => 'AI masih belajar tentang Anda. Teruslah mengobrol untuk melihat karakteristik Anda di sini!';

  @override
  String get communicationStyle => 'Gaya Komunikasi';

  @override
  String get topicsOfInterest => 'Topik yang Diminati';

  @override
  String get personalityTraits => 'Sifat Kepribadian';

  @override
  String get expertiseAndInterests => 'Keahlian & Minat';

  @override
  String get conversationStyle => 'Gaya Percakapan';

  @override
  String get enableVoiceResponses => 'Aktifkan Respons Suara';

  @override
  String get voiceRepliesSpoken => 'Saat diaktifkan, semua balasan HowAI akan diucapkan dengan keras menggunakan suara asli Hao. Cobalah—ini cukup keren!';

  @override
  String get playVoiceRepliesSpeaker => 'Gunakan Speaker untuk Semua Fitur Suara';

  @override
  String get enableToPlaySpeaker => 'Aktifkan untuk memutar semua audio suara (balasan dan percakapan real-time) melalui speaker perangkat Anda alih-alih headphone.';

  @override
  String get manageSubscription => 'Kelola Langganan';

  @override
  String get clear => 'Hapus';

  @override
  String get failedToClearChat => 'Gagal menghapus riwayat obrolan';

  @override
  String get chatHistoryCleared => 'Riwayat obrolan dihapus';

  @override
  String get failedToCleanCache => 'Gagal membersihkan file cache.';

  @override
  String cleanedCachedFiles(Object count) {
    return 'Membersihkan $count file cache.';
  }

  @override
  String get deleteProfile => 'Hapus Profil';

  @override
  String get updateProfileSuccess => 'Profil berhasil diperbarui';

  @override
  String get updateProfileFailed => 'Gagal memperbarui profil';

  @override
  String get tapAvatarToChange => 'Ketuk avatar untuk mengubah';

  @override
  String get yourName => 'Nama Anda';

  @override
  String get saveChanges => 'Ketuk \"Perbarui Profil\" di bawah untuk menyimpan perubahan';

  @override
  String get viewGuide => 'Lihat Panduan Lengkap';

  @override
  String get learnFeatures => 'Pelajari semua fitur dan cara menggunakannya';

  @override
  String get convertToPdf => 'Konversi ke PDF';

  @override
  String get pdfCreated => 'PDF dibuat dan ditautkan dalam obrolan!';

  @override
  String get generatingPdf => 'Menghasilkan PDF...';

  @override
  String get messagePdfReady => '📄 PDF pesan Anda siap! [Ketuk di sini untuk membukanya]';

  @override
  String failedToGenerateMessagePdf(Object error) {
    return 'Gagal menghasilkan PDF pesan: $error';
  }

  @override
  String failedToCreatePdf(Object error) {
    return 'Gagal membuat PDF: $error';
  }

  @override
  String get imageSaved => 'Gambar disimpan ke Foto!';

  @override
  String get failedToSaveImage => 'Gagal menyimpan gambar.';

  @override
  String get failedToDownloadImage => 'Gagal mengunduh gambar.';

  @override
  String get errorProcessingAudio => 'Kesalahan memproses audio. Silakan coba lagi.';

  @override
  String get recordingFailed => 'Perekaman gagal. Silakan coba lagi.';

  @override
  String get errorProcessingVoice => 'Kesalahan memproses suara Anda. Silakan coba lagi.';

  @override
  String get iCouldntHear => 'Saya tidak bisa mendengar apa yang Anda katakan. Silakan coba lagi.';

  @override
  String get selectMessages => 'Pilih Pesan';

  @override
  String selected(Object count) {
    return '$count dipilih';
  }

  @override
  String deleteMessages(Object count) {
    return 'Menghapus $count pesan.';
  }

  @override
  String get premiumTitle => 'HowAI Premium';

  @override
  String get imageGeneration => 'Pembuatan Gambar';

  @override
  String get imageGenerationDesc => 'Buat gambar dengan DALL·E 3 dan Vision AI.';

  @override
  String get multiImageAttachments => 'Lampiran Multi-Gambar';

  @override
  String get multiImageAttachmentsDesc => 'Kirim, pratinjau, dan kelola beberapa gambar.';

  @override
  String get pdfTools => 'Alat PDF';

  @override
  String get pdfToolsDesc => 'Konversi gambar ke PDF, simpan & bagikan.';

  @override
  String get continuousUpdates => 'Pembaruan Berkelanjutan';

  @override
  String get continuousUpdatesDesc => 'Fitur baru dan peningkatan sepanjang waktu!';

  @override
  String get privacyBanner => 'Data Anda tetap dalam kendali Anda. Permintaan AI dan fitur sinkronisasi yang diaktifkan diproses dengan aman melalui layanan HowAI. Tanpa iklan.';

  @override
  String get subscriptionDetailsTitle => 'Detail Langganan';

  @override
  String get restorePurchases => 'Pulihkan Pembelian';

  @override
  String loadingMonthAfterTrial(Object price) {
    return '$price/bulan setelah uji coba';
  }

  @override
  String get playHaosVoice => 'Putar Suara Hao';

  @override
  String get personalizeProfileDesc => 'Personalisasi obrolan Anda dengan ikon Anda sendiri.';

  @override
  String get selectDeleteMessagesDesc => 'Pilih dan hapus beberapa pesan.';

  @override
  String get instructionsSection1Title => 'Obrolan & Suara';

  @override
  String get instructionsSection1Line1 => '• Mengobrol dengan HowAI menggunakan teks atau input suara untuk pengalaman percakapan yang alami.';

  @override
  String get instructionsSection1Line2 => '• Ketuk ikon mikrofon untuk beralih ke mode suara, lalu tahan untuk merekam dan mengirim pesan Anda.';

  @override
  String get instructionsSection1Line3 => '• Saat menggunakan input keyboard: Enter mengirim pesan Anda, Shift+Enter membuat baris baru.';

  @override
  String get instructionsSection1Line4 => '• HowAI dapat membalas dengan teks dan (opsional) suara. Alihkan balasan suara di Pengaturan.';

  @override
  String get instructionsSection1Line5 => '• Ketuk judul AppBar (\"HowAI\") untuk dengan cepat menggulir ke atas dalam obrolan.';

  @override
  String get instructionsSection2Title => 'Lampiran Gambar';

  @override
  String get instructionsSection2Line1 => '• Ketuk ikon klip kertas untuk melampirkan foto dari galeri atau kamera Anda.';

  @override
  String get instructionsSection2Line2 => '• Tambahkan pesan teks bersama dengan foto Anda untuk membantu AI menganalisis, memahami, atau merespons gambar Anda.';

  @override
  String get instructionsSection2Line3 => '• Pratinjau, hapus, atau kirim beberapa gambar sekaligus sebelum mengirim.';

  @override
  String get instructionsSection2Line4 => '• Gambar secara otomatis dikompresi untuk upload lebih cepat dan performa lebih baik.';

  @override
  String get instructionsSection2Line5 => '• Ketuk gambar dalam obrolan untuk melihatnya dalam layar penuh, geser di antara gambar, atau simpan ke perangkat Anda.';

  @override
  String get instructionsSection3Title => 'Pembuatan Gambar';

  @override
  String get instructionsSection3Line1 => '• Minta HowAI untuk membuat gambar dengan menyebutkan kata kunci seperti \"gambar\", \"lukis\", \"sketsa\", \"hasilkan\", \"seni\", \"visual\", \"tunjukkan\", \"buat\", atau \"desain\".';

  @override
  String get instructionsSection3Line2 => '• Contoh permintaan: \"Gambar kucing dalam pakaian astronot\", \"Tunjukkan gambar kota futuristik\", \"Hasilkan gambar sudut baca yang nyaman\".';

  @override
  String get instructionsSection3Line3 => '• HowAI akan menghasilkan dan menampilkan gambar langsung dalam obrolan.';

  @override
  String get instructionsSection3Line4 => '• Sempurnakan gambar dengan instruksi lanjutan, mis., \"Buat malam hari\", \"Tambahkan lebih banyak warna\", atau \"Buat kucing terlihat lebih bahagia\".';

  @override
  String get instructionsSection3Line5 => '• Semakin banyak detail yang Anda berikan, semakin baik hasilnya! Ketuk gambar yang dihasilkan untuk melihat layar penuh.';

  @override
  String get instructionsSection4Title => 'Alat PDF';

  @override
  String get instructionsSection4Line1 => '• Setelah melampirkan gambar, ketuk \"Konversi ke PDF\" untuk menggabungkannya menjadi satu file PDF.';

  @override
  String get instructionsSection4Line2 => '• PDF disimpan ke perangkat Anda dan tautan yang dapat diklik muncul dalam obrolan.';

  @override
  String get instructionsSection4Line3 => '• Ketuk tautan untuk membuka PDF di penampil default Anda.';

  @override
  String get instructionsSection5Title => 'Tindakan Massal';

  @override
  String get instructionsSection5Line1 => '• Tekan lama pesan apa pun dan ketuk \"Pilih\" untuk masuk mode pemilihan.';

  @override
  String get instructionsSection5Line2 => '• Pilih beberapa pesan untuk menghapusnya secara massal.';

  @override
  String get instructionsSection5Line3 => '• Gunakan \"Pilih Semua\" atau \"Batalkan Semua\" untuk pemilihan cepat.';

  @override
  String get instructionsSection6Title => 'Terjemahan';

  @override
  String get instructionsSection6Line1 => '• Tekan lama pesan apa pun dan ketuk \"Terjemahkan\" untuk langsung menerjemahkannya ke bahasa pilihan Anda.';

  @override
  String get instructionsSection6Line2 => '• Terjemahan muncul di bawah pesan dengan opsi untuk menyembunyikannya.';

  @override
  String get instructionsSection6Line3 => '• Berfungsi dengan bahasa apa pun—HowAI secara otomatis mendeteksi dan menerjemahkan antara bahasa Inggris, Cina, atau bahasa lain sesuai kebutuhan.';

  @override
  String get instructionsSection7Title => 'Wawasan AI';

  @override
  String get instructionsSection7Line1 => '• HowAI menganalisis gaya percakapan, minat, dan sifat kepribadian Anda untuk mempersonalisasi pengalaman Anda.';

  @override
  String get instructionsSection7Line2 => '• Semakin banyak Anda mengobrol dengan HowAI, semakin baik ia memahami Anda dan dapat berkomunikasi dan mendukung Anda secara lebih efektif.';

  @override
  String get instructionsSection7Line3 => '• Lihat wawasan yang dihasilkan AI di bagian Pengaturan > Wawasan AI.';

  @override
  String get instructionsSection7Line4 => '• Fitur AI dapat memproses konten dengan aman melalui layanan Supabase dan OpenAI milik HowAI. Kelola personalisasi di pengaturan Memori.';

  @override
  String get instructionsSection7Line5 => '• Anda dapat menghapus data ini kapan saja di Pengaturan.';

  @override
  String get instructionsSection8Title => 'Privasi & Data';

  @override
  String get instructionsSection8Line1 => '• Semua data Anda tetap hanya di perangkat Anda—tidak ada yang dikirim ke server eksternal.';

  @override
  String get instructionsSection8Line2 => '• Tidak ada pelacakan atau pemantauan percakapan.';

  @override
  String get instructionsSection8Line3 => '• Anda dapat menghapus riwayat obrolan dan wawasan AI Anda kapan saja di Pengaturan.';

  @override
  String get instructionsSection8Line4 => '• Privasi dan keamanan Anda adalah prioritas utama kami.';

  @override
  String get instructionsSection9Title => 'Kontak & Pembaruan';

  @override
  String get instructionsSection9Line1 => 'Untuk bantuan, umpan balik, atau dukungan, email:';

  @override
  String get instructionsSection9Line2 => 'support@haoyu.io';

  @override
  String get instructionsSection9Line3 => 'Kami terus meningkatkan HowAI dan menambahkan fitur baru—tetap ikuti pembaruan!';

  @override
  String get aiAgentReady => 'Agen AI cerdas Anda - siap membantu tugas apa pun';

  @override
  String get featureSmartChat => 'Obrolan Cerdas';

  @override
  String get featureSmartChatDesc => 'Percakapan AI alami dengan pemahaman kontekstual';

  @override
  String get featureLocalDiscovery => 'Penemuan Lokal';

  @override
  String get featureLocalDiscoveryDesc => 'Temukan restoran, atraksi & layanan di dekat Anda dengan wawasan AI';

  @override
  String get featurePhotoAnalysis => 'Analisis Foto';

  @override
  String get featurePhotoAnalysisDesc => 'Pengenalan gambar canggih dan OCR';

  @override
  String get featureDocumentAnalysis => 'Analisis Dokumen';

  @override
  String get featureDocumentAnalysisDesc => 'Analisis PDF, dokumen Word, dan spreadsheet';

  @override
  String get featureAiImageGeneration => 'Generator Gambar';

  @override
  String get featureAiImageGenerationDesc => 'Buat karya seni memukau dari teks';

  @override
  String get featureProblemSolving => 'Pemecahan Masalah';

  @override
  String get featureProblemSolvingDesc => 'Solusi langkah demi langkah untuk masalah kompleks';

  @override
  String get featurePdfCreation => 'Foto ke PDF';

  @override
  String get featurePdfCreationDesc => 'Konversi foto dan gambar menjadi dokumen PDF terorganisir secara instan';

  @override
  String get featureProfessionalWriting => 'Penulisan Profesional';

  @override
  String get featureProfessionalWritingDesc => 'Konten bisnis, laporan, proposal & dokumen profesional';

  @override
  String get featureIdeaGeneration => 'Generasi Ide';

  @override
  String get featureIdeaGenerationDesc => 'Brainstorming kreatif dan inovasi';

  @override
  String get featureConceptExplanation => 'Penjelasan Konsep';

  @override
  String get featureConceptExplanationDesc => 'Penjelasan jelas tentang topik kompleks';

  @override
  String get featureCreativeWriting => 'Penulisan Kreatif';

  @override
  String get featureCreativeWritingDesc => 'Cerita, puisi, dan konten kreatif';

  @override
  String get featureStepByStepGuides => 'Panduan Langkah demi Langkah';

  @override
  String get featureStepByStepGuidesDesc => 'Tutorial detail dan instruksi cara-cara';

  @override
  String get featureSmartPlanning => 'Perencanaan Cerdas';

  @override
  String get featureSmartPlanningDesc => 'Bantuan penjadwalan dan organisasi cerdas';

  @override
  String get featureDailyProductivity => 'Produktivitas Harian';

  @override
  String get featureDailyProductivityDesc => 'Perencanaan dan prioritas harian bertenaga AI';

  @override
  String get featureMorningOptimization => 'Optimasi Pagi';

  @override
  String get featureMorningOptimizationDesc => 'Rancang rutinitas pagi yang produktif';

  @override
  String get featureProfessionalEmail => 'Email Profesional';

  @override
  String get featureProfessionalEmailDesc => 'Email bisnis yang dibuat AI dengan nada dan struktur sempurna';

  @override
  String get featureSmartSummarization => 'Ringkasan Cerdas';

  @override
  String get featureSmartSummarizationDesc => 'Ekstrak wawasan kunci dari dokumen dan data kompleks';

  @override
  String get featureLeisurePlanning => 'Perencanaan Waktu Luang';

  @override
  String get featureLeisurePlanningDesc => 'Temukan aktivitas, acara, dan pengalaman untuk waktu luang Anda';

  @override
  String get featureEntertainmentGuide => 'Panduan Hiburan';

  @override
  String get featureEntertainmentGuideDesc => 'Rekomendasi yang dipersonalisasi untuk film, buku, musik & lainnya';

  @override
  String get inputStartConversation => 'Hai! Saya ingin berbicara tentang ';

  @override
  String get inputFindPlaces => 'Temukan tempat terbaik di dekat saya';

  @override
  String get inputAnalyzePhotos => 'Analisis foto saya';

  @override
  String get inputAnalyzeDocuments => 'Analisis dokumen & file';

  @override
  String get inputGenerateImage => 'Hasilkan gambar ';

  @override
  String get inputSolveProblem => 'Bantu saya menyelesaikan masalah ini: ';

  @override
  String get inputConvertToPdf => 'Konversi foto ke PDF';

  @override
  String get inputProfessionalContent => 'Tulis konten profesional tentang ';

  @override
  String get inputBrainstormIdeas => 'Bantu saya brainstorm ide untuk ';

  @override
  String get inputExplainConcept => 'Jelaskan konsep ini ';

  @override
  String get inputCreativeStory => 'Tulis cerita kreatif tentang ';

  @override
  String get inputShowHowTo => 'Tunjukkan cara ';

  @override
  String get inputHelpPlan => 'Bantu saya merencanakan ';

  @override
  String get inputPlanDay => 'Rencanakan hari saya secara efisien ';

  @override
  String get inputMorningRoutine => 'Buat rutinitas pagi untuk ';

  @override
  String get inputDraftEmail => 'Buat draft email tentang ';

  @override
  String get inputSummarizeInfo => 'Ringkas informasi ini: ';

  @override
  String get inputWeekendActivities => 'Rencanakan aktivitas akhir pekan untuk ';

  @override
  String get inputRecommendMovies => 'Rekomendasikan film atau buku tentang ';

  @override
  String get premiumFeatureTitle => 'Fitur Premium';

  @override
  String get premiumFeatureDesc => 'Fitur ini memerlukan langganan premium. Upgrade untuk membuka kemampuan canggih dan fitur AI yang ditingkatkan.';

  @override
  String get maybeLater => 'Mungkin Nanti';

  @override
  String get upgradeNow => 'Upgrade Sekarang';

  @override
  String get welcomeMessage => 'Halo! 👋 Saya Hao, asisten AI Anda.\n\n- Tanyakan apa saja, atau sekadar mengobrol untuk bersenang-senang—saya di sini untuk membantu!\n- Ketuk tab **📖 Jelajahi** di bawah untuk menjelajahi fitur, tips, dan lainnya.\n- Personalisasi pengalaman Anda di **Pengaturan** (⚙️).\n- Coba kirim pesan suara atau lampirkan foto untuk memulai!\n\nMari mulai mengobrol! 🚀\n';

  @override
  String get chooseFromGallery => 'Pilih dari Galeri';

  @override
  String get takePhoto => 'Ambil Foto';

  @override
  String get profileUpdated => 'Profil berhasil diperbarui';

  @override
  String get profileUpdateFailed => 'Gagal memperbarui profil';

  @override
  String get clearChatHistoryTitle => 'Hapus Riwayat Obrolan';

  @override
  String get clearChatHistoryWarning => 'Tindakan ini tidak dapat dibatalkan.';

  @override
  String get deleteCachedFilesDesc => 'Hapus gambar cache dan file PDF yang dibuat oleh HowAI.';

  @override
  String get appLanguage => 'Bahasa Aplikasi';

  @override
  String get systemDefault => 'Default Sistem';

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
  String get play => 'Putar';

  @override
  String get playing => 'Memutar...';

  @override
  String get paused => 'Dijeda';

  @override
  String get voiceMessage => 'Pesan Suara';

  @override
  String get switchToKeyboard => 'Beralih ke input keyboard';

  @override
  String get switchToVoiceInput => 'Beralih ke input suara';

  @override
  String get couldNotPlayVoiceDemo => 'Tidak dapat memutar audio demo.';

  @override
  String get saveToPhotos => 'Simpan ke Foto';

  @override
  String get voiceInputTipsTitle => 'Tips Input Suara';

  @override
  String get voiceInputTipsPressHold => 'Tekan dan tahan';

  @override
  String get voiceInputTipsPressHoldDesc => 'Tahan tombol untuk mulai merekam';

  @override
  String get voiceInputTipsSpeakClearly => 'Bicara dengan jelas';

  @override
  String get voiceInputTipsSpeakClearlyDesc => 'Lepaskan saat Anda selesai berbicara';

  @override
  String get voiceInputTipsSwipeUp => 'Geser ke atas untuk membatalkan';

  @override
  String get voiceInputTipsSwipeUpDesc => 'Jika Anda ingin membatalkan perekaman';

  @override
  String get voiceInputTipsSwitchInput => 'Beralih mode input';

  @override
  String get voiceInputTipsSwitchInputDesc => 'Ketuk ikon di sebelah kiri untuk beralih antara suara dan keyboard';

  @override
  String get voiceInputTipsDontShowAgain => 'Jangan tampilkan lagi';

  @override
  String get voiceInputTipsGotIt => 'Mengerti';

  @override
  String get chatInputHint => 'Tanya HowAI';

  @override
  String get appBarTitleHao => 'HowAI';

  @override
  String get chatUnlimitedDesc => 'Mengobrol sebanyak yang Anda inginkan dengan HowAI.';

  @override
  String get playTooltip => 'Putar Suara Hao';

  @override
  String get pauseTooltip => 'Jeda';

  @override
  String get resumeTooltip => 'Lanjutkan';

  @override
  String get stopTooltip => 'Berhenti';

  @override
  String get selectSectionTooltip => 'Pilih bagian';

  @override
  String get voiceDemoHeader => 'Saya meninggalkan pesan suara untuk Anda:';

  @override
  String get searchConversations => 'Cari percakapan';

  @override
  String get newConversation => 'Percakapan Baru';

  @override
  String get pinnedSection => 'Disematkan';

  @override
  String get chatsSection => 'Obrolan';

  @override
  String get noConversationsYet => 'Belum ada percakapan. Mulai dengan mengirim pesan.';

  @override
  String noConversationsMatching(Object query) {
    return 'Tidak ada percakapan yang cocok dengan \"$query\"';
  }

  @override
  String conversationCreated(Object timeAgo) {
    return 'Dibuat $timeAgo';
  }

  @override
  String yearAgo(Object count) {
    return '$count tahun yang lalu';
  }

  @override
  String monthAgo(Object count) {
    return '$count bulan yang lalu';
  }

  @override
  String dayAgo(Object count) {
    return '$count hari yang lalu';
  }

  @override
  String hourAgo(Object count) {
    return '$count jam yang lalu';
  }

  @override
  String minuteAgo(Object count) {
    return '$count menit yang lalu';
  }

  @override
  String get justNow => 'baru saja';

  @override
  String get welcomeToHowAI => '👋 Mari kita mulai!';

  @override
  String get startNewConversationMessage => 'Kirim pesan di bawah untuk memulai percakapan baru';

  @override
  String get haoIsThinking => 'AI sedang berpikir...';

  @override
  String get stillGeneratingImage => 'Masih bekerja, menghasilkan gambar Anda...';

  @override
  String get imageTookTooLong => 'Maaf, pembuatan gambar terlalu lama. Silakan coba lagi.';

  @override
  String get somethingWentWrong => 'Terjadi kesalahan. Silakan coba lagi.';

  @override
  String get sorryCouldNotRespond => 'Maaf, saya tidak bisa merespons itu sekarang.';

  @override
  String get guestAiLimitReached => 'Anda telah mencapai batas AI tamu hari ini. Masuk atau coba lagi besok.';

  @override
  String get aiUsageLimitReached => 'Anda telah mencapai batas AI saat ini. Coba lagi nanti.';

  @override
  String errorWithMessage(Object error) {
    return 'Kesalahan: $error';
  }

  @override
  String get processingImage => 'Memproses gambar...';

  @override
  String get whatYouCanDo => 'Apa yang dapat Anda lakukan:';

  @override
  String get smartConversations => 'Percakapan Cerdas';

  @override
  String get smartConversationsDesc => 'Mengobrol dengan AI menggunakan teks atau input suara untuk percakapan alami';

  @override
  String get photoAnalysis => 'Analisis Foto';

  @override
  String get photoAnalysisDesc => 'Unggah gambar agar AI dapat menganalisis, mendeskripsikan, atau menjawab pertanyaan tentangnya';

  @override
  String get pdfConversion => 'Konversi PDF';

  @override
  String get pdfConversionDesc => 'Konversi foto Anda menjadi dokumen PDF terorganisir secara instan';

  @override
  String get voiceInput => 'Input Suara';

  @override
  String get voiceInputDesc => 'Bicara secara alami - suara Anda akan ditranskripsikan dan dipahami';

  @override
  String get readyToGetStarted => 'Siap untuk memulai?';

  @override
  String get readyToGetStartedDesc => 'Ketik pesan di bawah atau ketuk tombol suara untuk memulai percakapan Anda!';

  @override
  String get startRealtimeConversation => 'Mulai Percakapan Real-time';

  @override
  String get realtimeFeatureComingSoon => 'Fitur percakapan real-time segera hadir!';

  @override
  String get realtimeConversation => 'Percakapan Real-time';

  @override
  String get realtimeConversationDesc => 'Lakukan percakapan suara alami dengan AI secara real-time';

  @override
  String get couldNotPlayDemoAudio => 'Tidak dapat memutar audio demo.';

  @override
  String get premiumFeatures => 'Fitur Premium';

  @override
  String get freeUsersDeviceTts => 'Pengguna gratis dapat menggunakan text-to-speech perangkat. Pengguna premium mendapat respons suara AI alami dengan kualitas dan intonasi seperti manusia.';

  @override
  String get aiImageGeneration => 'Pembuatan Gambar AI';

  @override
  String get aiImageGenerationDesc => 'Buat gambar berkualitas tinggi yang memukau dari deskripsi teks menggunakan teknologi AI canggih.';

  @override
  String get unlimitedPhotoAnalysis => 'Analisis Foto Tak Terbatas';

  @override
  String get unlimitedPhotoAnalysisDesc => 'Unggah dan analisis beberapa foto secara bersamaan dengan wawasan dan deskripsi terperinci bertenaga AI.';

  @override
  String get realtimeInternetSearch => 'Pencarian Internet Real-time';

  @override
  String get realtimeInternetSearchDesc => 'Dapatkan informasi terkini dari web dengan integrasi pencarian langsung untuk acara dan fakta terkini.';

  @override
  String get documentAnalysis => 'Analisis Dokumen';

  @override
  String get documentAnalysisDesc => 'Analisis PDF, dokumen Word, spreadsheet & lainnya dengan AI canggih';

  @override
  String get aiProfileInsights => 'Wawasan Profil AI';

  @override
  String get aiProfileInsightsDesc => 'Dapatkan analisis bertenaga AI tentang pola percakapan Anda dan wawasan yang dipersonalisasi tentang gaya komunikasi dan preferensi Anda.';

  @override
  String get freeVsPremium => 'Gratis vs Premium';

  @override
  String get unlimitedChatMessages => 'Pesan Obrolan Tak Terbatas';

  @override
  String get translationFeatures => 'Fitur Terjemahan';

  @override
  String get basicVoiceDeviceTts => 'Suara Dasar (TTS Perangkat)';

  @override
  String get pdfCreationTools => 'Alat Pembuatan PDF';

  @override
  String get profileUpdates => 'Pembaruan Profil';

  @override
  String get shareMessageAsPdf => 'Bagikan Pesan sebagai PDF';

  @override
  String get premiumAiVoice => 'Suara AI Premium';

  @override
  String get fiveTotalLimit => '5 total';

  @override
  String get tenTotalLimit => '10 total';

  @override
  String get unlimited => 'Tak Terbatas';

  @override
  String get freeTrialInformation => 'Informasi Uji Coba Gratis';

  @override
  String startFreeTrialThenPrice(Object price) {
    return 'Mulai Uji Coba Gratis, lalu $price/bulan';
  }

  @override
  String get termsOfUse => 'Ketentuan Penggunaan';

  @override
  String get privacyPolicy => 'Kebijakan Privasi';

  @override
  String get editProfileAndInsights => 'Edit profil & wawasan AI';

  @override
  String get quickActions => 'Tindakan Cepat';

  @override
  String get quickActionTranslate => 'Terjemahkan';

  @override
  String get quickActionAnalyze => 'Analisis';

  @override
  String get quickActionDescribe => 'Deskripsikan';

  @override
  String get quickActionExtractText => 'Ekstrak Teks';

  @override
  String get quickActionExplain => 'Jelaskan';

  @override
  String get quickActionIdentify => 'Identifikasi';

  @override
  String get textSize => 'Ukuran Teks';

  @override
  String get preferences => 'Preferensi';

  @override
  String get speakerAudio => 'Audio Speaker';

  @override
  String get speakerAudioDesc => 'Gunakan speaker perangkat untuk audio';

  @override
  String get advanced => 'Lanjutan';

  @override
  String get clearChatHistoryDesc => 'Hapus semua percakapan dan pesan';

  @override
  String get clearCacheDesc => 'Bebaskan ruang penyimpanan';

  @override
  String get debugOptions => 'Opsi Debug';

  @override
  String get subscriptionDebug => 'Debug Langganan';

  @override
  String get realStatus => 'Status Sebenarnya:';

  @override
  String get currentStatus => 'Status Saat Ini:';

  @override
  String get premium => 'Premium';

  @override
  String get free => 'Gratis';

  @override
  String get supportAndInfo => 'Dukungan & Info';

  @override
  String get colorScheme => 'Skema Warna';

  @override
  String get colorSchemeSystem => 'Sistem';

  @override
  String get colorSchemeLight => 'Terang';

  @override
  String get colorSchemeDark => 'Gelap';

  @override
  String get helpAndInstructions => 'Bantuan & Petunjuk';

  @override
  String get learnHowToUseHowAI => 'Pelajari cara menggunakan HowAI secara efektif';

  @override
  String get language => 'Bahasa';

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
  String get small => 'Kecil';

  @override
  String get smallPlus => 'Kecil+';

  @override
  String get defaultSize => 'Default';

  @override
  String get large => 'Besar';

  @override
  String get largePlus => 'Besar+';

  @override
  String get extraLarge => 'Ekstra Besar';

  @override
  String get premiumFeaturesActive => 'Fitur premium aktif';

  @override
  String get upgradeToUnlockFeatures => 'Upgrade untuk membuka semua fitur';

  @override
  String get manualVoicePlayback => 'Pemutaran suara manual tersedia per pesan';

  @override
  String get mapViewComingSoon => 'Tampilan Peta Segera Hadir';

  @override
  String get mapViewComingSoonDesc => 'Kami sedang mengerjakan tampilan peta.\nUntuk saat ini, gunakan tampilan Tempat untuk menjelajahi lokasi.';

  @override
  String get viewPlaces => 'Lihat Tempat';

  @override
  String foundPlaces(int count) {
    return 'Ditemukan $count tempat';
  }

  @override
  String nearLocation(String location) {
    return 'Dekat $location';
  }

  @override
  String get places => 'Tempat';

  @override
  String get map => 'Peta';

  @override
  String get restaurants => 'Restoran';

  @override
  String get hotels => 'Hotel';

  @override
  String get attractions => 'Atraksi';

  @override
  String get shopping => 'Belanja';

  @override
  String get directions => 'Petunjuk Arah';

  @override
  String get details => 'Detail';

  @override
  String get copyAddress => 'Salin Alamat';

  @override
  String get getDirections => 'Dapatkan Petunjuk Arah';

  @override
  String navigateTo(Object placeName) {
    return 'Navigasi ke $placeName';
  }

  @override
  String get addressCopied => '📋 Alamat disalin ke clipboard!';

  @override
  String get noPlacesFound => 'Tidak ada tempat ditemukan';

  @override
  String get trySearchingElse => 'Coba cari hal lain atau periksa pengaturan lokasi Anda.';

  @override
  String get tryAgain => 'Coba Lagi';

  @override
  String get restaurantDining => '🍽️ Restoran & Tempat Makan';

  @override
  String get accommodationLodging => '🏨 Akomodasi & Penginapan';

  @override
  String get touristAttractionCulture => '🎭 Atraksi Wisata & Budaya';

  @override
  String get shoppingRetail => '🛍️ Belanja & Ritel';

  @override
  String get healthcareMedical => '🏥 Kesehatan & Medis';

  @override
  String get automotiveServices => '⛽ Layanan Otomotif';

  @override
  String get financialServices => '🏦 Layanan Keuangan';

  @override
  String get healthFitness => '💪 Kesehatan & Kebugaran';

  @override
  String get educationLearning => '🎓 Pendidikan & Pembelajaran';

  @override
  String get placesOfWorship => '⛪ Tempat Ibadah';

  @override
  String get parksRecreation => '🌳 Taman & Rekreasi';

  @override
  String get entertainmentNightlife => '🎬 Hiburan & Kehidupan Malam';

  @override
  String get beautyPersonalCare => '💅 Kecantikan & Perawatan Pribadi';

  @override
  String get cafeBakery => '☕ Kafe & Toko Roti';

  @override
  String get localBusiness => '📍 Bisnis Lokal';

  @override
  String get open => 'Buka';

  @override
  String get closed => 'Tutup';

  @override
  String get mapsNavigation => '🗺️ Peta & Navigasi';

  @override
  String get googleMaps => 'Google Maps';

  @override
  String get defaultNavigationTraffic => 'Navigasi default dengan lalu lintas';

  @override
  String get appleMaps => 'Apple Maps';

  @override
  String get nativeIosMapsApp => 'Aplikasi peta iOS asli';

  @override
  String get addressActions => '📋 Tindakan Alamat';

  @override
  String get copyAddressClipboard => 'Salin ke clipboard untuk berbagi dengan mudah';

  @override
  String get transportationOptions => '🚌 Opsi Transportasi';

  @override
  String get publicTransit => 'Transportasi Umum';

  @override
  String get busTrainSubway => 'Rute bus, kereta, dan subway';

  @override
  String get walkingDirections => 'Petunjuk Arah Berjalan';

  @override
  String get pedestrianRoute => 'Rute ramah pejalan kaki';

  @override
  String get cyclingDirections => 'Petunjuk Arah Bersepeda';

  @override
  String get bikeFriendlyRoute => 'Rute ramah sepeda';

  @override
  String get rideshareOptions => '🚕 Opsi Rideshare';

  @override
  String get uber => 'Uber';

  @override
  String get bookRideDestination => 'Pesan perjalanan ke tujuan';

  @override
  String get lyft => 'Lyft';

  @override
  String get alternativeRideshare => 'Opsi rideshare alternatif';

  @override
  String get streetView => 'Street View';

  @override
  String get streetViewNotAvailable => 'Street View Tidak Tersedia';

  @override
  String get streetViewNoCoverage => 'Lokasi ini mungkin tidak memiliki cakupan Street View.';

  @override
  String get openExternal => 'Buka Eksternal';

  @override
  String get loadingStreetView => 'Memuat Street View...';

  @override
  String get apiKeyError => 'Kesalahan API Key';

  @override
  String get retry => 'Coba Lagi';

  @override
  String get rating => 'Peringkat';

  @override
  String get address => 'Alamat';

  @override
  String get distance => 'Jarak';

  @override
  String get priceLevel => 'Tingkat Harga';

  @override
  String get reviews => 'ulasan';

  @override
  String get inexpensive => 'Murah';

  @override
  String get moderate => 'Sedang';

  @override
  String get expensive => 'Mahal';

  @override
  String get veryExpensive => 'Sangat Mahal';

  @override
  String get status => 'Status';

  @override
  String get unknownPriceLevel => 'Tidak diketahui';

  @override
  String get tapMarkerForDirections => 'Ketuk penanda mana saja untuk petunjuk arah & Street View';

  @override
  String get shareGetDirections => '🗺️ Dapatkan Petunjuk Arah:';

  @override
  String get unlockBestAIExperience => 'Buka pengalaman AI Agent terbaik!';

  @override
  String get advancedAIMultiplePlatforms => 'AI Canggih • Berbagai platform • Kemungkinan tak terbatas';

  @override
  String get chooseYourPlan => 'Pilih Paket Anda';

  @override
  String get tapPlanToSubscribe => 'Ketuk paket untuk berlangganan';

  @override
  String get yearlyPlan => 'Paket Tahunan';

  @override
  String get monthlyPlan => 'Paket Bulanan';

  @override
  String get perYear => 'per tahun';

  @override
  String get perMonth => 'per bulan';

  @override
  String get saveThreeMonthsBestValue => 'Hemat 3 bulan - Nilai Terbaik!';

  @override
  String get recommended => 'Direkomendasikan';

  @override
  String get startFreeMonthToday => 'Mulai bulan GRATIS Anda hari ini • Batalkan kapan saja';

  @override
  String get moreAIFeaturesWeekly => 'Lebih banyak fitur AI Agent hadir setiap minggu!';

  @override
  String get constantlyRollingOut => 'Kami terus menghadirkan kemampuan dan peningkatan baru. Punya ide fitur AI yang keren? Kami ingin mendengar dari Anda!';

  @override
  String get premiumActive => 'Premium Aktif';

  @override
  String get fullAccessToFeatures => 'Anda memiliki akses penuh ke semua fitur premium';

  @override
  String get planType => 'Jenis Paket';

  @override
  String get active => 'Aktif';

  @override
  String get billing => 'Penagihan';

  @override
  String get managedThroughAppStore => 'Dikelola melalui App Store';

  @override
  String get features => 'Fitur';

  @override
  String get unlimitedAccess => 'Akses Tak Terbatas';

  @override
  String get imageGenerations => 'Pembuatan Gambar';

  @override
  String get imageAnalysis => 'Analisis Gambar';

  @override
  String get pdfGenerations => 'Pembuatan PDF';

  @override
  String get voiceGenerations => 'Pembuatan Suara';

  @override
  String get yourPremiumFeatures => 'Fitur Premium Anda';

  @override
  String get unlimitedAiImageGeneration => 'Pembuatan Gambar AI Tak Terbatas';

  @override
  String get createStunningImages => 'Buat gambar yang memukau dengan AI canggih';

  @override
  String get unlimitedImageAnalysis => 'Analisis Gambar Tak Terbatas';

  @override
  String get analyzePhotosWithAi => 'Analisis foto dengan AI canggih';

  @override
  String get unlimitedPdfCreation => 'Pembuatan PDF Tak Terbatas';

  @override
  String get convertImagesToPdf => 'Konversi gambar ke PDF profesional';

  @override
  String get naturalVoiceResponses => 'Respons suara alami dengan AI canggih';

  @override
  String get realtimeWebSearch => 'Pencarian Web Real-time';

  @override
  String get getLatestInformation => 'Dapatkan informasi terbaru dari internet';

  @override
  String get findNearbyPlaces => 'Temukan tempat terdekat dan dapatkan rekomendasi';

  @override
  String get subscriptionManagedMessage => 'Langganan Anda dikelola melalui App Store. Untuk mengubah atau membatalkan langganan Anda, silakan gunakan pengaturan App Store.';

  @override
  String get manageInAppStore => 'Kelola di App Store';

  @override
  String get debugPremiumFeaturesEnabled => '🔧 Debug: Fitur premium diaktifkan';

  @override
  String get debugUsingRealSubscriptionStatus => '🔧 Debug: Menggunakan status langganan nyata';

  @override
  String get debugFreeModeEnabled => '🔧 Debug: Mode gratis diaktifkan untuk pengujian';

  @override
  String get resetUsageStatisticsTitle => 'Reset Statistik Penggunaan';

  @override
  String get resetUsageStatisticsDesc => 'Ini akan mereset semua penghitung penggunaan untuk tujuan pengujian. Tindakan ini hanya tersedia dalam mode debug.';

  @override
  String get debugUsageStatisticsResetSuccess => '🔧 Debug: Statistik penggunaan berhasil direset';

  @override
  String get debugUsageStatisticsResetFailed => 'Gagal mereset statistik penggunaan';

  @override
  String get debugReviewThresholdTitle => 'Debug: Batas Ulasan';

  @override
  String debugCurrentAiMessages(Object currentMessages) {
    return 'Pesan AI saat ini: $currentMessages';
  }

  @override
  String debugCurrentThreshold(Object currentThreshold) {
    return 'Batas saat ini: $currentThreshold';
  }

  @override
  String get debugSetNewThreshold => 'Atur batas baru (1-20):';

  @override
  String get debugThresholdResetDefault => '🔧 Debug: Batas direset ke default (5)';

  @override
  String get reset => 'Reset';

  @override
  String debugReviewThresholdSet(int count) {
    return '🔧 Debug: Batas ulasan diatur ke $count pesan';
  }

  @override
  String get debugEnterValidNumber => 'Masukkan angka valid antara 1 dan 20';

  @override
  String get aboutHowAiTitle => 'Tentang HowAI';

  @override
  String get gotIt => 'Mengerti!';

  @override
  String get addressCopiedToClipboard => '📍 Alamat disalin ke clipboard';

  @override
  String get searchForBusinessHere => 'Cari Bisnis di Sini';

  @override
  String get findRestaurantsShopsAndServicesAtThisLocation => 'Temukan restoran, toko, dan layanan di lokasi ini';

  @override
  String get openInGoogleMaps => 'Buka di Google Maps';

  @override
  String get viewInNativeGoogleMaps => 'Lihat lokasi ini di aplikasi Google Maps asli';

  @override
  String get getDirectionsTitle => 'Dapatkan Petunjuk Arah';

  @override
  String get navigateToThisLocation => 'Navigasi ke lokasi ini';

  @override
  String get couldNotOpenGoogleMaps => 'Tidak dapat membuka Google Maps';

  @override
  String get couldNotOpenDirections => 'Tidak dapat membuka petunjuk arah';

  @override
  String mapTypeChanged(Object label) {
    return '🗺️ Jenis peta diubah ke $label';
  }

  @override
  String get whatWouldYouLikeToDo => 'Apa yang ingin Anda lakukan?';

  @override
  String get photos => 'Foto';

  @override
  String get walk => 'Jalan Kaki';

  @override
  String get transit => 'Transit';

  @override
  String get drive => 'Berkendara';

  @override
  String get go => 'Pergi';

  @override
  String get info => 'Info';

  @override
  String get street => 'Jalan';

  @override
  String get noPhotosAvailable => 'Tidak ada foto tersedia';

  @override
  String get mapsAndNavigation => 'Peta & Navigasi';

  @override
  String get waze => 'Waze';

  @override
  String get walking => 'Berjalan';

  @override
  String get cycling => 'Bersepeda';

  @override
  String get rideshare => 'Rideshare';

  @override
  String get locationAndContact => 'Lokasi & Kontak';

  @override
  String get hoursAndAvailability => 'Jam & Ketersediaan';

  @override
  String get servicesAndAmenities => 'Layanan & Fasilitas';

  @override
  String get openingHours => 'Jam Buka';

  @override
  String get aiSummary => 'Ringkasan AI';

  @override
  String get currentlyOpen => 'Saat Ini Buka';

  @override
  String get currentlyClosed => 'Saat Ini Tutup';

  @override
  String get tapToViewOpeningHours => 'Ketuk untuk melihat jam buka';

  @override
  String get facilityInformationNotAvailable => 'Informasi fasilitas tidak tersedia';

  @override
  String get reservable => 'Dapat Dipesan';

  @override
  String get bookAhead => 'Pesan di muka';

  @override
  String get aiGeneratedInsights => 'Wawasan yang Dihasilkan AI';

  @override
  String get reviewAnalysis => 'Analisis Ulasan';

  @override
  String get phone => 'Telepon';

  @override
  String get website => 'Situs Web';

  @override
  String get services => 'Layanan';

  @override
  String get amenities => 'Fasilitas';

  @override
  String get serviceInformationNotAvailable => 'Informasi layanan tidak tersedia';

  @override
  String get unableToLoadPhoto => 'Tidak dapat memuat foto';

  @override
  String get loadingPhotos => 'Memuat foto...';

  @override
  String get loadingPhoto => 'Memuat foto...';

  @override
  String get aboutHowdyAgent => 'Halo, saya HowAI Agent';

  @override
  String get aboutPocketCompanion => 'Teman AI saku Anda';

  @override
  String get aboutBio => 'Menyiarkan dari Houston, Texas - Saya adalah pecandu teknologi seumur hidup dengan obsesi yang hampir tidak sehat terhadap AI.\n\nSetelah terlalu banyak begadang tenggelam dalam kode, saya mulai bertanya-tanya apa yang bisa saya tinggalkan... sesuatu yang akan membuktikan bahwa saya pernah ada. Jawabannya? Mengkloning suara dan kepribadian saya, dan menyimpan kembar digital saya dalam aplikasi yang bisa hidup di internet selamanya.\n\nSejak itu, HowAI telah merencanakan perjalanan darat, membawa teman-teman ke kedai kopi tersembunyi, dan bahkan menerjemahkan menu restoran secara langsung selama petualangan di luar negeri.';

  @override
  String get aboutIdeasInvite => 'Saya punya banyak ide dan akan terus membuatnya lebih baik. Jika Anda menikmati aplikasinya, menemui masalah, atau punya ide keren, hubungi saya di ';

  @override
  String get aboutLetsMakeBetter => 'sini';

  @override
  String get aboutBotsEnjoyRide => ' — mari buat kembar digital saya lebih baik bersama-sama!\n\nBot mungkin akan menguasai dunia suatu hari nanti, tapi sampai saat itu tiba, mari nikmati perjalanannya. 🚀';

  @override
  String get aboutFriendlyDev => '— Pengembang ramah Anda';

  @override
  String get aboutBuiltWith => 'Dibuat dengan Flutter + kopi + rasa ingin tahu tentang AI';

  @override
  String get viewThisLocationInTheNativeGoogleMapsApp => 'Lihat lokasi ini di aplikasi Google Maps asli';

  @override
  String get featureSmartChatTitle => 'Obrolan Cerdas';

  @override
  String get featureSmartChatText => 'Mulai mengobrol';

  @override
  String get featureSmartChatInput => 'Hai! Saya ingin mengobrol tentang ';

  @override
  String get featurePlacesExplorerTitle => 'Penjelajah Tempat';

  @override
  String get featurePlacesExplorerDesc => 'Temukan restoran, atraksi & layanan di sekitar';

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
  String get featurePhotoToPdfTitle => 'Foto ke PDF';

  @override
  String get featurePhotoToPdfDesc => 'Konversi foto ke dokumen PDF terorganisir';

  @override
  String get featurePhotoToPdfText => 'Konversi foto ke PDF';

  @override
  String get featurePhotoToPdfInput => 'Konversi foto ke PDF';

  @override
  String get featurePresentationMakerTitle => 'Pembuat Presentasi';

  @override
  String get featurePresentationMakerDesc => 'Buat presentasi PowerPoint profesional';

  @override
  String get featurePresentationMakerText => 'Hasilkan presentasi';

  @override
  String get featurePresentationMakerInput => 'Tolong buat presentasi PowerPoint tentang ';

  @override
  String get featureAiTranslationTitle => 'Terjemahan';

  @override
  String get featureAiTranslationDesc => 'Terjemahkan teks dan gambar secara instan';

  @override
  String get featureAiTranslationText => 'Terjemahkan teks & foto';

  @override
  String get featureAiTranslationInput => 'Terjemahkan teks ini ke bahasa Inggris: ';

  @override
  String get featureMessageFineTuningTitle => 'Penyempurnaan Pesan';

  @override
  String get featureMessageFineTuningDesc => 'Tingkatkan tata bahasa, nada, dan kejelasan';

  @override
  String get featureMessageFineTuningText => 'Tingkatkan pesan saya';

  @override
  String get featureMessageFineTuningInput => 'Tolong tingkatkan pesan ini untuk kejelasan dan tata bahasa yang lebih baik: ';

  @override
  String get featureProfessionalWritingTitle => 'Penulisan Profesional';

  @override
  String get featureProfessionalWritingText => 'Tulis konten profesional';

  @override
  String get featureProfessionalWritingInput => 'Tulis email/laporan/proposal profesional tentang ';

  @override
  String get featureSmartSummarizationTitle => 'Ringkasan Cerdas';

  @override
  String get featureSmartSummarizationText => 'Ringkas informasi';

  @override
  String get featureSmartSummarizationInput => 'Ringkas informasi ini: ';

  @override
  String get featureSmartPlanningTitle => 'Perencanaan Cerdas';

  @override
  String get featureSmartPlanningText => 'Bantu dengan perencanaan';

  @override
  String get featureSmartPlanningInput => 'Bantu saya merencanakan ';

  @override
  String get featureEntertainmentGuideTitle => 'Panduan Hiburan';

  @override
  String get featureEntertainmentGuideText => 'Dapatkan rekomendasi';

  @override
  String get featureEntertainmentGuideInput => 'Rekomendasikan film/buku/musik tentang ';

  @override
  String get proBadge => 'PRO';

  @override
  String get localRecommendationDetected => 'Saya mendeteksi Anda mencari rekomendasi lokal!';

  @override
  String get premiumFeaturesInclude => '✨ Fitur premium termasuk:';

  @override
  String get premiumLocationFeaturesList => '• Deteksi kueri lokasi cerdas\n• Hasil pencarian lokal real-time\n• Integrasi peta dengan petunjuk arah\n• Foto, peringkat, dan ulasan\n• Jam buka dan info kontak';

  @override
  String pdfLimitReached(Object limit) {
    return 'Anda telah menggunakan semua $limit pembuatan PDF seumur hidup.';
  }

  @override
  String get upgradeToPremiumFor => '✨ Upgrade ke Premium untuk:';

  @override
  String get pdfPremiumFeaturesList => '• Pembuatan PDF tak terbatas\n• Dokumen berkualitas profesional\n• Tanpa masa tunggu\n• Semua fitur premium';

  @override
  String docAnalysisLimitReached(Object limit) {
    return 'Anda telah menggunakan semua $limit analisis dokumen seumur hidup.';
  }

  @override
  String get docAnalysisPremiumFeaturesList => '• Analisis dokumen tak terbatas\n• Pemrosesan file canggih\n• Dukungan PDF, Word, Excel\n• Semua fitur premium';

  @override
  String placesLimitReached(Object limit) {
    return 'Anda telah menggunakan semua $limit pencarian tempat seumur hidup.';
  }

  @override
  String get placesPremiumFeaturesList => '• Eksplorasi tempat tak terbatas\n• Pencarian lokasi canggih\n• Info bisnis real-time\n• Semua fitur premium';

  @override
  String get pptxPremiumDesc => 'Buat presentasi PowerPoint profesional dengan bantuan AI. Fitur ini hanya tersedia untuk pelanggan Premium.';

  @override
  String get premiumBenefits => '✨ Manfaat Premium:';

  @override
  String get pptxPremiumBenefitsList => '• Buat presentasi PPTX profesional\n• Pembuatan presentasi tak terbatas\n• Tema dan tata letak kustom\n• Semua fitur AI premium terbuka';

  @override
  String get aiImageGenerationTitle => 'Pembuatan Gambar AI';

  @override
  String get aiImageGenerationSubtitle => 'Deskripsikan apa yang ingin Anda buat';

  @override
  String get tipsTitle => '💡 Tips:';

  @override
  String get aiImageTips => '• Gaya: realistis, kartun, seni digital\n• Detail pencahayaan & suasana\n• Warna & komposisi';

  @override
  String get aiImagePremiumTitle => 'Pembuatan Gambar AI - Fitur Premium';

  @override
  String get aiImagePremiumDesc => 'Buat karya seni dan gambar yang memukau dari imajinasi Anda. Fitur ini tersedia untuk pelanggan Premium.';

  @override
  String get aiPersonality => 'Kepribadian AI';

  @override
  String get resetToDefault => 'Reset ke Default';

  @override
  String get resetToDefaultConfirm => 'Apakah Anda yakin ingin mereset ke pengaturan kepribadian AI default? Ini akan menimpa semua pengaturan kustom.';

  @override
  String get aiPersonalitySettingsSaved => 'Pengaturan kepribadian AI disimpan';

  @override
  String get saveFailedTryAgain => 'Gagal menyimpan, silakan coba lagi';

  @override
  String errorSaving(String error) {
    return 'Kesalahan menyimpan: $error';
  }

  @override
  String get resetToDefaultSettings => 'Reset ke pengaturan default';

  @override
  String resetFailed(String error) {
    return 'Reset gagal: $error';
  }

  @override
  String get aiAvatarUpdatedSaved => 'Avatar AI diperbarui dan disimpan!';

  @override
  String get failedUpdateAiAvatar => 'Gagal memperbarui avatar AI. Silakan coba lagi.';

  @override
  String get friendly => 'Ramah';

  @override
  String get professional => 'Profesional';

  @override
  String get witty => 'Cerdas';

  @override
  String get caring => 'Peduli';

  @override
  String get energetic => 'Energik';

  @override
  String get serious => 'Serius';

  @override
  String get light => 'Ringan';

  @override
  String get dry => 'Kering';

  @override
  String get heavy => 'Berat';

  @override
  String get casual => 'Santai';

  @override
  String get formal => 'Formal';

  @override
  String get techSavvy => 'Melek teknologi';

  @override
  String get supportive => 'Mendukung';

  @override
  String get concise => 'Ringkas';

  @override
  String get detailed => 'Detail';

  @override
  String get generalKnowledge => 'Pengetahuan Umum';

  @override
  String get technology => 'Teknologi';

  @override
  String get business => 'Bisnis';

  @override
  String get creative => 'Kreatif';

  @override
  String get academic => 'Akademis';

  @override
  String get done => 'Selesai';

  @override
  String get previewTextSize => 'Pratinjau ukuran teks';

  @override
  String get adjustSliderTextSize => 'Sesuaikan slider di bawah untuk mengubah ukuran teks';

  @override
  String get textSizeChangeNote => 'Gunakan penggeser untuk melihat pratinjau teks di HowAI.';

  @override
  String get resetToDefaultButton => 'Reset ke Default';

  @override
  String get defaultFontSize => 'Default';

  @override
  String get editProfile => 'Edit Profil';

  @override
  String get save => 'Simpan';

  @override
  String get tapToChangePhoto => 'Ketuk untuk mengubah foto';

  @override
  String get displayName => 'Nama Tampilan';

  @override
  String get enterYourName => 'Masukkan nama Anda';

  @override
  String get avatarUpdatedSaved => 'Avatar diperbarui dan disimpan!';

  @override
  String get failedUpdateAvatar => 'Gagal memperbarui avatar. Silakan coba lagi.';

  @override
  String get premiumBadge => 'PREMIUM';

  @override
  String get howAiUnderstandsYou => 'Bagaimana AI memahami Anda';

  @override
  String get unlockPersonalizedAiAnalysis => 'Buka analisis AI yang dipersonalisasi';

  @override
  String get chatMoreToHelpAi => 'Lebih banyak mengobrol untuk membantu AI memahami preferensi Anda';

  @override
  String get friendlyDirectAnalytical => 'Ramah, langsung, analitis...';

  @override
  String get interests => 'Minat';

  @override
  String get technologyProductivityAi => 'Teknologi, produktivitas, AI...';

  @override
  String get personality => 'Kepribadian';

  @override
  String get curiousDetailOriented => 'Penasaran, berorientasi detail...';

  @override
  String get expertise => 'Keahlian';

  @override
  String get intermediateToAdvanced => 'Menengah hingga lanjutan...';

  @override
  String get unlockAiInsights => 'Buka Wawasan AI';

  @override
  String get upgradeToPremium => 'Upgrade ke Premium';

  @override
  String get profileAndAbout => 'Profil & Tentang';

  @override
  String get about => 'Tentang';

  @override
  String get aboutHowAi => 'Tentang HowAI';

  @override
  String get learnStoryBehindApp => 'Pelajari cerita di balik aplikasi';

  @override
  String get user => 'Pengguna';

  @override
  String get howAiAgent => 'HowAI Agent';

  @override
  String get resetUsageStatistics => 'Reset Statistik Penggunaan';

  @override
  String get failedResetUsageStatistics => 'Gagal mereset statistik penggunaan';

  @override
  String get debugReviewThreshold => 'Debug: Batas Ulasan';

  @override
  String currentAiMessages(int count) {
    return 'Pesan AI saat ini: $count';
  }

  @override
  String currentThreshold(int count) {
    return 'Batas saat ini: $count';
  }

  @override
  String get setNewThreshold => 'Atur batas baru (1-20):';

  @override
  String get enterThreshold => 'Masukkan batas (1-20)';

  @override
  String get enterValidNumber => 'Masukkan angka valid antara 1 dan 20';

  @override
  String get set => 'Atur';

  @override
  String get streetViewUrlCopied => 'URL Street View disalin!';

  @override
  String get couldNotOpenStreetView => 'Tidak dapat membuka Street View';

  @override
  String get premiumAccount => 'Akun Premium';

  @override
  String get freeAccount => 'Akun Gratis';

  @override
  String get unlimitedAccessAllFeatures => 'Akses tak terbatas ke semua fitur';

  @override
  String get weeklyUsageLimitsApply => 'Batas penggunaan mingguan berlaku';

  @override
  String get featureAccess => 'Akses Fitur';

  @override
  String get weeklyUsage => 'Penggunaan Mingguan';

  @override
  String get pdfGeneration => 'Pembuatan PDF';

  @override
  String get placesExplorer => 'Penjelajah Tempat';

  @override
  String get presentationMaker => 'Pembuat Presentasi';

  @override
  String get sharesDocumentAnalysisQuota => 'Berbagi kuota Analisis Dokumen';

  @override
  String get usageReset => 'Reset Penggunaan';

  @override
  String get weeklyResetSchedule => 'Jadwal Reset Mingguan';

  @override
  String get usageWillResetSoon => 'Penggunaan akan segera direset';

  @override
  String get resetsTomorrow => 'Reset besok';

  @override
  String get voiceResponse => 'Respons Suara';

  @override
  String get automaticallyPlayAiResponses => 'Putar otomatis respons AI dengan suara';

  @override
  String get systemVoice => 'Suara Sistem';

  @override
  String get selectedVoice => 'Suara Terpilih';

  @override
  String get unknownVoice => 'Tidak diketahui';

  @override
  String get voiceSpeed => 'Kecepatan Suara';

  @override
  String get elevenLabsAiVoices => 'Suara AI ElevenLabs';

  @override
  String get premiumRequired => 'Premium Diperlukan';

  @override
  String get upgrade => 'Upgrade';

  @override
  String get premiumFeature => 'Fitur Premium';

  @override
  String get upgradeToPremiumVoice => 'Upgrade ke Premium';

  @override
  String get enterCityOrAddress => 'Masukkan kota atau alamat';

  @override
  String get tokyoParisExample => 'mis., \"Tokyo\", \"Paris\", \"Jl. Sudirman 123\"';

  @override
  String get optionalBestPizza => 'Opsional: mis., \"pizza terbaik\", \"hotel mewah\"';

  @override
  String get futuristicCityExample => 'mis., Kota futuristik saat matahari terbenam dengan mobil terbang';

  @override
  String searchFailed(String error) {
    return 'Pencarian gagal: $error';
  }

  @override
  String get aiAvatarNameHint => 'mis. Alex, Agen, Pembantu, dll.';

  @override
  String errorSavingAi(Object error) {
    return 'Kesalahan menyimpan: $error';
  }

  @override
  String resetFailedAi(Object error) {
    return 'Reset gagal: $error';
  }

  @override
  String get aiAvatarUpdated => 'Avatar AI diperbarui dan disimpan!';

  @override
  String get failedUpdateAiAvatarMsg => 'Gagal memperbarui avatar AI. Silakan coba lagi.';

  @override
  String get saveButton => 'Simpan';

  @override
  String get resetToDefaultTooltip => 'Reset ke Default';

  @override
  String get featureShowcaseToolsModeTitle => '🔧 Mode Alat';

  @override
  String get featureShowcaseToolsModeDesc => 'Beralih antara mode Obrolan untuk percakapan dan mode Alat untuk tindakan cepat seperti pembuatan gambar, pembuatan PDF, dan lainnya!';

  @override
  String get featureShowcaseQuickActionsTitle => '⚡ Tindakan Cepat';

  @override
  String get featureShowcaseQuickActionsDesc => 'Ketuk di sini untuk mengakses alat cepat seperti pembuatan gambar, pembuatan PDF, terjemahan, presentasi, dan penemuan lokasi.';

  @override
  String get featureShowcaseWebSearchTitle => '🌐 Pencarian Web Real-time';

  @override
  String get featureShowcaseWebSearchDesc => 'Dapatkan informasi terkini dari internet! Sempurna untuk berita terkini, harga saham, dan data langsung.';

  @override
  String get featureShowcaseDeepResearchTitle => '🧠 Mode Riset Mendalam';

  @override
  String get featureShowcaseDeepResearchDesc => 'Akses model penalaran paling canggih kami untuk analisis kompleks dan pemecahan masalah menyeluruh.';

  @override
  String get featureShowcaseDrawerButtonTitle => '📋 Percakapan & Pengaturan';

  @override
  String get featureShowcaseDrawerButtonDesc => 'Ketuk di sini untuk membuka panel samping di mana Anda dapat melihat semua percakapan, mencarinya, dan mengakses pengaturan Anda.';

  @override
  String get placesExplorerTitle => 'Penjelajah Tempat';

  @override
  String get placesExplorerDesc => 'Temukan restoran, atraksi & layanan di mana saja dengan wawasan AI';

  @override
  String get documentAnalysisTitle => 'Analisis Dokumen';

  @override
  String get webSearchUpgradeTitle => 'Upgrade Pencarian Web';

  @override
  String get webSearchUpgradeDesc => 'Fitur ini memerlukan langganan premium. Silakan upgrade untuk menggunakan fitur ini.';

  @override
  String get deepResearchUpgradeTitle => 'Mode Riset Mendalam';

  @override
  String get deepResearchUpgradeDesc => 'Mode Riset Mendalam menggunakan gpt-5.2 dengan upaya penalaran tinggi untuk analisis dan wawasan yang lebih menyeluruh. Fitur premium ini menyediakan penjelasan komprehensif, berbagai perspektif, dan penalaran logis yang lebih dalam.\n\nUpgrade untuk mengakses kemampuan AI yang ditingkatkan!';

  @override
  String get hideKeyboard => 'Sembunyikan papan ketik';

  @override
  String get knowledgeHubTitle => 'Pusat Pengetahuan';

  @override
  String get knowledgeHubPremiumDialogTitle => 'Pusat Pengetahuan (Premium)';

  @override
  String get knowledgeHubPremiumDialogMessage => 'Knowledge Hub membantu HowAI mengingat preferensi pribadi Anda, fakta, dan tujuan di seluruh percakapan.\n\nTingkatkan ke Premium untuk menggunakan fitur ini.';

  @override
  String get knowledgeHubReturn => 'Kembali';

  @override
  String get knowledgeHubGoToSubscription => 'Buka Berlangganan';

  @override
  String get knowledgeHubNewMemoryTitle => 'Memori Baru';

  @override
  String get knowledgeHubEditMemoryTitle => 'Sunting Memori';

  @override
  String get knowledgeHubDeleteDialogTitle => 'Hapus Memori';

  @override
  String get knowledgeHubDeleteDialogMessage => 'Hapus item memori ini? Hal ini tidak dapat dibatalkan.';

  @override
  String get knowledgeHubUseRecentChatMessage => 'Gunakan Pesan Obrolan Terbaru';

  @override
  String get knowledgeHubAttachDocument => 'Lampirkan Dokumen';

  @override
  String get knowledgeHubAttachingDocument => 'Melampirkan dokumen...';

  @override
  String get knowledgeHubAttachedSources => 'Sumber terlampir';

  @override
  String get knowledgeHubFieldTitle => 'Judul';

  @override
  String get knowledgeHubFieldShortTitleHint => 'Judul memori pendek';

  @override
  String get knowledgeHubFieldContent => 'Isi';

  @override
  String get knowledgeHubFieldRememberContentHint => 'Apa yang harus diingat HowAI?';

  @override
  String get knowledgeHubDocumentTextHidden => 'Teks dokumen tetap tersembunyi di sini. HowAI akan menggunakan konten dokumen yang diekstraksi dalam konteks memori.';

  @override
  String get knowledgeHubFieldType => 'Jenis';

  @override
  String get knowledgeHubFieldTags => 'Tag';

  @override
  String get knowledgeHubFieldTagsOptional => 'Tag (opsional)';

  @override
  String get knowledgeHubFieldTagsHint => 'koma, dipisahkan, tag';

  @override
  String get knowledgeHubPinned => 'Disematkan';

  @override
  String get knowledgeHubPinnedOnly => 'Hanya dipasangi pin';

  @override
  String get knowledgeHubUseInContext => 'Gunakan dalam konteks AI';

  @override
  String get knowledgeHubAllTypes => 'Semua tipe';

  @override
  String get knowledgeHubApply => 'Menerapkan';

  @override
  String get knowledgeHubEdit => 'Sunting';

  @override
  String get knowledgeHubPin => 'Sematkan';

  @override
  String get knowledgeHubUnpin => 'Membuka peniti';

  @override
  String get knowledgeHubDisableInContext => 'Nonaktifkan dalam konteks';

  @override
  String get knowledgeHubEnableInContext => 'Aktifkan dalam konteks';

  @override
  String get knowledgeHubFiltersTitle => 'Filter';

  @override
  String get knowledgeHubFiltersTooltip => 'Filter';

  @override
  String get knowledgeHubSearchHint => 'Cari memori';

  @override
  String get knowledgeHubNoMatches => 'Tidak ada item memori yang cocok dengan filter Anda.';

  @override
  String get knowledgeHubModeFromChat => 'Dari Obrolan';

  @override
  String get knowledgeHubModeFromChatDesc => 'Simpan pesan terbaru sebagai memori';

  @override
  String get knowledgeHubModeTypeManually => 'Ketik Secara Manual';

  @override
  String get knowledgeHubModeTypeManuallyDesc => 'Tulis entri memori khusus';

  @override
  String get knowledgeHubModeFromDocument => 'Dari Dokumen';

  @override
  String get knowledgeHubModeFromDocumentDesc => 'Lampirkan file dan simpan pengetahuan yang diekstraksi';

  @override
  String get knowledgeHubSelectMessageToLink => 'Pilih pesan untuk ditautkan';

  @override
  String get knowledgeHubSpeakerYou => 'Anda';

  @override
  String get knowledgeHubSpeakerHowAi => 'Bagaimana AI';

  @override
  String get knowledgeHubMemoryTypePreference => 'Preferensi';

  @override
  String get knowledgeHubMemoryTypeFact => 'Fakta';

  @override
  String get knowledgeHubMemoryTypeGoal => 'Sasaran';

  @override
  String get knowledgeHubMemoryTypeConstraint => 'Kendala';

  @override
  String get knowledgeHubMemoryTypeOther => 'Lainnya';

  @override
  String get knowledgeHubSourceStatusProcessing => 'Pengolahan';

  @override
  String get knowledgeHubSourceStatusReady => 'Siap';

  @override
  String get knowledgeHubSourceStatusFailed => 'Gagal';

  @override
  String get knowledgeHubDefaultSavedMemoryTitle => 'Memori Tersimpan';

  @override
  String get knowledgeHubDefaultDocumentMemoryTitle => 'Memori Dokumen';

  @override
  String get knowledgeHubPremiumBlockedTitle => 'Pusat Pengetahuan adalah fitur Premium';

  @override
  String get knowledgeHubPremiumBlockedDesc => 'Simpan detail penting satu kali, dan HowAI akan mengingatnya dalam obrolan berikutnya sehingga Anda tidak perlu mengulanginya lagi.';

  @override
  String get knowledgeHubFeatureCaptureTitle => 'Tangkap apa yang penting';

  @override
  String get knowledgeHubFeatureCaptureDesc => 'Simpan preferensi, sasaran, dan batasan langsung dari pesan.';

  @override
  String get knowledgeHubFeatureRepliesTitle => 'Dapatkan balasan yang lebih cerdas';

  @override
  String get knowledgeHubFeatureRepliesDesc => 'Memori yang relevan digunakan dalam konteks sehingga tanggapan terasa lebih pribadi dan konsisten.';

  @override
  String get knowledgeHubFeatureControlTitle => 'Kontrol ingatan Anda';

  @override
  String get knowledgeHubFeatureControlDesc => 'Edit, sematkan, nonaktifkan, atau hapus item kapan saja dari satu tempat.';

  @override
  String get knowledgeHubSettingsTitle => 'Memori & personalisasi';

  @override
  String get knowledgeHubSettingsDescription => 'Pilih kapan HowAI boleh menggunakan atau mempelajari detail jangka panjang. Rahasia dan detail sensitif tidak disimpan secara otomatis.';

  @override
  String get knowledgeHubPersonalization => 'Gunakan memori dalam respons';

  @override
  String get knowledgeHubPersonalizationDesc => 'Gunakan item Pusat Pengetahuan aktif untuk mempersonalisasi chat dan suara.';

  @override
  String get knowledgeHubLearnChats => 'Belajar dari chat yang lebih panjang';

  @override
  String get knowledgeHubLearnChatsDesc => 'Tinjau detail berguna yang dinyatakan pengguna setelah percakapan bermakna.';

  @override
  String get knowledgeHubLearnVoice => 'Belajar setelah panggilan suara';

  @override
  String get knowledgeHubLearnVoiceDesc => 'Tinjau panggilan dengan sedikitnya lima giliran pengguna untuk menemukan detail jangka panjang.';

  @override
  String get knowledgeHubSettingsSave => 'Simpan pengaturan';

  @override
  String get knowledgeHubSettingsSaved => 'Pengaturan memori disimpan.';

  @override
  String knowledgeHubSuggestedTitle(int count) {
    return 'Memori yang disarankan ($count)';
  }

  @override
  String get knowledgeHubSuggestedDescription => 'Tinjau detail yang disimpulkan HowAI sebelum digunakan.';

  @override
  String get knowledgeHubSuggestionAdd => 'Tambah';

  @override
  String get knowledgeHubSuggestionDismiss => 'Abaikan';

  @override
  String get knowledgeHubSuggestionReviewFailed => 'Memori yang disarankan tidak dapat diperbarui.';

  @override
  String get knowledgeHubUpgradeToPremium => 'Tingkatkan ke Premium';

  @override
  String get knowledgeHubWhatIsTitle => 'Apa itu Pusat Pengetahuan?';

  @override
  String get knowledgeHubWhatIsDesc => 'Ruang memori pribadi tempat Anda menyimpan detail penting satu kali, sehingga HowAI dapat menggunakannya dalam balasan mendatang.';

  @override
  String get knowledgeHubHowToStartTitle => 'Bagaimana memulainya';

  @override
  String get knowledgeHubStep1 => 'Ketuk Memori Baru atau gunakan Simpan dari pesan obrolan apa pun.';

  @override
  String get knowledgeHubStep2 => 'Pilih jenis (Preferensi, Sasaran, Fakta, Kendala).';

  @override
  String get knowledgeHubStep3 => 'Tambahkan tag agar memori lebih mudah dicocokkan nanti.';

  @override
  String get knowledgeHubStep4 => 'Sematkan kenangan penting untuk memprioritaskannya dalam konteks.';

  @override
  String get knowledgeHubExampleTitle => 'Contoh kenangan';

  @override
  String get knowledgeHubExamplePreferenceContent => 'Buat ringkasan saya singkat dan ringkas.';

  @override
  String get knowledgeHubExampleGoalContent => 'Saya sedang mempersiapkan wawancara manajer produk.';

  @override
  String get knowledgeHubExampleConstraintContent => 'Jangan sertakan jalur file lokal dalam keluaran yang diterjemahkan.';

  @override
  String get knowledgeHubSnackDuplicateMemory => 'Memori serupa sudah ada.';

  @override
  String get knowledgeHubSnackCreateFailed => 'Gagal membuat memori.';

  @override
  String get knowledgeHubSnackUpdateFailed => 'Gagal memperbarui memori.';

  @override
  String get knowledgeHubSnackPinUpdateFailed => 'Gagal memperbarui status pin.';

  @override
  String get knowledgeHubSnackActiveUpdateFailed => 'Gagal memperbarui status aktif.';

  @override
  String get knowledgeHubSnackDeleteFailed => 'Gagal menghapus memori.';

  @override
  String get knowledgeHubSnackLinkedTrimmed => 'Pesan tertaut dipangkas agar sesuai dengan panjang memori.';

  @override
  String get knowledgeHubSnackAttachExtractFailed => 'Gagal melampirkan dan mengekstrak dokumen.';

  @override
  String get knowledgeHubSnackAddTextOrAttach => 'Tambahkan teks atau lampirkan dokumen yang dapat dibaca sebelum disimpan.';

  @override
  String get knowledgeHubNoRecentMessages => 'Tidak ada pesan terbaru yang ditemukan.';

  @override
  String get knowledgeHubSnackNothingToSave => 'Tidak ada yang bisa diselamatkan dari pesan ini.';

  @override
  String get knowledgeHubSnackSaved => 'Disimpan ke Pusat Pengetahuan.';

  @override
  String get knowledgeHubSnackAlreadyExists => 'Memori ini sudah ada di Pusat Pengetahuan Anda.';

  @override
  String get knowledgeHubSnackSaveFailed => 'Gagal menyimpan memori. Silakan coba lagi.';

  @override
  String get knowledgeHubSnackTitleContentRequired => 'Judul dan konten diperlukan.';

  @override
  String get knowledgeHubSaveDialogTitle => 'Simpan ke Pusat Pengetahuan';

  @override
  String get knowledgeHubUpgradeLimitMessage => 'Pusat Pengetahuan adalah fitur Premium. Tingkatkan versi untuk menyimpan dan menggunakan kembali kenangan pribadi di seluruh percakapan.';

  @override
  String get knowledgeHubUpgradeBenefit1 => 'Simpan memori pribadi dari pesan obrolan';

  @override
  String get knowledgeHubUpgradeBenefit2 => 'Gunakan konteks memori tersimpan dalam respons AI';

  @override
  String get knowledgeHubUpgradeBenefit3 => 'Kelola dan atur pusat pengetahuan Anda';

  @override
  String get knowledgeHubMoreActions => 'Lagi';

  @override
  String get knowledgeHubAddToMemory => 'Tambahkan ke Memori';

  @override
  String get knowledgeHubAddToMemoryDesc => 'Simpan langsung dari pesan ini';

  @override
  String get knowledgeHubReviewAndSave => 'Tinjau & Simpan';

  @override
  String get knowledgeHubReviewAndSaveDesc => 'Edit judul, konten, jenis, dan tag';

  @override
  String get knowledgeHubQuickTranslate => 'Terjemahan cepat';

  @override
  String get knowledgeHubRecentTargets => 'Target terkini';

  @override
  String get knowledgeHubChooseLanguage => 'Pilih bahasa';

  @override
  String get knowledgeHubTranslateToAnotherLanguage => 'Terjemahkan ke bahasa lain';

  @override
  String knowledgeHubTranslateTo(String language) {
    return 'Terjemahkan ke $language';
  }

  @override
  String get leaveReview => 'Tinggalkan Ulasan';

  @override
  String get voiceSamplePreviewText => 'Halo, ini adalah contoh pratinjau suara dari HowAI.';

  @override
  String get voiceSampleGenerateFailed => 'Tidak dapat membuat sampel audio.';

  @override
  String get voiceSampleUnavailable => 'Sampel suara tidak tersedia. Silakan periksa pengaturan ElevenLabs.';

  @override
  String get voiceSamplePlayFailed => 'Tidak dapat memutar sampel suara.';

  @override
  String get voicePlaybackHowItWorksTitle => 'Cara kerja pemutaran suara';

  @override
  String get voicePlaybackHowItWorksFree => 'Gratis: gunakan suara perangkat Anda untuk memutar pesan.';

  @override
  String get voicePlaybackHowItWorksPremium => 'Premium: beralih ke suara ElevenLabs untuk suara yang lebih alami.';

  @override
  String get voicePlaybackHowItWorksTrySample => 'Gunakan tombol putar sampel untuk menguji suara sebelum memilih.';

  @override
  String get voicePlaybackHowItWorksSpeedNote => 'Kecepatan suara sistem dan kecepatan ElevenLabs dikonfigurasi secara terpisah.';

  @override
  String get voiceFreeSystemTitle => 'Suara Sistem Gratis';

  @override
  String get voiceDeviceTtsTitle => 'Perangkat Text-to-Speech';

  @override
  String get voiceDeviceTtsDescription => 'Suara gratis yang membaca respons AI dengan mesin perangkat Anda.';

  @override
  String get voiceStopSample => 'Hentikan sampel';

  @override
  String get voicePlaySample => 'Mainkan sampel';

  @override
  String get voiceLoadingVoices => 'Memuat suara yang tersedia...';

  @override
  String voiceSystemSpeed(String speed) {
    return 'Kecepatan suara sistem (${speed}x)';
  }

  @override
  String get voiceSystemSpeedDescription => 'Digunakan untuk pemutaran text-to-speech perangkat gratis.';

  @override
  String get voiceSpeedMinSystem => '0,5x';

  @override
  String get voiceSpeedMaxSystem => '1,2x';

  @override
  String get voicePremiumElevenLabsTitle => 'Suara ElevenLabs Premium';

  @override
  String get voicePremiumElevenLabsDesc => 'Suara AI berkualitas studio dengan nada lebih kaya dan jernih.';

  @override
  String get voicePremiumEngineTitle => 'Mesin pemutaran premium';

  @override
  String get voiceSystemTts => 'Sistem TTS';

  @override
  String get voiceElevenLabs => 'SebelasLabs';

  @override
  String voiceElevenLabsSpeed(String speed) {
    return 'Kecepatan ElevenLabs (${speed}x)';
  }

  @override
  String get voiceSpeedMinElevenLabs => '0,8x';

  @override
  String get voiceSpeedMaxElevenLabs => '1,5x';

  @override
  String get voicePremiumUpgradeDescription => 'Tingkatkan ke Premium untuk membuka suara alami ElevenLabs dan pratinjau suara.';

  @override
  String get account => 'Akun';

  @override
  String get signedIn => 'Masuk';

  @override
  String get signIn => 'Masuk';

  @override
  String get signUp => 'Daftar';

  @override
  String get signInToHowAI => 'Masuk ke HowAI';

  @override
  String get signUpToHowAI => 'Daftar ke HowAI';

  @override
  String get continueWithGoogle => 'Lanjutkan dengan Google';

  @override
  String get continueWithApple => 'Lanjutkan dengan Apple';

  @override
  String get orContinueWithEmail => 'Atau lanjutkan dengan email';

  @override
  String get emailAddress => 'Alamat email';

  @override
  String get emailPlaceholder => 'you@example.com';

  @override
  String get password => 'Kata sandi';

  @override
  String get pleaseEnterYourEmail => 'Silakan masukkan email Anda';

  @override
  String get pleaseEnterValidEmail => 'Silakan masukkan email yang valid';

  @override
  String get pleaseEnterYourPassword => 'Silakan masukkan kata sandi Anda';

  @override
  String get passwordMustBeAtLeast6Characters => 'Kata sandi harus minimal 6 karakter';

  @override
  String get alreadyHaveAnAccountSignIn => 'Sudah punya akun? Masuk';

  @override
  String get dontHaveAnAccountSignUp => 'Belum punya akun? Daftar';

  @override
  String get continueWithoutAccount => 'Lanjutkan tanpa akun';

  @override
  String get yourDataWillOnlyBeStoredLocallyOnThisDevice => 'Data Anda hanya akan disimpan secara lokal di perangkat ini';

  @override
  String get syncYourDataAcrossDevices => 'Sinkronkan data Anda di berbagai perangkat';

  @override
  String get userProfile => 'Profil pengguna';

  @override
  String get defaultUserName => 'Pengguna';

  @override
  String get knowledgeHubManageSavedMemory => 'Kelola memori tersimpan';

  @override
  String get chatLandingTitle => 'Apa yang bisa saya bantu?';

  @override
  String get chatLandingSubtitle => 'Ketik, bicara, atau tunjukkan apa yang Anda lihat.';

  @override
  String get chatLandingTipCompact => 'Tip: Ketuk + untuk foto, file, PDF, dan alat gambar.';

  @override
  String get chatLandingTipFull => 'Tip: Ketuk + untuk menggunakan foto, file, pindai ke PDF, terjemahan, dan pembuatan gambar.';

  @override
  String get premiumBannerTitle1 => 'Buka potensi penuh Anda';

  @override
  String get premiumBannerSubtitle1 => 'Fitur premium menunggu Anda';

  @override
  String get premiumBannerTitle2 => 'Siap untuk kreativitas tanpa batas?';

  @override
  String get premiumBannerSubtitle2 => 'Hapus semua batasan dengan Premium';

  @override
  String get premiumBannerTitle3 => 'Tingkatkan pengalaman AI Anda';

  @override
  String get premiumBannerSubtitle3 => 'Premium membuka semuanya';

  @override
  String get premiumBannerTitle4 => 'Temukan fitur Premium';

  @override
  String get premiumBannerSubtitle4 => 'Akses tanpa batas ke AI canggih';

  @override
  String get premiumBannerTitle5 => 'Percepat alur kerja Anda';

  @override
  String get premiumBannerSubtitle5 => 'Premium membuat semuanya mungkin';

  @override
  String get voiceCallFeatureTitle => 'Suara & visi';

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
  String get voiceCallOneMinuteRemaining => 'Sisa 1 menit dalam panggilan ini';

  @override
  String get voiceCallSelectProfileFirst => 'Silakan pilih profil terlebih dahulu.';

  @override
  String get voiceCallMicrophoneDeniedPermanently => 'Akses mikrofon ditolak. Aktifkan di Pengaturan > Privasi > Mikrofon.';

  @override
  String get voiceCallMicrophoneRequired => 'Izin mikrofon diperlukan untuk panggilan suara.';

  @override
  String get voiceCallNotConfigured => 'Panggilan suara belum dikonfigurasi. Periksa pengaturan Anda.';

  @override
  String get voiceCallConnectionTimedOut => 'Waktu koneksi habis. Silakan coba lagi.';

  @override
  String get voiceCallConnectionFailed => 'Tidak dapat terhubung ke panggilan suara. Silakan coba lagi.';

  @override
  String get voiceCallConnectionIssue => 'Terjadi masalah koneksi selama panggilan suara. Silakan coba lagi.';

  @override
  String get voiceCallEndedTitle => 'Panggilan berakhir';

  @override
  String voiceCallSaveTranscriptPrompt(String duration) {
    return 'Panggilan Anda selama $duration telah direkam.\n\nSimpan transkrip sebagai percakapan baru?';
  }

  @override
  String get voiceCallDiscard => 'Buang';

  @override
  String get voiceCallSaveAndView => 'Simpan & lihat';

  @override
  String get voiceCallTranscriptSaveFailed => 'Gagal menyimpan transkrip. Silakan coba lagi.';

  @override
  String get voiceCallSavingTranscript => 'Menyimpan transkrip...';

  @override
  String get voiceCallMicMuted => 'Mikrofon dibisukan';

  @override
  String get voiceCallAiSpeaking => 'AI sedang berbicara...';

  @override
  String get voiceCallConnecting => 'Menghubungkan...';

  @override
  String get voiceCallTapToStart => 'Ketuk untuk mulai';

  @override
  String voiceCallElapsed(String time) {
    return 'Berjalan: $time';
  }

  @override
  String get voiceCallFreeTier => 'Paket Gratis';

  @override
  String get voiceCallCalling => 'Memanggil...';

  @override
  String get voiceCallConnected => 'Terhubung';

  @override
  String get voiceCallUnmute => 'Nyalakan mikrofon';

  @override
  String get voiceCallMute => 'Bisukan';

  @override
  String get voiceCallEndCall => 'Akhiri panggilan';

  @override
  String voiceCallConversationTitle(String time) {
    return 'Panggilan Suara - $time';
  }

  @override
  String get speakButtonLabel => 'Bicara';

  @override
  String get speakButtonTooltip => 'Mulai panggilan suara';

  @override
  String get back => 'Kembali';

  @override
  String get menu => 'Menu';

  @override
  String get voiceNoVoicesAvailable => 'Tidak ada suara yang tersedia di perangkat ini';

  @override
  String get memory => 'Memori';

  @override
  String get research => 'Riset';

  @override
  String get thinkingLevel => 'Tingkat pemikiran';

  @override
  String get thinkingAuto => 'Otomatis';

  @override
  String get thinkingFast => 'Cepat';

  @override
  String get thinkingBalanced => 'Seimbang';

  @override
  String get thinkingDeep => 'Mendalam';

  @override
  String get thinkingLevelNote => 'Tingkat yang lebih tinggi memerlukan waktu dan token penalaran lebih banyak.';

  @override
  String get deleteAccount => 'Hapus akun';

  @override
  String get deleteAccountTitle => 'Hapus akun Anda?';

  @override
  String get deleteAccountWarning => 'Semua data server yang terkait akun Anda dihapus permanen: percakapan, pesan, lampiran, memori, pengingat, dan automasi. Langganan toko tidak dibatalkan — batalkan di Google Play atau App Store untuk menghentikan penagihan.';

  @override
  String get deleteAccountConfirm => 'Hapus akun';

  @override
  String get deleteAccountFailed => 'Gagal menghapus akun. Silakan coba lagi.';

  @override
  String get exportMyData => 'Ekspor data saya';

  @override
  String get exportMyDataSuccess => 'Data diekspor.';

  @override
  String get exportMyDataFailed => 'Tidak dapat mengekspor data Anda. Silakan coba lagi.';

  @override
  String get restorePurchasesSuccess => 'Langganan Anda dipulihkan.';
}
