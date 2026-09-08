// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'HowAI';

  @override
  String get settings => 'Configuración';

  @override
  String get chat => 'Charlar';

  @override
  String get discover => 'Descubrir';

  @override
  String get send => 'Enviar';

  @override
  String get attachPhoto => 'Adjuntar foto';

  @override
  String get instructions => 'Instrucciones y Funciones';

  @override
  String get profile => 'Perfil';

  @override
  String get voiceSettings => 'Configuración de Voz';

  @override
  String get subscription => 'Suscripción';

  @override
  String get usageStatistics => 'Estadísticas de uso';

  @override
  String get usageStatisticsDesc => 'Ve tu uso semanal y límites';

  @override
  String get dataManagement => 'Gestión de Datos';

  @override
  String get clearChatHistory => 'Borrar Historial de Chat';

  @override
  String get cleanCachedFiles => 'Limpiar Archivos en Caché';

  @override
  String get updateProfile => 'Actualizar Perfil';

  @override
  String get edit => 'Editar';

  @override
  String get delete => 'Eliminar';

  @override
  String get selectAll => 'Seleccionar Todo';

  @override
  String get unselectAll => 'Deseleccionar Todo';

  @override
  String get translate => 'Traducir';

  @override
  String get drawerClearSearch => 'Borrar búsqueda';

  @override
  String drawerArchivedSection(Object count) {
    return 'Archivadas ($count)';
  }

  @override
  String get drawerConversationActionsTooltip => 'Acciones de la conversación';

  @override
  String get drawerPin => 'Fijar';

  @override
  String get drawerUnpin => 'Dejar de fijar';

  @override
  String get drawerRename => 'Renombrar';

  @override
  String get drawerArchive => 'Archivar';

  @override
  String get drawerRestore => 'Restaurar';

  @override
  String get drawerRenameTitle => 'Renombrar conversación';

  @override
  String get drawerDeleteTitle => '¿Eliminar conversación?';

  @override
  String drawerDeleteBody(Object name) {
    return '«$name» y sus mensajes se eliminarán permanentemente.';
  }

  @override
  String get drawerGroupToday => 'Hoy';

  @override
  String get drawerGroup7 => 'Últimos 7 días';

  @override
  String get drawerGroup30 => 'Últimos 30 días';

  @override
  String get drawerGroupOlder => 'Anteriores';

  @override
  String get drawerTierPro => 'Pro';

  @override
  String get drawerTierFree => 'Gratis';

  @override
  String get automationsTitle => 'Automatizaciones';

  @override
  String get refreshTooltip => 'Actualizar';

  @override
  String get actionsWaitingForReview => 'Pendiente de revisión';

  @override
  String get actionsUpcoming => 'Próximas';

  @override
  String get actionsPaused => 'Pausadas';

  @override
  String get actionsCompleted => 'Completadas';

  @override
  String automationNextRun(Object time) {
    return 'Próxima: $time';
  }

  @override
  String automationLastRun(Object time) {
    return 'Última programación: $time';
  }

  @override
  String get automationOptionsTooltip => 'Opciones de automatización';

  @override
  String get actionRunNow => 'Ejecutar ahora';

  @override
  String get actionSkipNext => 'Omitir la próxima';

  @override
  String get actionComplete => 'Completar';

  @override
  String get actionSnooze => 'Posponer…';

  @override
  String get actionDismissed => 'Acción descartada.';

  @override
  String get deliveryNoDevices => 'La notificación no se envió porque no había ningún dispositivo registrado.';

  @override
  String get deliveryFailed => 'La última notificación no se pudo enviar.';

  @override
  String snoozeSheetTitle(Object name) {
    return 'Posponer «$name»';
  }

  @override
  String get snoozeSheetHint => 'Aún confirmarás la hora exacta nueva.';

  @override
  String get snoozeTenMinutes => 'En 10 minutos';

  @override
  String get snoozeOneHour => 'En 1 hora';

  @override
  String get snoozeTonight => 'Esta noche';

  @override
  String get snoozeTomorrowMorning => 'Mañana por la mañana';

  @override
  String get noAutomationsTitle => 'Aún no hay automatizaciones';

  @override
  String get noAutomationsBody => 'Pide a HowAI un recordatorio o resumen y revísalo antes de activar nada.';

  @override
  String get createInChat => 'Crear en el Chat';

  @override
  String get createAnotherInChat => 'Crear otra en el Chat';

  @override
  String get backToChat => 'Volver al Chat';

  @override
  String get automationsBetaTitle => 'Automatizaciones en beta interna';

  @override
  String get automationsBetaBody => 'Inicia sesión con una cuenta de pruebas habilitada para crear y gestionar automatizaciones.';

  @override
  String get pushDisabledTitle => 'Las notificaciones están desactivadas';

  @override
  String get pushBannerTitle => 'Recibe alertas de automatizaciones en este dispositivo';

  @override
  String get pushBannerBody => 'Permite que HowAI te avise cuando una automatización esté lista.';

  @override
  String get enableAction => 'Activar';

  @override
  String get editMessage => 'Editar mensaje';

  @override
  String get copy => 'Copiar';

  @override
  String get share => 'Compartir';

  @override
  String get select => 'Seleccionar';

  @override
  String get cancel => 'Cancelar';

  @override
  String get confirm => 'Confirmar';

  @override
  String get ok => 'DE ACUERDO';

  @override
  String get holdToTalk => 'Mantén para Hablar';

  @override
  String get listening => 'Escuchando...';

  @override
  String get processing => 'Procesando...';

  @override
  String get couldNotAccessMic => 'No se pudo acceder al micrófono';

  @override
  String get cancelRecording => 'Cancelar Grabación';

  @override
  String get pressAndHoldToSpeak => 'Mantén presionado para hablar';

  @override
  String get releaseToCancel => 'Suelta para cancelar';

  @override
  String get swipeUpToCancel => '↑ Desliza hacia arriba para cancelar';

  @override
  String get copied => '¡Copiado!';

  @override
  String get translationFailed => 'La traducción falló.';

  @override
  String translatingTo(Object lang) {
    return 'Traduciendo a $lang...';
  }

  @override
  String get messageDeleted => 'Mensaje eliminado.';

  @override
  String error(Object error) {
    return 'Error: $error';
  }

  @override
  String get playHaoVoice => 'Reproducir Voz de Hao';

  @override
  String get pause => 'Pausar';

  @override
  String get resume => 'Reanudar';

  @override
  String get stop => 'Detener';

  @override
  String get startFreeTrial => 'Comenzar Prueba Gratuita';

  @override
  String get subscriptionDetails => 'Detalles de Suscripción';

  @override
  String get firstMonthFree => '• Primer mes gratis';

  @override
  String get cancelAnytime => '• Cancela cuando quieras';

  @override
  String get unlockBestAiChat => '¡Desbloquea la mejor experiencia de chat con IA!';

  @override
  String get allFeaturesAllPlatforms => 'Todas las funciones. Todas las plataformas. Cancela cuando quieras.';

  @override
  String get yourDataStays => 'Tus datos permanecen en tu dispositivo. Sin seguimiento. Sin publicidad. Siempre tienes el control.';

  @override
  String get viewFullGuide => 'Ver Guía Completa';

  @override
  String get learnAboutFeatures => 'Aprende sobre todas las funciones y cómo usarlas';

  @override
  String get aiInsights => 'Análisis de IA';

  @override
  String get privacyNote => 'Nota de Privacidad';

  @override
  String get aiAnalyzes => 'La IA analiza tus conversaciones para proporcionar mejores respuestas, pero:';

  @override
  String get allDataStays => 'Todos los datos permanecen solo en tu dispositivo';

  @override
  String get noConversationTracking => 'Sin seguimiento ni monitoreo de conversaciones';

  @override
  String get noDataSent => 'No se envían datos a servidores externos';

  @override
  String get clearDataAnytime => 'Puedes borrar estos datos en cualquier momento';

  @override
  String get pleaseSelectProfile => 'Por favor selecciona un perfil para ver características';

  @override
  String get aiStillLearning => 'La IA todavía está aprendiendo sobre ti. ¡Sigue chateando para ver tus características aquí!';

  @override
  String get communicationStyle => 'Estilo de Comunicación';

  @override
  String get topicsOfInterest => 'Temas de Interés';

  @override
  String get personalityTraits => 'Rasgos de Personalidad';

  @override
  String get expertiseAndInterests => 'Experiencia e Intereses';

  @override
  String get conversationStyle => 'Estilo de Conversación';

  @override
  String get enableVoiceResponses => 'Activar Respuestas de Voz';

  @override
  String get voiceRepliesSpoken => 'Cuando está activado, todas las respuestas de HowAI serán reproducidas en voz alta usando la voz real de Hao. Pruébalo, ¡es bastante interesante!';

  @override
  String get playVoiceRepliesSpeaker => 'Usar Altavoz para Todas las Funciones de Voz';

  @override
  String get enableToPlaySpeaker => 'Activa para reproducir todo el audio de voz (respuestas y conversaciones en tiempo real) a través del altavoz de tu dispositivo en lugar de auriculares.';

  @override
  String get manageSubscription => 'Gestionar Suscripción';

  @override
  String get clear => 'Borrar';

  @override
  String get failedToClearChat => 'Error al borrar el historial de chat';

  @override
  String get chatHistoryCleared => 'Historial de chat borrado';

  @override
  String get failedToCleanCache => 'Error al limpiar archivos en caché.';

  @override
  String cleanedCachedFiles(Object count) {
    return 'Se limpiaron $count archivo(s) en caché.';
  }

  @override
  String get deleteProfile => 'Eliminar Perfil';

  @override
  String get updateProfileSuccess => 'Perfil actualizado correctamente';

  @override
  String get updateProfileFailed => 'Error al actualizar el perfil';

  @override
  String get tapAvatarToChange => 'Toca el avatar para cambiar';

  @override
  String get yourName => 'Tu Nombre';

  @override
  String get saveChanges => 'Toca \"Actualizar Perfil\" abajo para guardar cambios';

  @override
  String get viewGuide => 'Ver Guía Completa';

  @override
  String get learnFeatures => 'Aprende sobre todas las funciones y cómo usarlas';

  @override
  String get convertToPdf => 'Convertir a PDF';

  @override
  String get pdfCreated => '¡PDF creado y enlazado en el chat!';

  @override
  String get generatingPdf => 'Generando PDF...';

  @override
  String get messagePdfReady => '📄 ¡Tu PDF del mensaje está listo! [Toca aquí para abrirlo]';

  @override
  String failedToGenerateMessagePdf(Object error) {
    return 'Error al generar PDF del mensaje: $error';
  }

  @override
  String failedToCreatePdf(Object error) {
    return 'Error al crear PDF: $error';
  }

  @override
  String get imageSaved => '¡Imagen guardada en Fotos!';

  @override
  String get failedToSaveImage => 'Error al guardar la imagen.';

  @override
  String get failedToDownloadImage => 'Error al descargar la imagen.';

  @override
  String get errorProcessingAudio => 'Error al procesar audio. Por favor, inténtalo de nuevo.';

  @override
  String get recordingFailed => 'La grabación falló. Por favor, inténtalo de nuevo.';

  @override
  String get errorProcessingVoice => 'Error al procesar tu voz. Por favor, inténtalo de nuevo.';

  @override
  String get iCouldntHear => 'No pude escuchar lo que dijiste. Por favor, inténtalo de nuevo.';

  @override
  String get selectMessages => 'Seleccionar Mensajes';

  @override
  String selected(Object count) {
    return '$count seleccionados';
  }

  @override
  String deleteMessages(Object count) {
    return 'Se eliminaron $count mensaje(s).';
  }

  @override
  String get premiumTitle => 'CómoAI Premium';

  @override
  String get imageGeneration => 'Generación de Imágenes';

  @override
  String get imageGenerationDesc => 'Crea imágenes con DALL·E 3 y Vision AI.';

  @override
  String get multiImageAttachments => 'Adjuntos de Múltiples Imágenes';

  @override
  String get multiImageAttachmentsDesc => 'Envía, previsualiza y gestiona múltiples imágenes.';

  @override
  String get pdfTools => 'Herramientas PDF';

  @override
  String get pdfToolsDesc => 'Convierte imágenes a PDF, guarda y comparte.';

  @override
  String get continuousUpdates => 'Actualizaciones Continuas';

  @override
  String get continuousUpdatesDesc => '¡Nuevas funciones y mejoras todo el tiempo!';

  @override
  String get privacyBanner => 'Tú controlas tus datos. Las solicitudes de IA y las funciones de sincronización habilitadas se procesan de forma segura mediante los servicios de HowAI. Sin anuncios.';

  @override
  String get subscriptionDetailsTitle => 'Detalles de Suscripción';

  @override
  String get restorePurchases => 'Restaurar Compras';

  @override
  String loadingMonthAfterTrial(Object price) {
    return '$price/mes después del periodo de prueba';
  }

  @override
  String get playHaosVoice => 'Reproducir Voz de Hao';

  @override
  String get personalizeProfileDesc => 'Personaliza tu chat con tu propio icono.';

  @override
  String get selectDeleteMessagesDesc => 'Selecciona y elimina múltiples mensajes.';

  @override
  String get instructionsSection1Title => 'Chat y Voz';

  @override
  String get instructionsSection1Line1 => '• Chatea con HowAI usando texto o entrada de voz para una experiencia conversacional natural.';

  @override
  String get instructionsSection1Line2 => '• Toca el icono del micrófono para cambiar al modo de voz, luego mantén presionado para grabar y enviar tu mensaje.';

  @override
  String get instructionsSection1Line3 => '• Cuando uses la entrada de teclado: Enter envía tu mensaje, Shift+Enter crea una nueva línea.';

  @override
  String get instructionsSection1Line4 => '• HowAI puede responder con texto y (opcionalmente) voz. Activa las respuestas de voz en Configuración.';

  @override
  String get instructionsSection1Line5 => '• Toca el título de la barra de aplicación (\"HowAI\") para desplazarte rápidamente hacia arriba en el chat.';

  @override
  String get instructionsSection2Title => 'Adjuntos de Imágenes';

  @override
  String get instructionsSection2Line1 => '• Toca el icono de clip para adjuntar fotos desde tu galería o cámara.';

  @override
  String get instructionsSection2Line2 => '• Añade un mensaje de texto junto con tus foto(s) para ayudar a la IA a analizar, entender o responder a tus imágenes.';

  @override
  String get instructionsSection2Line3 => '• Previsualiza, elimina o envía múltiples imágenes a la vez antes de enviar.';

  @override
  String get instructionsSection2Line4 => '• Las imágenes se comprimen automáticamente para una carga más rápida y mejor rendimiento.';

  @override
  String get instructionsSection2Line5 => '• Toca las imágenes en el chat para verlas a pantalla completa, desliza entre ellas o guárdalas en tu dispositivo.';

  @override
  String get instructionsSection3Title => 'Generación de Imágenes';

  @override
  String get instructionsSection3Line1 => '• Pide a HowAI que cree imágenes mencionando palabras clave como \"dibujar\", \"imagen\", \"pintar\", \"boceto\", \"generar\", \"arte\", \"visual\", \"muéstrame\", \"crear\" o \"diseñar\".';

  @override
  String get instructionsSection3Line2 => '• Ejemplos de peticiones: \"Dibuja un gato en un traje espacial\", \"Muéstrame una imagen de una ciudad futurista\", \"Genera una imagen de un rincón acogedor para leer\".';

  @override
  String get instructionsSection3Line3 => '• HowAI generará y mostrará la imagen directamente en el chat.';

  @override
  String get instructionsSection3Line4 => '• Refina las imágenes con instrucciones adicionales, p.ej., \"Hazlo de noche\", \"Añade más colores\" o \"Haz que el gato se vea más feliz\".';

  @override
  String get instructionsSection3Line5 => '• ¡Cuantos más detalles proporciones, mejores serán los resultados! Toca las imágenes generadas para verlas a pantalla completa.';

  @override
  String get instructionsSection4Title => 'Herramientas PDF';

  @override
  String get instructionsSection4Line1 => '• Después de adjuntar imágenes, toca \"Convertir a PDF\" para combinarlas en un solo archivo PDF.';

  @override
  String get instructionsSection4Line2 => '• El PDF se guarda en tu dispositivo y aparece un enlace clicable en el chat.';

  @override
  String get instructionsSection4Line3 => '• Toca el enlace para abrir el PDF en tu visor predeterminado.';

  @override
  String get instructionsSection5Title => 'Acciones en Grupo';

  @override
  String get instructionsSection5Line1 => '• Mantén presionado cualquier mensaje y toca \"Seleccionar\" para entrar en modo de selección.';

  @override
  String get instructionsSection5Line2 => '• Selecciona múltiples mensajes para eliminarlos en grupo.';

  @override
  String get instructionsSection5Line3 => '• Usa \"Seleccionar Todo\" o \"Deseleccionar Todo\" para selección rápida.';

  @override
  String get instructionsSection6Title => 'Traducción';

  @override
  String get instructionsSection6Line1 => '• Mantén presionado cualquier mensaje y toca \"Traducir\" para traducirlo instantáneamente a tu idioma preferido.';

  @override
  String get instructionsSection6Line2 => '• La traducción aparece debajo del mensaje con una opción para ocultarla.';

  @override
  String get instructionsSection6Line3 => '• Funciona con cualquier idioma—HowAI detecta automáticamente y traduce entre inglés, chino u otros idiomas según sea necesario.';

  @override
  String get instructionsSection7Title => 'Análisis de IA';

  @override
  String get instructionsSection7Line1 => '• HowAI analiza tu estilo de conversación, intereses y rasgos de personalidad para personalizar tu experiencia.';

  @override
  String get instructionsSection7Line2 => '• Cuanto más chatees con HowAI, mejor te entenderá y podrá comunicarse y apoyarte más eficazmente.';

  @override
  String get instructionsSection7Line3 => '• Visualiza tus análisis generados por IA en la sección Configuración > Análisis de IA.';

  @override
  String get instructionsSection7Line4 => '• Las funciones de IA pueden procesar contenido de forma segura mediante los servicios Supabase y OpenAI de HowAI. Gestiona la personalización en los ajustes de Memoria.';

  @override
  String get instructionsSection7Line5 => '• Puedes borrar estos datos en cualquier momento en Configuración.';

  @override
  String get instructionsSection8Title => 'Privacidad y Datos';

  @override
  String get instructionsSection8Line1 => '• Todos tus datos permanecen solo en tu dispositivo—nada se envía a servidores externos.';

  @override
  String get instructionsSection8Line2 => '• Sin seguimiento ni monitoreo de conversaciones.';

  @override
  String get instructionsSection8Line3 => '• Puedes borrar tu historial de chat y análisis de IA en cualquier momento en Configuración.';

  @override
  String get instructionsSection8Line4 => '• Tu privacidad y seguridad son nuestras principales prioridades.';

  @override
  String get instructionsSection9Title => 'Contacto y Actualizaciones';

  @override
  String get instructionsSection9Line1 => 'Para ayuda, comentarios o soporte, envía un correo a:';

  @override
  String get instructionsSection9Line2 => 'support@haoyu.io';

  @override
  String get instructionsSection9Line3 => 'Estamos mejorando continuamente HowAI y añadiendo nuevas funciones—¡mantente atento a las actualizaciones!';

  @override
  String get aiAgentReady => 'Su agente inteligente de IA - listo para ayudar con cualquier tarea';

  @override
  String get featureSmartChat => 'Chat inteligente';

  @override
  String get featureSmartChatDesc => 'Conversaciones naturales de IA con comprensión contextual';

  @override
  String get featureLocalDiscovery => 'Descubrimiento local';

  @override
  String get featureLocalDiscoveryDesc => 'Encuentra restaurantes, atracciones y servicios cercanos con insights de IA';

  @override
  String get featurePhotoAnalysis => 'Análisis de fotos';

  @override
  String get featurePhotoAnalysisDesc => 'Reconocimiento avanzado de imágenes, OCR y comprensión visual';

  @override
  String get featureDocumentAnalysis => 'Análisis de documentos';

  @override
  String get featureDocumentAnalysisDesc => 'Analiza PDFs, documentos de Word, hojas de cálculo y más con IA avanzada';

  @override
  String get featureAiImageGeneration => 'Generación de imágenes con IA';

  @override
  String get featureAiImageGenerationDesc => 'Crea hermosas obras de arte e imágenes a partir de descripciones de texto';

  @override
  String get featureProblemSolving => 'Resolución de problemas';

  @override
  String get featureProblemSolvingDesc => 'Soluciones paso a paso para problemas y desafíos complejos';

  @override
  String get featurePdfCreation => 'Creación de PDF';

  @override
  String get featurePdfCreationDesc => 'Convierte fotos instantáneamente a documentos PDF profesionales';

  @override
  String get featureProfessionalWriting => 'Escritura profesional';

  @override
  String get featureProfessionalWritingDesc => 'Contenido empresarial, informes, propuestas y documentos profesionales';

  @override
  String get featureIdeaGeneration => 'Generación de ideas';

  @override
  String get featureIdeaGenerationDesc => 'Lluvia de ideas creativa y desarrollo de soluciones innovadoras';

  @override
  String get featureConceptExplanation => 'Explicación de conceptos';

  @override
  String get featureConceptExplanationDesc => 'Análisis claro de temas e ideas complejas';

  @override
  String get featureCreativeWriting => 'Escritura creativa';

  @override
  String get featureCreativeWritingDesc => 'Crea historias, poemas, guiones y contenido imaginativo';

  @override
  String get featureStepByStepGuides => 'Guías paso a paso';

  @override
  String get featureStepByStepGuidesDesc => 'Tutoriales detallados e instrucciones para cualquier tarea';

  @override
  String get featureSmartPlanning => 'Planificación inteligente';

  @override
  String get featureSmartPlanningDesc => 'Programación inteligente y soporte organizacional';

  @override
  String get featureDailyProductivity => 'Productividad diaria';

  @override
  String get featureDailyProductivityDesc => 'Planificación del día y priorización de tareas impulsada por IA';

  @override
  String get featureMorningOptimization => 'Optimización matutina';

  @override
  String get featureMorningOptimizationDesc => 'Diseña rutinas matutinas productivas adaptadas a tus objetivos';

  @override
  String get featureProfessionalEmail => 'Email profesional';

  @override
  String get featureProfessionalEmailDesc => 'Emails empresariales creados por IA con tono y estructura perfectos';

  @override
  String get featureSmartSummarization => 'Resumen inteligente';

  @override
  String get featureSmartSummarizationDesc => 'Extrae insights clave de documentos y datos complejos';

  @override
  String get featureLeisurePlanning => 'Planificación de ocio';

  @override
  String get featureLeisurePlanningDesc => 'Descubre actividades, eventos y experiencias para tu tiempo libre';

  @override
  String get featureEntertainmentGuide => 'Guía de entretenimiento';

  @override
  String get featureEntertainmentGuideDesc => 'Recomendaciones personalizadas de películas, libros, música y más';

  @override
  String get inputStartConversation => '¡Hola! Me gustaría tener una conversación sobre ';

  @override
  String get inputFindPlaces => 'Encontrar mejores lugares cerca de mí';

  @override
  String get inputAnalyzePhotos => 'Analizar mis fotos';

  @override
  String get inputAnalyzeDocuments => 'Analizar documentos y archivos';

  @override
  String get inputGenerateImage => 'Generar una imagen de ';

  @override
  String get inputSolveProblem => 'Ayúdame a resolver este problema: ';

  @override
  String get inputConvertToPdf => 'Convertir fotos a PDF';

  @override
  String get inputProfessionalContent => 'Escribir contenido profesional sobre ';

  @override
  String get inputBrainstormIdeas => 'Ayúdame a hacer lluvia de ideas para ';

  @override
  String get inputExplainConcept => 'Explicar este concepto ';

  @override
  String get inputCreativeStory => 'Escribir una historia creativa sobre ';

  @override
  String get inputShowHowTo => 'Mostrarme cómo ';

  @override
  String get inputHelpPlan => 'Ayúdame a planificar ';

  @override
  String get inputPlanDay => 'Planificar mi día eficientemente ';

  @override
  String get inputMorningRoutine => 'Crear una rutina matutina para ';

  @override
  String get inputDraftEmail => 'Redactar un email sobre ';

  @override
  String get inputSummarizeInfo => 'Resumir esta información: ';

  @override
  String get inputWeekendActivities => 'Planificar actividades de fin de semana para ';

  @override
  String get inputRecommendMovies => 'Recomendar películas o libros sobre ';

  @override
  String get premiumFeatureTitle => 'Característica prémium';

  @override
  String get premiumFeatureDesc => 'Esta función requiere una suscripción premium. Actualice para desbloquear capacidades avanzadas y funciones mejoradas de IA.';

  @override
  String get maybeLater => 'Más tarde';

  @override
  String get upgradeNow => 'Actualizar ahora';

  @override
  String get welcomeMessage => '¡Hola! 👋 Soy Hao, tu compañero de IA.\n\n- Pregúntame cualquier cosa, o simplemente chatea por diversión—¡estoy aquí para ayudar!\n- Toca la pestaña **📖 Descubrir** abajo para explorar funciones, consejos y más.\n- Personaliza tu experiencia en **Configuración** (⚙️).\n- ¡Prueba enviando un mensaje de voz o adjuntando una foto para empezar!\n\n¡Empecemos a chatear! 🚀\n';

  @override
  String get chooseFromGallery => 'Elegir de la Galería';

  @override
  String get takePhoto => 'Tomar Foto';

  @override
  String get profileUpdated => 'Perfil actualizado correctamente';

  @override
  String get profileUpdateFailed => 'Error al actualizar el perfil';

  @override
  String get clearChatHistoryTitle => 'Borrar Historial de Chat';

  @override
  String get clearChatHistoryWarning => 'Esta acción no se puede deshacer.';

  @override
  String get deleteCachedFilesDesc => 'Eliminar imágenes en caché y archivos PDF creados por HowAI.';

  @override
  String get appLanguage => 'Idioma de la Aplicación';

  @override
  String get systemDefault => 'Predeterminado del Sistema';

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
  String get play => 'Reproducir';

  @override
  String get playing => 'Reproduciendo...';

  @override
  String get paused => 'Pausado';

  @override
  String get voiceMessage => 'Mensaje de Voz';

  @override
  String get switchToKeyboard => 'Cambiar a entrada de teclado';

  @override
  String get switchToVoiceInput => 'Cambiar a entrada de voz';

  @override
  String get couldNotPlayVoiceDemo => 'No se pudo reproducir el audio de demostración.';

  @override
  String get saveToPhotos => 'Guardar en Fotos';

  @override
  String get voiceInputTipsTitle => 'Consejos para Entrada de Voz';

  @override
  String get voiceInputTipsPressHold => 'Mantén presionado';

  @override
  String get voiceInputTipsPressHoldDesc => 'Mantén presionado el botón para empezar a grabar';

  @override
  String get voiceInputTipsSpeakClearly => 'Habla claramente';

  @override
  String get voiceInputTipsSpeakClearlyDesc => 'Suelta cuando hayas terminado de hablar';

  @override
  String get voiceInputTipsSwipeUp => 'Desliza hacia arriba para cancelar';

  @override
  String get voiceInputTipsSwipeUpDesc => 'Si quieres cancelar la grabación';

  @override
  String get voiceInputTipsSwitchInput => 'Cambiar modos de entrada';

  @override
  String get voiceInputTipsSwitchInputDesc => 'Toca el icono a la izquierda para cambiar entre voz y teclado';

  @override
  String get voiceInputTipsDontShowAgain => 'No mostrar de nuevo';

  @override
  String get voiceInputTipsGotIt => 'Entendido';

  @override
  String get chatInputHint => 'Pregunta a HowAI';

  @override
  String get appBarTitleHao => 'HowAI';

  @override
  String get chatUnlimitedDesc => 'Chatea todo lo que quieras con HowAI.';

  @override
  String get playTooltip => 'Reproducir Voz de Hao';

  @override
  String get pauseTooltip => 'Pausar';

  @override
  String get resumeTooltip => 'Reanudar';

  @override
  String get stopTooltip => 'Detener';

  @override
  String get selectSectionTooltip => 'Seleccionar sección';

  @override
  String get voiceDemoHeader => 'He dejado un mensaje de voz para ti:';

  @override
  String get searchConversations => 'Buscar conversaciones';

  @override
  String get newConversation => 'Nueva Conversación';

  @override
  String get pinnedSection => 'Fijados';

  @override
  String get chatsSection => 'Charlas';

  @override
  String get noConversationsYet => 'Aún no hay conversaciones. Comienza enviando un mensaje.';

  @override
  String noConversationsMatching(Object query) {
    return 'No hay conversaciones que coincidan con \"$query\"';
  }

  @override
  String conversationCreated(Object timeAgo) {
    return 'Creado hace $timeAgo';
  }

  @override
  String yearAgo(Object count) {
    return 'hace $count año(s)';
  }

  @override
  String monthAgo(Object count) {
    return 'hace $count mes(es)';
  }

  @override
  String dayAgo(Object count) {
    return 'hace $count día(s)';
  }

  @override
  String hourAgo(Object count) {
    return 'hace $count hora(s)';
  }

  @override
  String minuteAgo(Object count) {
    return 'hace $count minuto(s)';
  }

  @override
  String get justNow => 'justo ahora';

  @override
  String get welcomeToHowAI => '👋 ¡Empezemos!';

  @override
  String get startNewConversationMessage => 'Envía un mensaje abajo para comenzar una nueva conversación';

  @override
  String get haoIsThinking => 'La IA está pensando...';

  @override
  String get stillGeneratingImage => 'Todavía trabajando, generando tu imagen...';

  @override
  String get imageTookTooLong => 'Lo siento, la imagen tardó demasiado en generarse. Por favor, inténtalo de nuevo.';

  @override
  String get somethingWentWrong => 'Algo salió mal. Por favor, inténtalo de nuevo.';

  @override
  String get sorryCouldNotRespond => 'Lo siento, no pude responder a eso en este momento.';

  @override
  String get guestAiLimitReached => 'Has alcanzado el límite diario de IA para invitados. Inicia sesión o inténtalo mañana.';

  @override
  String get aiUsageLimitReached => 'Has alcanzado el límite actual de IA. Inténtalo de nuevo más tarde.';

  @override
  String errorWithMessage(Object error) {
    return 'Error: $error';
  }

  @override
  String get processingImage => 'Procesando imagen...';

  @override
  String get whatYouCanDo => 'Lo que puedes hacer:';

  @override
  String get smartConversations => 'Conversaciones Inteligentes';

  @override
  String get smartConversationsDesc => 'Chatea con IA usando texto o entrada de voz para conversaciones naturales';

  @override
  String get photoAnalysis => 'Análisis de Fotos';

  @override
  String get photoAnalysisDesc => 'Sube imágenes para que la IA las analice, describa o responda preguntas sobre ellas';

  @override
  String get pdfConversion => 'Conversión a PDF';

  @override
  String get pdfConversionDesc => 'Convierte tus fotos en documentos PDF organizados al instante';

  @override
  String get voiceInput => 'Entrada de Voz';

  @override
  String get voiceInputDesc => 'Habla naturalmente - tu voz será transcrita y entendida';

  @override
  String get readyToGetStarted => '¿Listo para comenzar?';

  @override
  String get readyToGetStartedDesc => '¡Escribe un mensaje abajo o toca el botón de voz para comenzar tu conversación!';

  @override
  String get startRealtimeConversation => 'Iniciar Conversación en Tiempo Real';

  @override
  String get realtimeFeatureComingSoon => '¡Función de conversación en tiempo real próximamente!';

  @override
  String get realtimeConversation => 'Conversación en Tiempo Real';

  @override
  String get realtimeConversationDesc => 'Ten conversaciones de voz naturales en tiempo real con IA';

  @override
  String get couldNotPlayDemoAudio => 'No se pudo reproducir el audio de demostración.';

  @override
  String get premiumFeatures => 'Funciones Premium';

  @override
  String get freeUsersDeviceTts => 'Los usuarios gratuitos pueden usar texto a voz del dispositivo. Los usuarios premium obtienen respuestas de voz IA naturales con calidad e entonación humana.';

  @override
  String get aiImageGeneration => 'Generación de Imágenes IA';

  @override
  String get aiImageGenerationDesc => 'Cree imágenes impresionantes y de alta calidad a partir de descripciones de texto utilizando tecnología avanzada de IA.';

  @override
  String get unlimitedPhotoAnalysis => 'Análisis de Fotos Ilimitado';

  @override
  String get unlimitedPhotoAnalysisDesc => 'Cargue y analice múltiples fotos simultáneamente, recibiendo insights detallados impulsados por IA y descripciones.';

  @override
  String get realtimeInternetSearch => 'Búsqueda de Internet en Tiempo Real';

  @override
  String get realtimeInternetSearchDesc => 'Obtenga información más reciente de la web a través de integración de búsqueda en tiempo real sobre eventos actuales y hechos.';

  @override
  String get documentAnalysis => 'Análisis de Documentos';

  @override
  String get documentAnalysisDesc => 'Analiza PDFs, documentos de Word, hojas de cálculo y más con IA avanzada';

  @override
  String get aiProfileInsights => 'Insights del Perfil IA';

  @override
  String get aiProfileInsightsDesc => 'Obtenga análisis impulsados por IA de sus patrones de conversación e insights personalizados sobre su estilo de comunicación y preferencias.';

  @override
  String get freeVsPremium => 'Gratis vs Premium';

  @override
  String get unlimitedChatMessages => 'Mensajes de chat ilimitados';

  @override
  String get translationFeatures => 'Funciones de traducción';

  @override
  String get basicVoiceDeviceTts => 'Voz Básica (TTS del Dispositivo)';

  @override
  String get pdfCreationTools => 'Herramientas de creación de PDF';

  @override
  String get profileUpdates => 'Actualizaciones de perfil';

  @override
  String get shareMessageAsPdf => 'Compartir mensaje como PDF';

  @override
  String get premiumAiVoice => 'Voz IA premium';

  @override
  String get fiveTotalLimit => '5 en total';

  @override
  String get tenTotalLimit => '10 en total';

  @override
  String get unlimited => 'Ilimitado';

  @override
  String get freeTrialInformation => 'Información de Prueba Gratuita';

  @override
  String startFreeTrialThenPrice(Object price) {
    return 'Comience la prueba gratuita y luego $price/mes';
  }

  @override
  String get termsOfUse => 'Condiciones de uso';

  @override
  String get privacyPolicy => 'política de privacidad';

  @override
  String get editProfileAndInsights => 'Editar perfil e insights de IA';

  @override
  String get quickActions => 'Acciones rápidas';

  @override
  String get quickActionTranslate => 'Traducir';

  @override
  String get quickActionAnalyze => 'Analizar';

  @override
  String get quickActionDescribe => 'Describir';

  @override
  String get quickActionExtractText => 'Extraer Texto';

  @override
  String get quickActionExplain => 'Explicar';

  @override
  String get quickActionIdentify => 'Identificar';

  @override
  String get textSize => 'Tamaño de Texto';

  @override
  String get preferences => 'Preferencias';

  @override
  String get speakerAudio => 'Audio del Altavoz';

  @override
  String get speakerAudioDesc => 'Usar altavoz del dispositivo';

  @override
  String get advanced => 'Avanzado';

  @override
  String get clearChatHistoryDesc => 'Eliminar todas las conversaciones y mensajes';

  @override
  String get clearCacheDesc => 'Liberar espacio de almacenamiento';

  @override
  String get debugOptions => 'Opciones de Debug';

  @override
  String get subscriptionDebug => 'Debug de Suscripción';

  @override
  String get realStatus => 'Estado Real:';

  @override
  String get currentStatus => 'Estado Actual:';

  @override
  String get premium => 'De primera calidad';

  @override
  String get free => 'Gratis';

  @override
  String get supportAndInfo => 'Soporte e Información';

  @override
  String get colorScheme => 'Esquema de Color';

  @override
  String get colorSchemeSystem => 'Sistema';

  @override
  String get colorSchemeLight => 'Claro';

  @override
  String get colorSchemeDark => 'Oscuro';

  @override
  String get helpAndInstructions => 'Ayuda e Instrucciones';

  @override
  String get learnHowToUseHowAI => 'Aprenda a utilizar HowAI de forma eficaz';

  @override
  String get language => 'Idioma';

  @override
  String get russian => 'Русский';

  @override
  String get portuguese => 'Português';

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
  String get small => 'Pequeño';

  @override
  String get smallPlus => 'Pequeño+';

  @override
  String get defaultSize => 'Predeterminado';

  @override
  String get large => 'Grande';

  @override
  String get largePlus => 'Grande+';

  @override
  String get extraLarge => 'Extra Grande';

  @override
  String get premiumFeaturesActive => 'Premium features active';

  @override
  String get upgradeToUnlockFeatures => 'Actualice para desbloquear todas las funciones';

  @override
  String get manualVoicePlayback => 'Reproducción Manual de Voz';

  @override
  String get mapViewComingSoon => 'Vista del mapa próximamente';

  @override
  String get mapViewComingSoonDesc => 'Estamos preparando la función de vista del mapa.\\nPor favor, usa la vista de lugares para explorar ubicaciones por ahora.';

  @override
  String get viewPlaces => 'Ver Lugares';

  @override
  String foundPlaces(int count) {
    return 'Se encontraron $count lugares';
  }

  @override
  String nearLocation(String location) {
    return 'Cerca de $location';
  }

  @override
  String get places => 'Lugares';

  @override
  String get map => 'Mapa';

  @override
  String get restaurants => 'Restaurantes';

  @override
  String get hotels => 'Hoteles';

  @override
  String get attractions => 'Atracciones';

  @override
  String get shopping => 'Compras';

  @override
  String get directions => 'Direcciones';

  @override
  String get details => 'Detalles';

  @override
  String get copyAddress => 'Copiar Dirección';

  @override
  String get getDirections => 'Obtener Direcciones';

  @override
  String navigateTo(Object placeName) {
    return 'Navegar a $placeName';
  }

  @override
  String get addressCopied => '📋 ¡Dirección copiada al portapapeles!';

  @override
  String get noPlacesFound => 'No se encontraron lugares para su consulta.';

  @override
  String get trySearchingElse => 'Intente buscar otra cosa o verifique la configuración de su ubicación.';

  @override
  String get tryAgain => 'Intentar otra vez';

  @override
  String get restaurantDining => '🍽️ Restaurante y comedor';

  @override
  String get accommodationLodging => '🏨 Alojamiento y Hospedaje';

  @override
  String get touristAttractionCulture => '🎭 Atracción turística y cultura';

  @override
  String get shoppingRetail => '🛍️ Compras y venta al por menor';

  @override
  String get healthcareMedical => '🏥 Atención Médica';

  @override
  String get automotiveServices => '⛽ Servicios Automotrices';

  @override
  String get financialServices => '🏦 Servicios Financieros';

  @override
  String get healthFitness => '💪 Salud y Fitness';

  @override
  String get educationLearning => '🎓 Educación y Aprendizaje';

  @override
  String get placesOfWorship => '⛪ Lugares de culto';

  @override
  String get parksRecreation => '🌳 Parques y recreación';

  @override
  String get entertainmentNightlife => '🎬 Entretenimiento y Vida Nocturna';

  @override
  String get beautyPersonalCare => '💅 Belleza y Cuidado Personal';

  @override
  String get cafeBakery => '☕ Café y Panadería';

  @override
  String get localBusiness => '📍 Negocios locales';

  @override
  String get open => 'Abierto';

  @override
  String get closed => 'Cerrado';

  @override
  String get mapsNavigation => '🗺️ Mapas y navegación';

  @override
  String get googleMaps => 'Google Maps';

  @override
  String get defaultNavigationTraffic => 'Navegación predeterminada con tráfico';

  @override
  String get appleMaps => 'Apple Maps';

  @override
  String get nativeIosMapsApp => 'Aplicación de mapas nativa de iOS';

  @override
  String get addressActions => '📋 Acciones de Dirección';

  @override
  String get copyAddressClipboard => 'Copiar al portapapeles para compartir fácilmente';

  @override
  String get transportationOptions => '🚌 Opciones de transporte';

  @override
  String get publicTransit => 'Transporte Público';

  @override
  String get busTrainSubway => 'Rutas de autobús, tren y metro';

  @override
  String get walkingDirections => 'Direcciones a Pie';

  @override
  String get pedestrianRoute => 'Ruta amigable para los peatones';

  @override
  String get cyclingDirections => 'Direcciones para Ciclismo';

  @override
  String get bikeFriendlyRoute => 'Ruta amigable para bicicletas';

  @override
  String get rideshareOptions => '🚕 Opciones de viaje compartido';

  @override
  String get uber => 'Uber';

  @override
  String get bookRideDestination => 'Reservar viaje al destino';

  @override
  String get lyft => 'Lyft';

  @override
  String get alternativeRideshare => 'Opción alternativa de viaje compartido';

  @override
  String get streetView => 'Vista de la calle';

  @override
  String get streetViewNotAvailable => 'Vista de la calle no disponible';

  @override
  String get streetViewNoCoverage => 'Es posible que esta ubicación no tenga cobertura de Street View.';

  @override
  String get openExternal => 'Abrir externo';

  @override
  String get loadingStreetView => 'Cargando Street View...';

  @override
  String get apiKeyError => 'Error de Clave API';

  @override
  String get retry => 'Reintentar';

  @override
  String get rating => 'Calificación';

  @override
  String get address => 'Dirección';

  @override
  String get distance => 'Distancia';

  @override
  String get priceLevel => 'Nivel de precio';

  @override
  String get reviews => 'opiniones';

  @override
  String get inexpensive => 'Económico';

  @override
  String get moderate => 'Moderado';

  @override
  String get expensive => 'Caro';

  @override
  String get veryExpensive => 'Muy Caro';

  @override
  String get status => 'Estado';

  @override
  String get unknownPriceLevel => 'Desconocido';

  @override
  String get tapMarkerForDirections => 'Toca cualquier marcador para obtener indicaciones y Street View';

  @override
  String get shareGetDirections => '🗺️ Obtener direcciones:';

  @override
  String get unlockBestAIExperience => '¡Desbloquea la mejor experiencia de AI Agent!';

  @override
  String get advancedAIMultiplePlatforms => 'IA Avanzada • Múltiples plataformas • Posibilidades ilimitadas';

  @override
  String get chooseYourPlan => 'Elija Su Plan';

  @override
  String get tapPlanToSubscribe => 'Toca un plan para suscribirte';

  @override
  String get yearlyPlan => 'Plan Anual';

  @override
  String get monthlyPlan => 'Plan Mensual';

  @override
  String get perYear => 'por año';

  @override
  String get perMonth => 'por mes';

  @override
  String get saveThreeMonthsBestValue => 'Ahorre 3 meses: ¡la mejor relación calidad-precio!';

  @override
  String get recommended => 'Recomendado';

  @override
  String get startFreeMonthToday => 'Comience su mes GRATIS hoy • Cancele en cualquier momento';

  @override
  String get moreAIFeaturesWeekly => '¡Más funciones de AI Agent disponibles semanalmente!';

  @override
  String get constantlyRollingOut => '¡Constantemente estamos lanzando nuevas capacidades y mejoras. ¿Tienes una idea genial de función de IA? ¡Nos encantaría escucharla!';

  @override
  String get premiumActive => 'Premium Activo';

  @override
  String get fullAccessToFeatures => 'Tiene acceso completo a todas las funciones premium';

  @override
  String get planType => 'Tipo de plan';

  @override
  String get active => 'Activo';

  @override
  String get billing => 'Facturación';

  @override
  String get managedThroughAppStore => 'Gestionado a través de App Store';

  @override
  String get features => 'Funciones';

  @override
  String get unlimitedAccess => 'Acceso Ilimitado';

  @override
  String get imageGenerations => 'Generaciones de Imagen';

  @override
  String get imageAnalysis => 'Análisis de Imagen';

  @override
  String get pdfGenerations => 'Generaciones PDF';

  @override
  String get voiceGenerations => 'Generaciones de voz';

  @override
  String get yourPremiumFeatures => 'Tus funciones premium';

  @override
  String get unlimitedAiImageGeneration => 'Generación ilimitada de imágenes de IA';

  @override
  String get createStunningImages => 'Cree imágenes impresionantes con IA avanzada';

  @override
  String get unlimitedImageAnalysis => 'Análisis de imágenes ilimitado';

  @override
  String get analyzePhotosWithAi => 'Analice fotos con IA avanzada';

  @override
  String get unlimitedPdfCreation => 'Creación ilimitada de PDF';

  @override
  String get convertImagesToPdf => 'Convertir imágenes a PDFs profesionales';

  @override
  String get naturalVoiceResponses => 'Respuestas de voz naturales con IA avanzada';

  @override
  String get realtimeWebSearch => '• Búsqueda web en tiempo real';

  @override
  String get getLatestInformation => 'Obtener la información más reciente de internet';

  @override
  String get findNearbyPlaces => 'Encontrar lugares cercanos y obtener recomendaciones';

  @override
  String get subscriptionManagedMessage => 'Tu suscripción se gestiona a través de la App Store. Para modificar o cancelar su suscripción, utilice la configuración de la App Store.';

  @override
  String get manageInAppStore => 'Administrar en App Store';

  @override
  String get debugPremiumFeaturesEnabled => '🔧 Debug: Funciones premium habilitadas';

  @override
  String get debugUsingRealSubscriptionStatus => '🔧 Debug: Usando estado real de suscripción';

  @override
  String get debugFreeModeEnabled => '🔧 Debug: Modo gratuito habilitado para pruebas';

  @override
  String get resetUsageStatisticsTitle => 'Reiniciar Estadísticas de Uso';

  @override
  String get resetUsageStatisticsDesc => 'Esto reiniciará todos los contadores de uso para propósitos de prueba. Esta acción solo está disponible en modo debug.';

  @override
  String get debugUsageStatisticsResetSuccess => '🔧 Debug: Estadísticas de uso reiniciadas exitosamente';

  @override
  String get debugUsageStatisticsResetFailed => 'Error al reiniciar estadísticas de uso';

  @override
  String get debugReviewThresholdTitle => 'Debug: Umbral de Revisión';

  @override
  String debugCurrentAiMessages(Object currentMessages) {
    return 'Mensajes IA actuales: $currentMessages';
  }

  @override
  String debugCurrentThreshold(Object currentThreshold) {
    return 'Umbral actual: $currentThreshold';
  }

  @override
  String get debugSetNewThreshold => 'Establecer nuevo umbral (1-20):';

  @override
  String get debugThresholdResetDefault => '🔧 Debug: Umbral restablecido a predeterminado (5)';

  @override
  String get reset => 'Reiniciar';

  @override
  String debugReviewThresholdSet(int count) {
    return '🔧 Debug: Umbral de revisión establecido en $count mensajes';
  }

  @override
  String get debugEnterValidNumber => 'Por favor ingresa un número válido entre 1 y 20';

  @override
  String get aboutHowAiTitle => 'Acerca de HowAI';

  @override
  String get gotIt => '¡Entendido!';

  @override
  String get addressCopiedToClipboard => '📍 Dirección copiada al portapapeles';

  @override
  String get searchForBusinessHere => 'Buscar Negocio Aquí';

  @override
  String get findRestaurantsShopsAndServicesAtThisLocation => 'Encuentra restaurantes, tiendas y servicios en esta ubicación';

  @override
  String get openInGoogleMaps => 'Abrir en Google Maps';

  @override
  String get viewInNativeGoogleMaps => 'Ver esta ubicación en la aplicación nativa de Google Maps';

  @override
  String get getDirectionsTitle => 'Obtener Direcciones';

  @override
  String get navigateToThisLocation => 'Navegar a esta ubicación';

  @override
  String get couldNotOpenGoogleMaps => 'No se pudo abrir Google Maps';

  @override
  String get couldNotOpenDirections => 'No se pudieron abrir las direcciones';

  @override
  String mapTypeChanged(Object label) {
    return '🗺️ Tipo de mapa cambiado a $label';
  }

  @override
  String get whatWouldYouLikeToDo => '¿Qué te gustaría hacer?';

  @override
  String get photos => 'Fotos';

  @override
  String get walk => 'Caminar';

  @override
  String get transit => 'Tránsito';

  @override
  String get drive => 'Conducir';

  @override
  String get go => 'Ir';

  @override
  String get info => 'Información';

  @override
  String get street => 'Calle';

  @override
  String get noPhotosAvailable => 'No hay fotos disponibles';

  @override
  String get mapsAndNavigation => 'Mapas y Navegación';

  @override
  String get waze => 'waze';

  @override
  String get walking => 'Caminando';

  @override
  String get cycling => 'Ciclismo';

  @override
  String get rideshare => 'Viaje compartido';

  @override
  String get locationAndContact => 'Ubicación y Contacto';

  @override
  String get hoursAndAvailability => 'Horarios y Disponibilidad';

  @override
  String get servicesAndAmenities => 'Servicios y Comodidades';

  @override
  String get openingHours => 'Horarios de Apertura';

  @override
  String get aiSummary => 'Resumen IA';

  @override
  String get currentlyOpen => 'Actualmente Abierto';

  @override
  String get currentlyClosed => 'Actualmente Cerrado';

  @override
  String get tapToViewOpeningHours => 'Toca para ver horarios de apertura';

  @override
  String get facilityInformationNotAvailable => 'Información de instalaciones no disponible';

  @override
  String get reservable => 'Reservable';

  @override
  String get bookAhead => 'Reservar con anticipación';

  @override
  String get aiGeneratedInsights => 'Insights Generados por IA';

  @override
  String get reviewAnalysis => 'Análisis de Reseñas';

  @override
  String get phone => 'Teléfono';

  @override
  String get website => 'Sitio web';

  @override
  String get services => 'Servicios';

  @override
  String get amenities => 'Comodidades';

  @override
  String get serviceInformationNotAvailable => 'Información de servicios no disponible';

  @override
  String get unableToLoadPhoto => 'No se puede cargar la foto';

  @override
  String get loadingPhotos => 'Cargando fotos...';

  @override
  String get loadingPhoto => 'Cargando foto...';

  @override
  String get aboutHowdyAgent => 'Hola, soy HowAI Agent';

  @override
  String get aboutPocketCompanion => 'Tu compañero de IA de bolsillo';

  @override
  String get aboutBio => 'Transmitiendo desde Houston, Texas - Soy un fanático de la tecnología de toda la vida con una obsesión casi poco saludable con la IA.\n\nDespués de demasiadas noches perdido en código, comencé a preguntarme qué podría dejar atrás... algo que demostrara que existí. ¿La respuesta? Clonar mi voz y personalidad, y guardar un gemelo digital de mí mismo en una aplicación que pudiera vivir en internet para siempre.\n\nDesde entonces, HowAI ha planificado viajes por carretera, llevado a amigos a cafeterías ocultas, e incluso traducido menús de restaurantes al vuelo durante aventuras en el extranjero.';

  @override
  String get aboutIdeasInvite => 'Tengo muchas ideas y seguiré mejorándolo. Si disfrutas la aplicación, encuentras problemas, o tienes una idea genial, contáctame en ';

  @override
  String get aboutLetsMakeBetter => 'aquí';

  @override
  String get aboutBotsEnjoyRide => ' — ¡hagamos que mi gemelo digital sea aún mejor juntos!\n\nLos bots podrían gobernar el mundo algún día, pero hasta entonces, disfrutemos el viaje. 🚀';

  @override
  String get aboutFriendlyDev => '— Tu desarrollador amigable';

  @override
  String get aboutBuiltWith => 'Construido con Flutter + café + curiosidad por la IA';

  @override
  String get viewThisLocationInTheNativeGoogleMapsApp => 'Ver esta ubicación en la aplicación nativa de Google Maps';

  @override
  String get featureSmartChatTitle => 'Chat inteligente';

  @override
  String get featureSmartChatText => 'Empezar a chatear';

  @override
  String get featureSmartChatInput => '¡Hola! Me gustaría charlar sobre';

  @override
  String get featurePlacesExplorerTitle => 'Explorador de lugares';

  @override
  String get featurePlacesExplorerDesc => 'Encuentre restaurantes, atracciones y servicios cercanos';

  @override
  String get quickActionAskFromPhoto => 'Preguntar desde la foto';

  @override
  String get quickActionAskFromFile => 'Preguntar desde archivo';

  @override
  String get quickActionScanToPdf => 'Escanear a PDF';

  @override
  String get quickActionGenerateImage => 'Generar imagen';

  @override
  String get quickActionTranslateSubtitle => 'Texto, foto o archivo';

  @override
  String get quickActionFindPlaces => 'encontrar lugares';

  @override
  String get featurePhotoToPdfTitle => 'Foto a PDF';

  @override
  String get featurePhotoToPdfDesc => 'Convierta fotografías en documentos PDF organizados';

  @override
  String get featurePhotoToPdfText => 'Convertir fotos a PDF';

  @override
  String get featurePhotoToPdfInput => 'Convertir fotos a PDF';

  @override
  String get featurePresentationMakerTitle => 'Creador de Presentaciones';

  @override
  String get featurePresentationMakerDesc => 'Crea presentaciones profesionales con IA';

  @override
  String get featurePresentationMakerText => 'Crear presentación';

  @override
  String get featurePresentationMakerInput => 'Crea una presentación sobre: ';

  @override
  String get featureAiTranslationTitle => 'Traducción';

  @override
  String get featureAiTranslationDesc => 'Traduce texto e imágenes al instante';

  @override
  String get featureAiTranslationText => 'Traducir texto y fotos';

  @override
  String get featureAiTranslationInput => 'Traduce este texto al inglés: ';

  @override
  String get featureMessageFineTuningTitle => 'Ajuste de Mensajes';

  @override
  String get featureMessageFineTuningDesc => 'Mejora gramática, tono y claridad';

  @override
  String get featureMessageFineTuningText => 'Mejorar mi mensaje';

  @override
  String get featureMessageFineTuningInput => 'Por favor mejora este mensaje para mayor claridad y gramática: ';

  @override
  String get featureProfessionalWritingTitle => 'Escritura Profesional';

  @override
  String get featureProfessionalWritingText => 'Escritura profesional';

  @override
  String get featureProfessionalWritingInput => 'Mejora este texto profesional: ';

  @override
  String get featureSmartSummarizationTitle => 'Resumen Inteligente';

  @override
  String get featureSmartSummarizationText => 'Resumen inteligente';

  @override
  String get featureSmartSummarizationInput => 'Resume este contenido: ';

  @override
  String get featureSmartPlanningTitle => 'Planificación Inteligente';

  @override
  String get featureSmartPlanningText => 'Ayuda con la planificación';

  @override
  String get featureSmartPlanningInput => 'Ayúdame a planificar mi';

  @override
  String get featureEntertainmentGuideTitle => 'Guía de Entretenimiento';

  @override
  String get featureEntertainmentGuideText => 'Guía de entretenimiento';

  @override
  String get featureEntertainmentGuideInput => 'Encuentra entretenimiento cerca de: ';

  @override
  String get proBadge => 'PRO';

  @override
  String get localRecommendationDetected => '¡Detecté que buscas recomendaciones locales!';

  @override
  String get premiumFeaturesInclude => '✨ Las funciones premium incluyen:';

  @override
  String get premiumLocationFeaturesList => '• Detección inteligente de consultas de ubicación\n• Resultados de búsqueda local en tiempo real\n• Integración de mapas con direcciones\n• Fotos, calificaciones y reseñas\n• Horarios de apertura e información de contacto';

  @override
  String pdfLimitReached(Object limit) {
    return 'Has usado todas las $limit generaciones de PDF de por vida.';
  }

  @override
  String get upgradeToPremiumFor => '✨ Actualiza a Premium para:';

  @override
  String get pdfPremiumFeaturesList => '• Generación ilimitada de PDF\n• Documentos de calidad profesional\n• Sin períodos de espera\n• Todas las funciones premium';

  @override
  String docAnalysisLimitReached(Object limit) {
    return 'Has usado todos los $limit análisis de documentos de por vida.';
  }

  @override
  String get docAnalysisPremiumFeaturesList => '• Análisis ilimitado de documentos\n• Procesamiento avanzado de archivos\n• Soporte para PDF, Word, Excel\n• Todas las funciones premium';

  @override
  String placesLimitReached(Object limit) {
    return 'Has usado todas las $limit búsquedas de lugares de por vida.';
  }

  @override
  String get placesPremiumFeaturesList => '• Exploración ilimitada de lugares\n• Búsqueda avanzada de ubicaciones\n• Información comercial en tiempo real\n• Todas las funciones premium';

  @override
  String get pptxPremiumDesc => 'Crea presentaciones profesionales de PowerPoint con asistencia de IA. Esta función está disponible solo para suscriptores Premium.';

  @override
  String get premiumBenefits => '✨ Beneficios Premium:';

  @override
  String get pptxPremiumBenefitsList => '• Crear presentaciones PPTX profesionales\n• Generación ilimitada de presentaciones\n• Temas y diseños personalizados\n• Todas las funciones premium de IA desbloqueadas';

  @override
  String get aiImageGenerationTitle => 'Generación de Imágenes IA';

  @override
  String get aiImageGenerationSubtitle => 'Describe lo que quieres crear';

  @override
  String get tipsTitle => '💡 Consejos:';

  @override
  String get aiImageTips => '• Estilo: realista, caricatura, arte digital\n• Detalles de iluminación y ambiente\n• Colores y composición';

  @override
  String get aiImagePremiumTitle => 'Generación de Imágenes IA - Función Premium';

  @override
  String get aiImagePremiumDesc => 'Crea obras de arte e imágenes impresionantes desde tu imaginación. Esta función está disponible para suscriptores Premium.';

  @override
  String get aiPersonality => 'Personalidad de la IA';

  @override
  String get resetToDefault => 'Restablecer a Predeterminado';

  @override
  String get resetToDefaultConfirm => '¿Estás seguro de que quieres restablecer a la configuración predeterminada de personalidad IA? Esto sobrescribirá todas las configuraciones personalizadas.';

  @override
  String get aiPersonalitySettingsSaved => 'Configuración de personalidad de IA guardada';

  @override
  String get saveFailedTryAgain => 'Error al guardar, por favor intenta de nuevo';

  @override
  String errorSaving(String error) {
    return 'Error al guardar: $error';
  }

  @override
  String get resetToDefaultSettings => 'Restablecer a configuración predeterminada';

  @override
  String resetFailed(String error) {
    return 'Error al reiniciar: $error';
  }

  @override
  String get aiAvatarUpdatedSaved => '¡Avatar IA actualizado y guardado!';

  @override
  String get failedUpdateAiAvatar => 'Error al actualizar avatar IA. Por favor intenta de nuevo.';

  @override
  String get friendly => 'Amigable';

  @override
  String get professional => 'Profesional';

  @override
  String get witty => 'Ingenioso';

  @override
  String get caring => 'Cariñoso';

  @override
  String get energetic => 'Enérgico';

  @override
  String get serious => 'Serio';

  @override
  String get light => 'Ligero';

  @override
  String get dry => 'Seco';

  @override
  String get heavy => 'Pesado';

  @override
  String get casual => 'Casual';

  @override
  String get formal => 'Formal';

  @override
  String get techSavvy => 'Experto en Tecnología';

  @override
  String get supportive => 'Solidario';

  @override
  String get concise => 'Conciso';

  @override
  String get detailed => 'Detallado';

  @override
  String get generalKnowledge => 'Conocimiento General';

  @override
  String get technology => 'Tecnología';

  @override
  String get business => 'Negocios';

  @override
  String get creative => 'Creativo';

  @override
  String get academic => 'Académico';

  @override
  String get done => 'Hecho';

  @override
  String get previewTextSize => 'Vista previa del tamaño del texto';

  @override
  String get adjustSliderTextSize => 'Ajusta el deslizador abajo para cambiar el tamaño del texto';

  @override
  String get textSizeChangeNote => 'Usa el control para previsualizar el texto en HowAI.';

  @override
  String get resetToDefaultButton => 'Restablecer a Predeterminado';

  @override
  String get defaultFontSize => 'Predeterminado';

  @override
  String get editProfile => 'Editar Perfil';

  @override
  String get save => 'Guardar';

  @override
  String get tapToChangePhoto => 'Toca para cambiar foto';

  @override
  String get displayName => 'Nombre para Mostrar';

  @override
  String get enterYourName => 'Ingresa tu nombre';

  @override
  String get avatarUpdatedSaved => '¡Avatar actualizado y guardado!';

  @override
  String get failedUpdateAvatar => 'Error al actualizar avatar. Por favor intenta de nuevo.';

  @override
  String get premiumBadge => 'DE PRIMERA CALIDAD';

  @override
  String get howAiUnderstandsYou => 'Cómo la IA te entiende';

  @override
  String get unlockPersonalizedAiAnalysis => 'Desbloquear análisis personalizado de IA';

  @override
  String get chatMoreToHelpAi => 'Chatea más para ayudar a la IA a entender tus preferencias';

  @override
  String get friendlyDirectAnalytical => 'Amigable, directo, analítico...';

  @override
  String get interests => 'Intereses';

  @override
  String get technologyProductivityAi => 'Tecnología, productividad, IA...';

  @override
  String get personality => 'Personalidad';

  @override
  String get curiousDetailOriented => 'Curioso, orientado a los detalles...';

  @override
  String get expertise => 'Experiencia';

  @override
  String get intermediateToAdvanced => 'Intermedio a avanzado...';

  @override
  String get unlockAiInsights => 'Desbloquear Insights IA';

  @override
  String get upgradeToPremium => 'Actualizar a Premium';

  @override
  String get profileAndAbout => 'Perfil y Acerca de';

  @override
  String get about => 'Acerca de';

  @override
  String get aboutHowAi => 'Acerca de HowAI';

  @override
  String get learnStoryBehindApp => 'Conoce la historia detrás de la aplicación';

  @override
  String get user => 'Usuario';

  @override
  String get howAiAgent => 'Agente HowAI';

  @override
  String get resetUsageStatistics => 'Reiniciar Estadísticas de Uso';

  @override
  String get failedResetUsageStatistics => 'Error al reiniciar estadísticas de uso';

  @override
  String get debugReviewThreshold => 'Debug: Umbral de Revisión';

  @override
  String currentAiMessages(int count) {
    return 'Mensajes IA actuales: $count';
  }

  @override
  String currentThreshold(int count) {
    return 'Umbral actual: $count';
  }

  @override
  String get setNewThreshold => 'Establecer nuevo umbral (1-20):';

  @override
  String get enterThreshold => 'Ingresar umbral (1-20)';

  @override
  String get enterValidNumber => 'Por favor ingresa un número válido entre 1 y 20';

  @override
  String get set => 'Establecer';

  @override
  String get streetViewUrlCopied => '¡URL de Street View copiada!';

  @override
  String get couldNotOpenStreetView => 'No se pudo abrir Street View';

  @override
  String get premiumAccount => 'Cuenta Premium';

  @override
  String get freeAccount => 'Cuenta Gratuita';

  @override
  String get unlimitedAccessAllFeatures => 'Acceso ilimitado a todas las funciones';

  @override
  String get weeklyUsageLimitsApply => 'Se aplican límites de uso semanal';

  @override
  String get featureAccess => 'Acceso a funciones';

  @override
  String get weeklyUsage => 'Uso Semanal';

  @override
  String get pdfGeneration => 'Generación de PDF';

  @override
  String get placesExplorer => 'Explorador de lugares';

  @override
  String get presentationMaker => 'Creador de presentaciones';

  @override
  String get sharesDocumentAnalysisQuota => 'Comparte cuota de Análisis de Documentos';

  @override
  String get usageReset => 'Reinicio de Uso';

  @override
  String get weeklyResetSchedule => 'Horario de Reinicio Semanal';

  @override
  String get usageWillResetSoon => 'El uso se reiniciará pronto';

  @override
  String get resetsTomorrow => 'Se reinicia mañana';

  @override
  String get voiceResponse => 'Respuesta de Voz';

  @override
  String get automaticallyPlayAiResponses => 'Reproducir automáticamente respuestas IA con voz';

  @override
  String get systemVoice => 'Voz del Sistema';

  @override
  String get selectedVoice => 'Voz Seleccionada';

  @override
  String get unknownVoice => 'Desconocido';

  @override
  String get voiceSpeed => 'Velocidad de Voz';

  @override
  String get elevenLabsAiVoices => 'Voces IA de ElevenLabs';

  @override
  String get premiumRequired => 'Premium Requerido';

  @override
  String get upgrade => 'Actualizar';

  @override
  String get premiumFeature => 'Función Premium';

  @override
  String get upgradeToPremiumVoice => 'Actualizar a Premium para voces IA';

  @override
  String get enterCityOrAddress => 'Ingresa ciudad o dirección';

  @override
  String get tokyoParisExample => 'ej. \"Tokio\", \"París\", \"Calle Principal 123\"';

  @override
  String get optionalBestPizza => 'Opcional: ej. \"mejor pizza\", \"hotel de lujo\"';

  @override
  String get futuristicCityExample => 'ej. Una ciudad futurista al atardecer con autos voladores';

  @override
  String searchFailed(String error) {
    return 'Error en la búsqueda: $error';
  }

  @override
  String get aiAvatarNameHint => 'ej. Alex, Agente, Asistente, etc.';

  @override
  String errorSavingAi(Object error) {
    return 'Error al guardar: $error';
  }

  @override
  String resetFailedAi(Object error) {
    return 'Error al reiniciar: $error';
  }

  @override
  String get aiAvatarUpdated => '¡Avatar IA actualizado y guardado!';

  @override
  String get failedUpdateAiAvatarMsg => 'Error al actualizar avatar IA. Por favor intenta de nuevo.';

  @override
  String get saveButton => 'Guardar';

  @override
  String get resetToDefaultTooltip => 'Restablecer a Predeterminado';

  @override
  String get featureShowcaseToolsModeTitle => '🔧 Modo Herramientas';

  @override
  String get featureShowcaseToolsModeDesc => '¡Cambia entre el modo Chat para conversaciones y el modo Herramientas para acciones rápidas como generación de imágenes, creación de PDF y más!';

  @override
  String get featureShowcaseQuickActionsTitle => '⚡ Acciones Rápidas';

  @override
  String get featureShowcaseQuickActionsDesc => 'Toca aquí para acceder a herramientas rápidas como generación de imágenes, creación de PDF, traducción, presentaciones y descubrimiento de ubicaciones.';

  @override
  String get featureShowcaseWebSearchTitle => '🌐 Búsqueda Web en Tiempo Real';

  @override
  String get featureShowcaseWebSearchDesc => '¡Obtén información actualizada de internet! Perfecto para eventos actuales, precios de acciones y datos en vivo.';

  @override
  String get featureShowcaseDeepResearchTitle => '🧠 Modo Investigación Profunda';

  @override
  String get featureShowcaseDeepResearchDesc => 'Accede a nuestro modelo de razonamiento más avanzado para análisis complejos y resolución exhaustiva de problemas.';

  @override
  String get featureShowcaseDrawerButtonTitle => '📋 Conversaciones y Configuración';

  @override
  String get featureShowcaseDrawerButtonDesc => 'Toca aquí para abrir el panel lateral donde puedes ver todas tus conversaciones, buscar en ellas y acceder a tu configuración.';

  @override
  String get placesExplorerTitle => 'Explorador de Lugares';

  @override
  String get placesExplorerDesc => 'Encuentra restaurantes, atracciones y servicios en cualquier lugar con insights de IA';

  @override
  String get documentAnalysisTitle => 'Análisis de Documentos';

  @override
  String get webSearchUpgradeTitle => 'Actualización de Búsqueda Web';

  @override
  String get webSearchUpgradeDesc => 'Esta función requiere una suscripción premium. Por favor, actualiza para usar esta función.';

  @override
  String get deepResearchUpgradeTitle => 'Modo de Investigación Profunda';

  @override
  String get deepResearchUpgradeDesc => 'El Modo de Investigación Profunda utiliza razonamiento avanzado gpt-5.2 para análisis más profundos e insights. Esta función premium proporciona explicaciones completas, múltiples perspectivas y razonamiento lógico más profundo.\n\n¡Actualiza para acceder a capacidades de IA mejoradas!';

  @override
  String get hideKeyboard => 'Ocultar teclado';

  @override
  String get knowledgeHubTitle => 'Centro de conocimiento';

  @override
  String get knowledgeHubPremiumDialogTitle => 'Centro de conocimiento (Premium)';

  @override
  String get knowledgeHubPremiumDialogMessage => 'Knowledge Hub ayuda a HowAI a recordar sus preferencias, hechos y objetivos personales en las conversaciones.\n\nActualice a Premium para utilizar esta función.';

  @override
  String get knowledgeHubReturn => 'Devolver';

  @override
  String get knowledgeHubGoToSubscription => 'Ir a suscripción';

  @override
  String get knowledgeHubNewMemoryTitle => 'Nueva memoria';

  @override
  String get knowledgeHubEditMemoryTitle => 'Editar memoria';

  @override
  String get knowledgeHubDeleteDialogTitle => 'Eliminar memoria';

  @override
  String get knowledgeHubDeleteDialogMessage => '¿Eliminar este elemento de memoria? Esto no se puede deshacer.';

  @override
  String get knowledgeHubUseRecentChatMessage => 'Usar mensaje de chat reciente';

  @override
  String get knowledgeHubAttachDocument => 'Adjuntar documento';

  @override
  String get knowledgeHubAttachingDocument => 'Adjuntando documento...';

  @override
  String get knowledgeHubAttachedSources => 'Fuentes adjuntas';

  @override
  String get knowledgeHubFieldTitle => 'Título';

  @override
  String get knowledgeHubFieldShortTitleHint => 'Título de memoria corta';

  @override
  String get knowledgeHubFieldContent => 'Contenido';

  @override
  String get knowledgeHubFieldRememberContentHint => '¿Qué debería recordar HowAI?';

  @override
  String get knowledgeHubDocumentTextHidden => 'El texto del documento permanece oculto aquí. HowAI utilizará el contenido del documento extraído en el contexto de la memoria.';

  @override
  String get knowledgeHubFieldType => 'Tipo';

  @override
  String get knowledgeHubFieldTags => 'Etiquetas';

  @override
  String get knowledgeHubFieldTagsOptional => 'Etiquetas (opcional)';

  @override
  String get knowledgeHubFieldTagsHint => 'coma, separados, etiquetas';

  @override
  String get knowledgeHubPinned => 'Fijado';

  @override
  String get knowledgeHubPinnedOnly => 'Solo fijado';

  @override
  String get knowledgeHubUseInContext => 'Uso en contexto de IA';

  @override
  String get knowledgeHubAllTypes => 'Todos los tipos';

  @override
  String get knowledgeHubApply => 'Aplicar';

  @override
  String get knowledgeHubEdit => 'Editar';

  @override
  String get knowledgeHubPin => 'Alfiler';

  @override
  String get knowledgeHubUnpin => 'Desprender';

  @override
  String get knowledgeHubDisableInContext => 'Deshabilitar en contexto';

  @override
  String get knowledgeHubEnableInContext => 'Habilitar en contexto';

  @override
  String get knowledgeHubFiltersTitle => 'Filtros';

  @override
  String get knowledgeHubFiltersTooltip => 'Filtros';

  @override
  String get knowledgeHubSearchHint => 'memoria de búsqueda';

  @override
  String get knowledgeHubNoMatches => 'Ningún elemento de la memoria coincide con sus filtros.';

  @override
  String get knowledgeHubModeFromChat => 'Desde el chat';

  @override
  String get knowledgeHubModeFromChatDesc => 'Guardar un mensaje reciente como memoria';

  @override
  String get knowledgeHubModeTypeManually => 'Escriba manualmente';

  @override
  String get knowledgeHubModeTypeManuallyDesc => 'Escribe una entrada de memoria personalizada';

  @override
  String get knowledgeHubModeFromDocument => 'Del documento';

  @override
  String get knowledgeHubModeFromDocumentDesc => 'Adjunte archivos y almacene el conocimiento extraído';

  @override
  String get knowledgeHubSelectMessageToLink => 'Seleccione un mensaje para vincular';

  @override
  String get knowledgeHubSpeakerYou => 'Tú';

  @override
  String get knowledgeHubSpeakerHowAi => 'CómoAI';

  @override
  String get knowledgeHubMemoryTypePreference => 'Preferencia';

  @override
  String get knowledgeHubMemoryTypeFact => 'Hecho';

  @override
  String get knowledgeHubMemoryTypeGoal => 'Meta';

  @override
  String get knowledgeHubMemoryTypeConstraint => 'Restricción';

  @override
  String get knowledgeHubMemoryTypeOther => 'Otro';

  @override
  String get knowledgeHubSourceStatusProcessing => 'Tratamiento';

  @override
  String get knowledgeHubSourceStatusReady => 'Listo';

  @override
  String get knowledgeHubSourceStatusFailed => 'Fallido';

  @override
  String get knowledgeHubDefaultSavedMemoryTitle => 'Memoria guardada';

  @override
  String get knowledgeHubDefaultDocumentMemoryTitle => 'Memoria de documentos';

  @override
  String get knowledgeHubPremiumBlockedTitle => 'Knowledge Hub es una función Premium';

  @override
  String get knowledgeHubPremiumBlockedDesc => 'Guarde los detalles clave una vez y HowAI los recordará en chats futuros para que no tenga que repetirlos.';

  @override
  String get knowledgeHubFeatureCaptureTitle => 'Captura lo que importa';

  @override
  String get knowledgeHubFeatureCaptureDesc => 'Guarde preferencias, objetivos y restricciones directamente desde los mensajes.';

  @override
  String get knowledgeHubFeatureRepliesTitle => 'Obtenga respuestas más inteligentes';

  @override
  String get knowledgeHubFeatureRepliesDesc => 'La memoria relevante se utiliza en contexto para que las respuestas se sientan más personales y consistentes.';

  @override
  String get knowledgeHubFeatureControlTitle => 'Controla tu memoria';

  @override
  String get knowledgeHubFeatureControlDesc => 'Edite, fije, deshabilite o elimine elementos en cualquier momento desde un solo lugar.';

  @override
  String get knowledgeHubSettingsTitle => 'Memoria y personalización';

  @override
  String get knowledgeHubSettingsDescription => 'Elige cuándo HowAI puede usar o aprender datos duraderos. Los secretos y datos sensibles no se guardan automáticamente.';

  @override
  String get knowledgeHubPersonalization => 'Usar memoria en las respuestas';

  @override
  String get knowledgeHubPersonalizationDesc => 'Usa elementos activos del Centro de conocimiento para personalizar el chat y la voz.';

  @override
  String get knowledgeHubLearnChats => 'Aprender de chats más largos';

  @override
  String get knowledgeHubLearnChatsDesc => 'Revisa datos útiles indicados por el usuario después de conversaciones significativas.';

  @override
  String get knowledgeHubLearnVoice => 'Aprender después de llamadas de voz';

  @override
  String get knowledgeHubLearnVoiceDesc => 'Revisa llamadas con al menos cinco turnos del usuario para encontrar datos duraderos.';

  @override
  String get knowledgeHubSettingsSave => 'Guardar ajustes';

  @override
  String get knowledgeHubSettingsSaved => 'Ajustes de memoria guardados.';

  @override
  String knowledgeHubSuggestedTitle(int count) {
    return 'Recuerdos sugeridos ($count)';
  }

  @override
  String get knowledgeHubSuggestedDescription => 'Revisa los datos que HowAI dedujo antes de usarlos.';

  @override
  String get knowledgeHubSuggestionAdd => 'Añadir';

  @override
  String get knowledgeHubSuggestionDismiss => 'Descartar';

  @override
  String get knowledgeHubSuggestionReviewFailed => 'No se pudo actualizar ese recuerdo sugerido.';

  @override
  String get knowledgeHubUpgradeToPremium => 'Actualizar a Premium';

  @override
  String get knowledgeHubWhatIsTitle => '¿Qué es el Centro de Conocimiento?';

  @override
  String get knowledgeHubWhatIsDesc => 'Un espacio de memoria personal donde guarda los detalles clave una vez, para que HowAI pueda usarlos en futuras respuestas.';

  @override
  String get knowledgeHubHowToStartTitle => 'Cómo empezar';

  @override
  String get knowledgeHubStep1 => 'Toque Nueva memoria o use Guardar desde cualquier mensaje de chat.';

  @override
  String get knowledgeHubStep2 => 'Elija el tipo (Preferencia, Objetivo, Hecho, Restricción).';

  @override
  String get knowledgeHubStep3 => 'Agregue etiquetas para que la memoria sea más fácil de comparar más adelante.';

  @override
  String get knowledgeHubStep4 => 'Fija recuerdos críticos para priorizarlos en contexto.';

  @override
  String get knowledgeHubExampleTitle => 'Recuerdos de ejemplo';

  @override
  String get knowledgeHubExamplePreferenceContent => 'Mantenga mis resúmenes breves y con viñetas.';

  @override
  String get knowledgeHubExampleGoalContent => 'Me estoy preparando para entrevistas de gerente de producto.';

  @override
  String get knowledgeHubExampleConstraintContent => 'No incluya rutas de archivos locales en la salida traducida.';

  @override
  String get knowledgeHubSnackDuplicateMemory => 'Ya existe un recuerdo similar.';

  @override
  String get knowledgeHubSnackCreateFailed => 'No se pudo crear la memoria.';

  @override
  String get knowledgeHubSnackUpdateFailed => 'No se pudo actualizar la memoria.';

  @override
  String get knowledgeHubSnackPinUpdateFailed => 'No se pudo actualizar el estado del pin.';

  @override
  String get knowledgeHubSnackActiveUpdateFailed => 'No se pudo actualizar el estado activo.';

  @override
  String get knowledgeHubSnackDeleteFailed => 'No se pudo eliminar la memoria.';

  @override
  String get knowledgeHubSnackLinkedTrimmed => 'El mensaje vinculado se recortó para ajustarse a la longitud de la memoria.';

  @override
  String get knowledgeHubSnackAttachExtractFailed => 'No se pudo adjuntar ni extraer el documento.';

  @override
  String get knowledgeHubSnackAddTextOrAttach => 'Agregue texto o adjunte un documento legible antes de guardar.';

  @override
  String get knowledgeHubNoRecentMessages => 'No se encontraron mensajes recientes.';

  @override
  String get knowledgeHubSnackNothingToSave => 'Nada que salvar de este mensaje.';

  @override
  String get knowledgeHubSnackSaved => 'Guardado en Knowledge Hub.';

  @override
  String get knowledgeHubSnackAlreadyExists => 'Esta memoria ya existe en tu Knowledge Hub.';

  @override
  String get knowledgeHubSnackSaveFailed => 'No se pudo guardar la memoria. Por favor inténtalo de nuevo.';

  @override
  String get knowledgeHubSnackTitleContentRequired => 'El título y el contenido son obligatorios.';

  @override
  String get knowledgeHubSaveDialogTitle => 'Guardar en el Centro de conocimiento';

  @override
  String get knowledgeHubUpgradeLimitMessage => 'Knowledge Hub es una función Premium. Actualice para guardar y reutilizar recuerdos personales en las conversaciones.';

  @override
  String get knowledgeHubUpgradeBenefit1 => 'Guarde la memoria personal de los mensajes de chat';

  @override
  String get knowledgeHubUpgradeBenefit2 => 'Utilice el contexto de la memoria guardada en las respuestas de IA';

  @override
  String get knowledgeHubUpgradeBenefit3 => 'Administre y organice su centro de conocimiento';

  @override
  String get knowledgeHubMoreActions => 'Más';

  @override
  String get knowledgeHubAddToMemory => 'Agregar a la memoria';

  @override
  String get knowledgeHubAddToMemoryDesc => 'Guardar al instante desde este mensaje';

  @override
  String get knowledgeHubReviewAndSave => 'Revisar y guardar';

  @override
  String get knowledgeHubReviewAndSaveDesc => 'Editar título, contenido, tipo y etiquetas';

  @override
  String get knowledgeHubQuickTranslate => 'traducción rápida';

  @override
  String get knowledgeHubRecentTargets => 'Objetivos recientes';

  @override
  String get knowledgeHubChooseLanguage => 'Elige idioma';

  @override
  String get knowledgeHubTranslateToAnotherLanguage => 'Traducir a otro idioma';

  @override
  String knowledgeHubTranslateTo(String language) {
    return 'Traducir a $language';
  }

  @override
  String get leaveReview => 'Dejar reseña';

  @override
  String get voiceSamplePreviewText => 'Hola, esta es una vista previa de voz de muestra de HowAI.';

  @override
  String get voiceSampleGenerateFailed => 'No se puede generar audio de muestra.';

  @override
  String get voiceSampleUnavailable => 'La muestra de voz no está disponible. Por favor revisa la configuración de ElevenLabs.';

  @override
  String get voiceSamplePlayFailed => 'No se pudo reproducir la muestra de voz.';

  @override
  String get voicePlaybackHowItWorksTitle => 'Cómo funciona la reproducción de voz';

  @override
  String get voicePlaybackHowItWorksFree => 'Gratis: usa la voz de tu dispositivo para reproducir mensajes.';

  @override
  String get voicePlaybackHowItWorksPremium => 'Premium: cambia a las voces de ElevenLabs para obtener un sonido más natural.';

  @override
  String get voicePlaybackHowItWorksTrySample => 'Utilice el botón de reproducción de muestra para probar las voces antes de elegir.';

  @override
  String get voicePlaybackHowItWorksSpeedNote => 'La velocidad de voz del sistema y la velocidad de ElevenLabs se configuran por separado.';

  @override
  String get voiceFreeSystemTitle => 'Voz del sistema gratuito';

  @override
  String get voiceDeviceTtsTitle => 'Texto a voz del dispositivo';

  @override
  String get voiceDeviceTtsDescription => 'Voz gratuita que lee las respuestas de IA con el motor de tu dispositivo.';

  @override
  String get voiceStopSample => 'Detener muestra';

  @override
  String get voicePlaySample => 'Reproducir muestra';

  @override
  String get voiceLoadingVoices => 'Cargando voces disponibles...';

  @override
  String voiceSystemSpeed(String speed) {
    return 'Velocidad de voz del sistema (${speed}x)';
  }

  @override
  String get voiceSystemSpeedDescription => 'Se utiliza para la reproducción gratuita de texto a voz en dispositivos.';

  @override
  String get voiceSpeedMinSystem => '0,5x';

  @override
  String get voiceSpeedMaxSystem => '1,2x';

  @override
  String get voicePremiumElevenLabsTitle => 'Voces premium de ElevenLabs';

  @override
  String get voicePremiumElevenLabsDesc => 'Voces AI con calidad de estudio con tono y claridad más ricos.';

  @override
  String get voicePremiumEngineTitle => 'Motor de reproducción premium';

  @override
  String get voiceSystemTts => 'Sistema TTS';

  @override
  String get voiceElevenLabs => 'oncelabs';

  @override
  String voiceElevenLabsSpeed(String speed) {
    return 'Velocidad de ElevenLabs (${speed}x)';
  }

  @override
  String get voiceSpeedMinElevenLabs => '0,8x';

  @override
  String get voiceSpeedMaxElevenLabs => '1,5x';

  @override
  String get voicePremiumUpgradeDescription => 'Actualice a Premium para desbloquear voces naturales de ElevenLabs y vista previa de voz.';

  @override
  String get account => 'Cuenta';

  @override
  String get signedIn => 'Sesión iniciada';

  @override
  String get signIn => 'Iniciar sesión';

  @override
  String get signUp => 'Registrarse';

  @override
  String get signInToHowAI => 'Iniciar sesión en HowAI';

  @override
  String get signUpToHowAI => 'Registrarse en HowAI';

  @override
  String get continueWithGoogle => 'Continuar con Google';

  @override
  String get continueWithApple => 'Continuar con Apple';

  @override
  String get orContinueWithEmail => 'O continuar con correo electrónico';

  @override
  String get emailAddress => 'Correo electrónico';

  @override
  String get emailPlaceholder => 'you@example.com';

  @override
  String get password => 'Contraseña';

  @override
  String get pleaseEnterYourEmail => 'Ingresa tu correo electrónico';

  @override
  String get pleaseEnterValidEmail => 'Ingresa un correo electrónico válido';

  @override
  String get pleaseEnterYourPassword => 'Ingresa tu contraseña';

  @override
  String get passwordMustBeAtLeast6Characters => 'La contraseña debe tener al menos 6 caracteres';

  @override
  String get alreadyHaveAnAccountSignIn => '¿Ya tienes una cuenta? Inicia sesión';

  @override
  String get dontHaveAnAccountSignUp => '¿No tienes una cuenta? Regístrate';

  @override
  String get continueWithoutAccount => 'Continuar sin cuenta';

  @override
  String get yourDataWillOnlyBeStoredLocallyOnThisDevice => 'Tus datos solo se almacenarán localmente en este dispositivo';

  @override
  String get syncYourDataAcrossDevices => 'Sincroniza tus datos entre dispositivos';

  @override
  String get userProfile => 'Perfil de usuario';

  @override
  String get defaultUserName => 'Usuario';

  @override
  String get knowledgeHubManageSavedMemory => 'Gestionar memoria guardada';

  @override
  String get chatLandingTitle => '¿En qué puedo ayudarte?';

  @override
  String get chatLandingSubtitle => 'Escribe, habla o muéstrame lo que ves.';

  @override
  String get chatLandingTipCompact => 'Consejo: toca + para usar fotos, archivos, PDF y herramientas de imagen.';

  @override
  String get chatLandingTipFull => 'Consejo: toca + para usar fotos, archivos, escanear a PDF, traducción y generación de imágenes.';

  @override
  String get premiumBannerTitle1 => 'Desbloquea todo tu potencial';

  @override
  String get premiumBannerSubtitle1 => 'Las funciones premium te están esperando';

  @override
  String get premiumBannerTitle2 => '¿Listo para creatividad sin límites?';

  @override
  String get premiumBannerSubtitle2 => 'Elimina todos los límites con Premium';

  @override
  String get premiumBannerTitle3 => 'Lleva tu experiencia de IA más lejos';

  @override
  String get premiumBannerSubtitle3 => 'Premium desbloquea todo';

  @override
  String get premiumBannerTitle4 => 'Descubre las funciones premium';

  @override
  String get premiumBannerSubtitle4 => 'Acceso ilimitado a IA avanzada';

  @override
  String get premiumBannerTitle5 => 'Acelera tu flujo de trabajo';

  @override
  String get premiumBannerSubtitle5 => 'Premium lo hace todo posible';

  @override
  String get voiceCallFeatureTitle => 'Voz y visión';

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
  String get voiceCallOneMinuteRemaining => 'Queda 1 minuto en esta llamada';

  @override
  String get voiceCallSelectProfileFirst => 'Selecciona un perfil primero.';

  @override
  String get voiceCallMicrophoneDeniedPermanently => 'Se denegó el acceso al micrófono. Actívalo en Configuración > Privacidad > Micrófono.';

  @override
  String get voiceCallMicrophoneRequired => 'Se requiere permiso de micrófono para las llamadas de voz.';

  @override
  String get voiceCallNotConfigured => 'La llamada de voz no está configurada. Revisa tu configuración.';

  @override
  String get voiceCallConnectionTimedOut => 'La conexión agotó el tiempo. Inténtalo de nuevo.';

  @override
  String get voiceCallConnectionFailed => 'No se pudo conectar la llamada de voz. Inténtalo de nuevo.';

  @override
  String get voiceCallConnectionIssue => 'Hubo un problema de conexión durante la llamada de voz. Inténtalo de nuevo.';

  @override
  String get voiceCallEndedTitle => 'Llamada finalizada';

  @override
  String voiceCallSaveTranscriptPrompt(String duration) {
    return 'Tu llamada de $duration se ha grabado.\n\n¿Quieres guardar la transcripción como una conversación nueva?';
  }

  @override
  String get voiceCallDiscard => 'Descartar';

  @override
  String get voiceCallSaveAndView => 'Guardar y ver';

  @override
  String get voiceCallTranscriptSaveFailed => 'No se pudo guardar la transcripción. Inténtalo de nuevo.';

  @override
  String get voiceCallSavingTranscript => 'Guardando transcripción...';

  @override
  String get voiceCallMicMuted => 'Micrófono silenciado';

  @override
  String get voiceCallAiSpeaking => 'La IA está hablando...';

  @override
  String get voiceCallConnecting => 'Conectando...';

  @override
  String get voiceCallTapToStart => 'Toca para empezar';

  @override
  String voiceCallElapsed(String time) {
    return 'Transcurrido: $time';
  }

  @override
  String get voiceCallFreeTier => 'Plan gratuito';

  @override
  String get voiceCallCalling => 'Llamando...';

  @override
  String get voiceCallConnected => 'Conectado';

  @override
  String get voiceCallUnmute => 'Activar micrófono';

  @override
  String get voiceCallMute => 'Silenciar';

  @override
  String get voiceCallEndCall => 'Finalizar llamada';

  @override
  String voiceCallConversationTitle(String time) {
    return 'Llamada de voz - $time';
  }

  @override
  String get speakButtonLabel => 'Hablar';

  @override
  String get speakButtonTooltip => 'Iniciar llamada de voz';

  @override
  String get back => 'Atrás';

  @override
  String get menu => 'Menú';

  @override
  String get voiceNoVoicesAvailable => 'No hay voces disponibles en este dispositivo';

  @override
  String get memory => 'Memoria';

  @override
  String get research => 'Investigación';

  @override
  String get thinkingLevel => 'Nivel de razonamiento';

  @override
  String get thinkingAuto => 'Automático';

  @override
  String get thinkingFast => 'Rápido';

  @override
  String get thinkingBalanced => 'Equilibrado';

  @override
  String get thinkingDeep => 'Profundo';

  @override
  String get thinkingLevelNote => 'Los niveles más altos tardan más y usan más tokens de razonamiento.';

  @override
  String get deleteAccount => 'Eliminar cuenta';

  @override
  String get deleteAccountTitle => '¿Eliminar tu cuenta?';

  @override
  String get deleteAccountWarning => 'Todos los datos asociados a tu cuenta se eliminan de forma permanente: conversaciones, mensajes, archivos adjuntos, recuerdos, recordatorios y automatizaciones. Las suscripciones de las tiendas no se cancelan: cancélalas en Google Play o App Store para evitar futuros cargos.';

  @override
  String get deleteAccountConfirm => 'Eliminar cuenta';

  @override
  String get deleteAccountFailed => 'No se pudo eliminar la cuenta. Inténtalo de nuevo.';

  @override
  String get exportMyData => 'Exportar mis datos';

  @override
  String get exportMyDataSuccess => 'Datos exportados.';

  @override
  String get exportMyDataFailed => 'No se pudieron exportar tus datos. Inténtalo de nuevo.';

  @override
  String get restorePurchasesSuccess => 'Tu suscripción se restauró.';
}
