class VideoItem {
  final String persentase;
  final String title;
  final String poster;
  final String? year;
  final String? rating;
  final String? season;
  final String description;
  final String starring;
  final String? movies;

  VideoItem({
    required this.persentase,
    required this.title,
    required this.poster,
    this.year,
    this.rating,
    this.season,
    required this.description,
    required this.starring,
    this.movies
  });

  factory VideoItem.fromJson(Map<String, dynamic> json) {
    return VideoItem(
      persentase: json['persentase'],
      title: json['title'],
      poster: json['poster'],
      year: json['year'],
      rating: json['rating'],
      season: json['season'],
      description: json['description'],
      starring: json['starring'],
      movies: json['movies']
    );
  }
}