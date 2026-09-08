import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/ai_personality_provider.dart';
import '../providers/profile_provider.dart';
import '../providers/settings_provider.dart';

/// Titled app bar text that resolves the active personality's AI name.
///
/// Extracted from subscription_banner.dart (plan Section 5, dead-code
/// cluster D3): the file was dead apart from this class, which the chat
/// drawer header still uses, so the class survived in its own file while
/// the banner widgets were deleted.
class BrandedAppTitle extends StatelessWidget {
  final VoidCallback? onTap;

  const BrandedAppTitle({
    Key? key,
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<SettingsProvider>(
      builder: (context, settings, child) {
        return Consumer2<ProfileProvider, AIPersonalityProvider>(
          builder: (context, profileProvider, aiPersonalityProvider, child) {
            var aiName = 'HowAI';
            if (profileProvider.selectedProfileId != null) {
              final personality =
                  aiPersonalityProvider.getPersonalityForProfile(
                profileProvider.selectedProfileId!,
              );
              if (personality != null && personality.aiName.isNotEmpty) {
                aiName = personality.aiName;
              }
            }

            return GestureDetector(
              onTap: onTap,
              child: Text(
                aiName,
                style: TextStyle(
                  fontSize: settings.getScaledFontSize(18),
                  fontWeight: FontWeight.w600,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            );
          },
        );
      },
    );
  }
}
