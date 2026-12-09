class Summary {
  final Titles titles;
  final String? description;
  final String extract;
  final Thumbnail? thumbnail;

  const Summary({
    required this.titles,
    this.description,
    required this.extract,
    this.thumbnail,
  });

  factory Summary.fromJson(Map<String, Object?> json) {
    return Summary(
      titles: Titles.fromJson(
        json['titles'] as Map<String, Object?>,
      ),
      description: json['description'] as String?,
      extract: json['extract'] as String? ?? '',
      thumbnail: json['thumbnail'] != null
          ? Thumbnail.fromJson(
              json['thumbnail'] as Map<String, Object?>,
            )
          : null,
    );
  }
}

class Titles {
  final String normalized;

  const Titles({
    required this.normalized,
  });

  factory Titles.fromJson(Map<String, Object?> json) {
    return Titles(
      normalized: json['normalized'] as String? ?? '',
    );
  }
}

class Thumbnail {
  final String source;

  const Thumbnail({
    required this.source,
  });

  factory Thumbnail.fromJson(Map<String, Object?> json) {
    return Thumbnail(
      source: json['source'] as String? ?? '',
    );
  }
}