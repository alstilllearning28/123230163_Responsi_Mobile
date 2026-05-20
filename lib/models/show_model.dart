class Show {
  final int id;
  final String title;
  final String thumbnail;
  final String genre;
  final String platform;
  final String? releaseDate;
  final String? publisher;
  final String? developer;
  final String? description;

  Show({
    required this.id,
    required this.title,
    required this.thumbnail,
    required this.genre,
    required this.platform,
    this.releaseDate,
    this.publisher,
    this.developer,
    this.description,
  });

  factory Show.fromJson(Map<String, dynamic> json) {
    return Show(
      id: json['id'] ?? 0,
      title: json['title'] ?? 'Unknown',
      thumbnail: json['thumbnail'] ?? '',
      genre: json['genre'] ?? '-',
      platform: json['platform'] ?? '-',
      releaseDate: json['release_date'] ?? '-',
      publisher: json['publisher'] ?? '-',
      developer: json['developer'] ?? '-',
      description: json['description'] ?? json['short_description'] ?? 'No description available.', 
    );
  }
}