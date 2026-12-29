class LogData {
  const LogData({
    required this.name,
    required this.time,
    required this.text,
    required this.avatar,
    required this.photo,
    this.aspectRatio,
    required this.likes,
    required this.comments,
  });

  final String name;
  final String time;
  final String text;
  final String avatar;
  final String photo;
  final double? aspectRatio;
  final int likes;
  final int comments;
}
