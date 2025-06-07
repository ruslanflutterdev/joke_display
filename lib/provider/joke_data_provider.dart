import 'package:flutter/material.dart';
import 'package:joke_display/models/joke_model.dart';

class JokeDataProvider extends InheritedWidget {
  final List<JokeModel> favoriteJokes;
  final Function(JokeModel) addJoke;
  final Function(JokeModel) removeJoke;

  const JokeDataProvider({
    super.key,
    required super.child,
    required this.favoriteJokes,
    required this.addJoke,
    required this.removeJoke,
  });

  static  JokeDataProvider of(BuildContext context) {
    final result = context
        .dependOnInheritedWidgetOfExactType<JokeDataProvider>();
    if (result == null) {
      throw Exception('JokeDataProvider не найден в контексте');
    }
    return result;
  }

  @override
  bool updateShouldNotify(covariant JokeDataProvider oldWidget) {
    return favoriteJokes != oldWidget.favoriteJokes;
  }
}
