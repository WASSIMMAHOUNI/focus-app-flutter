enum EnvironmentType { rain, forest, fire, ocean, neutral }

class SoundModel {
  final String id;
  final String name;
  final String assetPath;
  final String imagePath;
  final String description;
  final EnvironmentType environment;

  const SoundModel({
    required this.id,
    required this.name,
    required this.assetPath,
    required this.imagePath,
    required this.description,
    required this.environment,
  });
}