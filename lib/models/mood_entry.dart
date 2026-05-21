class MoodEntry {
  final String mood;
  final String emoji;
  final String note;
  final DateTime createdAt;

  const MoodEntry({
    required this.mood,
    required this.emoji,
    required this.note,
    required this.createdAt,
  });

  Map<String, dynamic> toJson() {
    return {
      'mood': mood,
      'emoji': emoji,
      'note': note,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory MoodEntry.fromJson(Map<String, dynamic> json) {
    return MoodEntry(
      mood: json['mood'] as String? ?? 'Neutral',
      emoji: json['emoji'] as String? ?? '😐',
      note: json['note'] as String? ?? '',
      createdAt: DateTime.tryParse(json['createdAt'] as String? ?? '') ?? DateTime.now(),
    );
  }
}
