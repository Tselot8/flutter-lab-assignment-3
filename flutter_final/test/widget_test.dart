import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_final/main.dart';
import 'package:flutter_final/data/services/api_service.dart';
import 'package:flutter_final/data/repositories/album_repository.dart';

void main() {
  testWidgets('App renders initial route', (WidgetTester tester) async {
    // Create instances for ApiService and AlbumRepository
    final apiService = ApiService();
    final albumRepository = AlbumRepository(apiService);

    // Build our app and trigger a frame.
    await tester.pumpWidget(MainApp(albumRepository: albumRepository));

    // Wait for go_router to settle the initial route.
    await tester.pumpAndSettle();

    // Verify that the initial route displays the expected content.
    expect(find.text('Albums'), findsOneWidget);
  });
}