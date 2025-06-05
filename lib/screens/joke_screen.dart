import 'package:flutter/material.dart';
import 'package:joke_display/models/joke_model.dart';
import 'package:joke_display/repository/joke_repository.dart';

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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Шутки здесь')),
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
                  onPressed: () {},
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
