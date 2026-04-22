import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:trade_app/core/theme/app_theme.dart';
import 'package:trade_app/presentation/bloc/watchlist_bloc.dart';
import 'package:trade_app/presentation/bloc/watchlist_event.dart';
import 'package:trade_app/presentation/screens/watchlist_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
       theme: AppTheme.lightTheme,
      home: BlocProvider(
        create: (_) => WatchlistBloc()..add(LoadWatchlist()),
        child: const WatchlistScreen(),
      ),
    );
  }
}


