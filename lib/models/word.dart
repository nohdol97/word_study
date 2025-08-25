class Word {
  final int? id;
  final String english;
  final String korean;
  final String? pronunciation;
  final List<String> examples;
  final List<String> exampleTranslations;
  final String category;
  final bool isMemorized;
  final int reviewCount;
  final DateTime? lastReviewDate;
  final int difficulty;

  Word({
    this.id,
    required this.english,
    required this.korean,
    this.pronunciation,
    required this.examples,
    required this.exampleTranslations,
    required this.category,
    this.isMemorized = false,
    this.reviewCount = 0,
    this.lastReviewDate,
    this.difficulty = 3,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'english': english,
      'korean': korean,
      'pronunciation': pronunciation,
      'examples': examples.join('|||'),
      'exampleTranslations': exampleTranslations.join('|||'),
      'category': category,
      'isMemorized': isMemorized ? 1 : 0,
      'reviewCount': reviewCount,
      'lastReviewDate': lastReviewDate?.toIso8601String(),
      'difficulty': difficulty,
    };
  }

  factory Word.fromMap(Map<String, dynamic> map) {
    return Word(
      id: map['id'],
      english: map['english'],
      korean: map['korean'],
      pronunciation: map['pronunciation'],
      examples: (map['examples'] as String).split('|||'),
      exampleTranslations: (map['exampleTranslations'] as String).split('|||'),
      category: map['category'],
      isMemorized: map['isMemorized'] == 1,
      reviewCount: map['reviewCount'] ?? 0,
      lastReviewDate: map['lastReviewDate'] != null 
          ? DateTime.parse(map['lastReviewDate']) 
          : null,
      difficulty: map['difficulty'] ?? 3,
    );
  }

  Word copyWith({
    int? id,
    String? english,
    String? korean,
    String? pronunciation,
    List<String>? examples,
    List<String>? exampleTranslations,
    String? category,
    bool? isMemorized,
    int? reviewCount,
    DateTime? lastReviewDate,
    int? difficulty,
  }) {
    return Word(
      id: id ?? this.id,
      english: english ?? this.english,
      korean: korean ?? this.korean,
      pronunciation: pronunciation ?? this.pronunciation,
      examples: examples ?? this.examples,
      exampleTranslations: exampleTranslations ?? this.exampleTranslations,
      category: category ?? this.category,
      isMemorized: isMemorized ?? this.isMemorized,
      reviewCount: reviewCount ?? this.reviewCount,
      lastReviewDate: lastReviewDate ?? this.lastReviewDate,
      difficulty: difficulty ?? this.difficulty,
    );
  }
}