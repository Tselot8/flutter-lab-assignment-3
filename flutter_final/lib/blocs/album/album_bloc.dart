import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/repositories/album_repository.dart';
import '../../../data/models/album.dart';
import '../../../data/models/photo.dart';
import 'album_event.dart';
import 'album_state.dart';

class AlbumBloc extends Bloc<AlbumEvent, AlbumState> {
  final AlbumRepository albumRepository;

  AlbumBloc(this.albumRepository) : super(AlbumInitial()) {
    on<FetchAlbums>(_onFetchAlbums);
    on<FetchAlbumDetails>(_onFetchAlbumDetails);
  }

  Future<void> _onFetchAlbums(FetchAlbums event, Emitter<AlbumState> emit) async {
    emit(AlbumLoading());
    try {
      final List<Album> albums = await albumRepository.fetchAlbums();
      // Fetch photos for each album
      final albumsWithPhotos = <Album>[];
      for (var album in albums) {
        final photos = await albumRepository.fetchPhotos(album.id);
        albumsWithPhotos.add(Album(
          id: album.id,
          title: album.title,
          userId: album.userId,
          photos: photos,
        ));
      }
      emit(AlbumLoaded(albumsWithPhotos));
    } catch (e) {
      emit(AlbumError('Failed to fetch albums: $e'));
    }
  }

  Future<void> _onFetchAlbumDetails(FetchAlbumDetails event, Emitter<AlbumState> emit) async {
    emit(AlbumLoading());
    try {
      final List<Photo> photos = await albumRepository.fetchPhotos(event.albumId);
      final List<Album> albums = await albumRepository.fetchAlbums();
      final Album album = albums.firstWhere((a) => a.id == event.albumId);
      emit(AlbumDetailsLoaded(album, photos));
    } catch (e) {
      emit(AlbumError('Failed to fetch photos: $e'));
    }
  }
}