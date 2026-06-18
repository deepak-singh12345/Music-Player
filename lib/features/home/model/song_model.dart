import 'dart:convert';

class SongModel {
  final int id;
  final String name;
  final String artist;
  final String genre;
  final String releaseDate;
  final String thumbnailUrl;
  final String audioUrl;
  final int uploadedBy;
  SongModel({
    required this.id,
    required this.name,
    required this.artist,
    required this.genre,
    required this.releaseDate,
    required this.thumbnailUrl,
    required this.audioUrl,
    required this.uploadedBy,
  });

  SongModel copyWith({
    int? id,
    String? name,
    String? artist,
    String? genre,
    String? releaseDate,
    String? thumbnailUrl,
    String? audioUrl,
    int? uploadedBy,
  }) {
    return SongModel(
      id: id ?? this.id,
      name: name ?? this.name,
      artist: artist ?? this.artist,
      genre: genre ?? this.genre,
      releaseDate: releaseDate ?? this.releaseDate,
      thumbnailUrl: thumbnailUrl ?? this.thumbnailUrl,
      audioUrl: audioUrl ?? this.audioUrl,
      uploadedBy: uploadedBy ?? this.uploadedBy,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'artist': artist,
      'genre': genre,
      'releaseDate': releaseDate,
      'thumbnailUrl': thumbnailUrl,
      'audioUrl': audioUrl,
      'uploadedBy': uploadedBy,
    };
  }

  factory SongModel.fromMap(Map<String, dynamic> map) {
    return SongModel(
      id: map['id']?.toInt() ?? 0,
      name: map['name'] ?? '',
      artist: map['artist'] ?? '',
      genre: map['genre'] ?? '',
      releaseDate: map['releaseDate'] ?? '',
      thumbnailUrl: map['thumbnail_url'] ?? '',
      audioUrl: map['audio_url'] ?? '',
      uploadedBy: map['uploadedBy']?.toInt() ?? 0,
    );
  }

  String toJson() => json.encode(toMap());

  factory SongModel.fromJson(String source) =>
      SongModel.fromMap(json.decode(source));

  @override
  String toString() {
    return 'SongModel(id: $id, name: $name, artist: $artist, genre: $genre, releaseDate: $releaseDate, thumbnailUrl: $thumbnailUrl, audioUrl: $audioUrl, uploadedBy: $uploadedBy)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is SongModel &&
        other.id == id &&
        other.name == name &&
        other.artist == artist &&
        other.genre == genre &&
        other.releaseDate == releaseDate &&
        other.thumbnailUrl == thumbnailUrl &&
        other.audioUrl == audioUrl &&
        other.uploadedBy == uploadedBy;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        name.hashCode ^
        artist.hashCode ^
        genre.hashCode ^
        releaseDate.hashCode ^
        thumbnailUrl.hashCode ^
        audioUrl.hashCode ^
        uploadedBy.hashCode;
  }
}
