import 'package:flutter/material.dart';
import '../models/joke_model.dart';
import '../provider/joke_data_provider.dart';

class FavoriteJokesScreen extends StatefulWidget {
  const FavoriteJokesScreen({super.key});

  @override
  State<FavoriteJokesScreen> createState() => _FavoriteJokesScreenState();
}

class _FavoriteJokesScreenState extends State<FavoriteJokesScreen> {
  late List<JokeModel> _favoriteJokes;
  late int _favoriteCount;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _updateJokesFromProvider();
  }

  void _updateJokesFromProvider() {
    final jokeDataProvider = JokeDataProvider.of(context);
    setState(() {
      _favoriteJokes = jokeDataProvider.favoriteJokes;
      _favoriteCount = _favoriteJokes.length;
    });
  }

  void _removeJoke(JokeModel joke) {
    final jokeDataProvider = JokeDataProvider.of(context);
    jokeDataProvider.removeJoke(joke);
    _updateJokesFromProvider();

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('Шутка удалена из избранного!')));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Избранные шутки ($_favoriteCount)')),
      body: _favoriteJokes.isEmpty
          ? Center(
              child: Text(
                'Список избранного пуст.',
                style: TextStyle(fontSize: 18),
              ),
            )
          : ListView.builder(
              itemCount: _favoriteJokes.length,
              itemBuilder: (context, index) {
                final joke = _favoriteJokes[index];
                return Card(
                  margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: Padding(
                    padding: EdgeInsets.all(16.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            joke.value,
                            style: TextStyle(fontSize: 16),
                          ),
                        ),
                        IconButton(
                          icon: Icon(Icons.delete, color: Colors.red),
                          onPressed: () {
                            _removeJoke(joke);
                          },
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
