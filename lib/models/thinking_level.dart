enum ThinkingLevel {
  auto,
  fast,
  balanced,
  deep;

  String? get reasoningEffort => switch (this) {
        ThinkingLevel.auto => null,
        ThinkingLevel.fast => 'low',
        ThinkingLevel.balanced => 'medium',
        ThinkingLevel.deep => 'high',
      };

  /// Explicit (non-auto) reasoning overrides are a Pro capability: the chat
  /// send path only forwards them when the user is premium.
  bool get requiresPremium => this != ThinkingLevel.auto;

  /// Stable key used to persist the choice. Uses the enum name so stored
  /// values survive reorderings; unknown/absent decodes to [auto].
  static const String storageKey = 'chat_thinking_level';

  static ThinkingLevel fromStorage(String? stored) {
    return ThinkingLevel.values.firstWhere(
      (level) => level.name == stored,
      orElse: () => ThinkingLevel.auto,
    );
  }

  String get storageName => name;
}

