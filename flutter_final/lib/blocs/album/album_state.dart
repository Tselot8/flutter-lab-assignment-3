import 'package:equatable/equatable.dart';
import '../../../data/models/album.dart';
import '../../../data/models/photo.dart';

abstract class AlbumState extends Equatable {
  const AlbumState();

  @override
  List<Object> get props => [];
}

class AlbumInitial extends AlbumState {}

class AlbumLoading extends AlbumState {}

class AlbumLoaded extends AlbumState {
  final List<Album> albums;

  const AlbumLoaded(this.albums);

  @override
  List<Object> get props => [albums];
}

class AlbumDetailsLoaded extends AlbumState {
  final Album album; // Added to store album details
  final List<Photo> photos;

  const AlbumDetailsLoaded(this.album, this.photos);

  @override
  List<Object> get props => [album, photos];
}

class AlbumError extends AlbumState {
  final String message;

  const AlbumError(this.message);

  @override
  List<Object> get props => [message];
}