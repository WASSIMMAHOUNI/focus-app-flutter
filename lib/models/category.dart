import 'package:focusapp/models/sound.dart';

class CategoryModel {
  final String id;
  final String name;
  final String imagePath;
  final List<SoundModel> sounds;
  final bool comingSoon;

  const CategoryModel({
    required this.id,
    required this.name,
    required this.imagePath,
    required this.sounds,
    this.comingSoon = false,
  });
}