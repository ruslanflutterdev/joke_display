import 'package:flutter/material.dart';
import 'package:joke_display/core/app_routes.dart';
import 'package:joke_display/provider/joke_data_state.dart';
import 'package:joke_display/screens/favorite_jokes_screen.dart';
import 'screens/joke_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return JokeDataState(
      child: MaterialApp(
        title: 'Приложение для отображения шуток',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        ),
        initialRoute: AppRoutes.home,
        routes: {
          AppRoutes.home: (context) => JokeScreen(),
          AppRoutes.favoriteJokes: (context) => FavoriteJokesScreen(),
        },
      ),
    );
  }
}
