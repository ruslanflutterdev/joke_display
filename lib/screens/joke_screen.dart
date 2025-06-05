import 'package:flutter/material.dart';
import 'package:joke_display/models/joke_model.dart';
import 'package:joke_display/repository/joke_repository.dart';
import 'package:joke_display/screens/favorite_jokes_screen.dart';

class JokeScreen extends StatefulWidget {
  const JokeScreen({super.key});

  @override
  State<JokeScreen> createState() => _JokeScreenState();
}

class _JokeScreenState extends State<JokeScreen> {
  JokeModel? _currentJoke;
  final JokeRepository _jokeRepository = JokeRepository();
  final List<JokeModel> _favoriteJokes = [];

  @override
  void initState() {
    super.initState();
    _fetchNewJoke();
  }

  Future<void> _fetchNewJoke() async {
    setState(() {
      _currentJoke = null;
    });
    try {
      final joke = await _jokeRepository.fetchRandomJoke();
      setState(() {
        _currentJoke = joke;
      });
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Ошибка загрузки шутки: $e')));
    }
  }

  void _addJokeToFavorites() {
    if (_currentJoke != null) {
      if (!_favoriteJokes.any((joke) => joke.id == _currentJoke!.id)) {
        setState(() {
          _currentJoke!.isFavorite = true;
          _favoriteJokes.add(_currentJoke!);
        });
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Шутка добавлена в избранное!')));
      } else {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Эта шутка уже в избранном!')));
      }
    }
  }

  void _removeJokeFromFavorites(JokeModel joke) {
    setState(() {
      joke.isFavorite = false;
      _favoriteJokes.removeWhere((favJoke) => favJoke.id == joke.id);
    });
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('Шутка удалена из избранного!')));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Шутки здесь'),
        actions: [
          IconButton(
            icon: Icon(Icons.favorite),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => FavoriteJokesScreen(
                    favoriteJokes: _favoriteJokes,
                    onRemove: _removeJokeFromFavorites,
                  ),
                ),
              );
            },
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _currentJoke == null
                ? CircularProgressIndicator()
                : Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.0),
                    child: Text(
                      _currentJoke!.value,
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 24),
                    ),
                  ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: _fetchNewJoke,
                  child: Text('Следующая'),
                ),
                SizedBox(width: 16),
                ElevatedButton(
                  onPressed: _currentJoke == null ? null : _addJokeToFavorites,
                  child: Text('Добавить в избранное'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
