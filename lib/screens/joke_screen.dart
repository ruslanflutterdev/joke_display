import 'package:flutter/material.dart';
import 'package:joke_display/models/joke_model.dart';
import 'package:joke_display/repository/joke_repository.dart';
import '../core/app_routes.dart';
import '../provider/joke_data_provider.dart';

class JokeScreen extends StatefulWidget {
  const JokeScreen({super.key});

  @override
  State<JokeScreen> createState() => _JokeScreenState();
}

class _JokeScreenState extends State<JokeScreen> {
  JokeModel? _currentJoke;
  final JokeRepository _jokeRepository = JokeRepository();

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
      final jokeDataProvider = JokeDataProvider.of(context);
      if (!jokeDataProvider.favoriteJokes.any(
        (joke) => joke.id == _currentJoke!.id,
      )) {
        jokeDataProvider.addJoke(_currentJoke!);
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Шутки здесь'),
        actions: [
          IconButton(
            icon: Icon(Icons.favorite),
            onPressed: () {
              Navigator.pushNamed(
                context,
                AppRoutes.favoriteJokes,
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
