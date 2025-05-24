import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/album.dart';
import '../models/photo.dart';
import '../services/api_service.dart';

class AlbumRepository {
  final ApiService apiService;

  AlbumRepository(this.apiService);

  Future<List<Album>> fetchAlbums() async {
    final prefs = await SharedPreferences.getInstance();
    final cachedAlbums = prefs.getString('albums_cache');

    // Check if cached data exists
    if (cachedAlbums != null) {
      try {
        final List<dynamic> jsonList = jsonDecode(cachedAlbums);
        return jsonList.map((json) => Album.fromJson(json)).toList();
      } catch (e) {
        // If cached data is invalid, proceed to fetch from API
      }
    }

    // Fetch from API if no valid cache
    try {
      final albums = await apiService.getAlbums();
      // Cache the response
      await prefs.setString('albums_cache', jsonEncode(albums.map((a) => a.toJson()).toList()));
      return albums;
    } catch (e) {
      throw Exception('Failed to fetch albums: $e');
    }
  }

  Future<List<Photo>> fetchPhotos(int albumId) async {
    final prefs = await SharedPreferences.getInstance();
    final cacheKey = 'photos_cache_$albumId';
    final cachedPhotos = prefs.getString(cacheKey);

    // Check if cached data exists
    if (cachedPhotos != null) {
      try {
        final List<dynamic> jsonList = jsonDecode(cachedPhotos);
        return jsonList.map((json) => Photo.fromJson(json)).toList();
      } catch (e) {
        // If cached data is invalid, proceed to fetch from API
      }
    }

    // Fetch from API if no valid cache
    try {
      final photos = await apiService.getPhotos(albumId);
      // Cache the response
      await prefs.setString(cacheKey, jsonEncode(photos.map((p) => p.toJson()).toList()));
      return photos;
    } catch (e) {
      throw Exception('Failed to fetch photos: $e');
    }
  }
}