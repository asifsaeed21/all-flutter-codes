import 'package:flutter/cupertino.dart';

class SongModel {
  final String title;
  final String artist;
  final String duration;
  final IconData icon;

  SongModel({
    required this.title,
    required this.artist,
    required this.duration,
    required this.icon,
  });
}