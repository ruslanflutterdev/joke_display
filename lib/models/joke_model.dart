class JokeModel {
  final String? id;
  final String value;
  bool isFavorite;

  JokeModel({required this.id, required this.value, this.isFavorite = false});

  factory JokeModel.fromJson(Map<String, dynamic> json) {
    return JokeModel(id: json['id'] as String, value: json['value'] as String);
  }
}
