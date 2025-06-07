import 'package:flutter/material.dart';
import '../models/joke_model.dart';
import '../provider/joke_data_provider.dart';

class FavoriteJokesScreen extends StatelessWidget {
  const FavoriteJokesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final jokeDataProvider = JokeDataProvider.of(context);
    final List<JokeModel> favoriteJokes = jokeDataProvider.favoriteJokes;

    return Scaffold(
      appBar: AppBar(title: Text('Избранные шутки')),
      body: favoriteJokes.isEmpty
          ? Center(
              child: Text(
                'Список избранного пуст.',
                style: TextStyle(fontSize: 18),
              ),
            )
          : ListView.builder(
              itemCount: favoriteJokes.length,
              itemBuilder: (context, index) {
                final joke = favoriteJokes[index];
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
                            jokeDataProvider.removeJoke(joke);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('Шутка удалена из избранного!'),
                              ),
                            );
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
