import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'data/services/api_service.dart';
import 'data/repositories/album_repository.dart';
import 'presentation/routing/app_router.dart';

void main() {
  final apiService = ApiService();
  final albumRepository = AlbumRepository(apiService);

  runApp(MainApp(albumRepository: albumRepository));
}

class MainApp extends StatelessWidget {
  final AlbumRepository albumRepository;

  const MainApp({super.key, required this.albumRepository});

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider(
      create: (context) => albumRepository,
      child: MaterialApp.router(
        title: 'Flutter Lab Assignment 3',
        theme: ThemeData(
          primarySwatch: Colors.blue,
        ),
        routerConfig: AppRouter().router,
      ),
    );
  }
}