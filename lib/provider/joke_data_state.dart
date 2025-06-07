import 'package:flutter/material.dart';
import 'package:joke_display/models/joke_model.dart';
import 'package:joke_display/provider/joke_data_provider.dart';

class JokeDataState extends StatefulWidget {
  final Widget child;

  const JokeDataState({super.key, required this.child});

  @override
  State<JokeDataState> createState() => _JokeDataStateState();
}

class _JokeDataStateState extends State<JokeDataState> {
  final List<JokeModel> _favoriteJokes = [];

  void addJokeToFavorites(JokeModel joke) {
    setState(() {
      if (!_favoriteJokes.any((favJoke) => favJoke.id == joke.id)) {
        joke.isFavorite = true;
        _favoriteJokes.add(joke);
      }
    });
  }

  void removeJokeFromFavorites(JokeModel joke) {
    setState(() {
      joke.isFavorite = false;
      _favoriteJokes.removeWhere((favJoke) => favJoke.id == joke.id);
    });
  }

  @override
  Widget build(BuildContext context) {
    return JokeDataProvider(
      favoriteJokes: _favoriteJokes,
      addJoke: addJokeToFavorites,
      removeJoke: removeJokeFromFavorites,
      child: widget.child,
    );
  }
}