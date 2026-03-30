import 'package:focusapp/models/category.dart';
import 'package:focusapp/models/sound.dart';

final List<CategoryModel> categories = [
  CategoryModel(
    id: 'nature',
    name: 'Nature',
    imagePath: 'assets/images/nature_bg.jpg',
    sounds: [
      SoundModel(
        id: 'rain',
        name: 'Rain',
        assetPath: 'assets/audio/nature/rain.wav',
        imagePath: 'assets/images/rain_bg.jpg',
        description: 'Gentle rainfall on leaves',
        environment: EnvironmentType.rain,
      ),
      SoundModel(
        id: 'forest',
        name: 'Forest',
        assetPath: 'assets/audio/nature/forest.wav',
        imagePath: 'assets/images/forest_bg.jpg',
        description: 'Birds and rustling trees',
        environment: EnvironmentType.forest,
      ),
      SoundModel(
        id: 'ocean',
        name: 'Ocean',
        assetPath: 'assets/audio/nature/ocean.wav',
        imagePath: 'assets/images/ocean_bg.jpg',
        description: 'Rolling waves on shore',
        environment: EnvironmentType.ocean,
      ),
    ],
  ),
  CategoryModel(
    id: 'whitenoise',
    name: 'White Noise',
    imagePath: 'assets/images/whitenoise_bg.jpg',
    sounds: [
      SoundModel(
        id: 'white_noise',
        name: 'White Noise',
        assetPath: 'assets/audio/white_noise/white_noise.wav',
        imagePath: 'assets/images/whitenoise_bg.jpg',
        description: 'Pure static for focus',
        environment: EnvironmentType.neutral,
      ),
      SoundModel(
        id: 'brown_noise',
        name: 'Brown Noise',
        assetPath: 'assets/audio/white_noise/brown_noise.wav',
        imagePath: 'assets/images/brownnoise_bg.jpg',
        description: 'Deep warm rumble',
        environment: EnvironmentType.neutral,
      ),
    ],
  ),
  CategoryModel(
    id: 'lofi',
    name: 'Lofi',
    imagePath: 'assets/images/lofi_bg.jpg',
    sounds: [
      SoundModel(
        id: 'lofi_beats',
        name: 'Lofi Beats',
        assetPath: 'assets/audio/lofi/lofi_beats.wav',
        imagePath: 'assets/images/lofi_bg.jpg',
        description: 'Jazzy lo-fi hip hop',
        environment: EnvironmentType.neutral,
      ),
      SoundModel(
        id: 'night_city',
        name: 'Night City',
        assetPath: 'assets/audio/lofi/night_city.wav',
        imagePath: 'assets/images/nightcity_bg.jpg',
        description: 'Urban ambience at night',
        environment: EnvironmentType.neutral,
      ),
    ],
  ),
  CategoryModel(
    id: 'medieval',
    name: 'Medieval',
    imagePath: 'assets/images/medieval_bg.jpg',
    sounds: [
      SoundModel(
        id: 'fireplace',
        name: 'Fireplace',
        assetPath: 'assets/audio/medieval/fireplace.wav',
        imagePath: 'assets/images/fireplace_bg.jpg',
        description: 'Crackling wood fire',
        environment: EnvironmentType.fire,
      ),
      SoundModel(
        id: 'medieval_tavern',
        name: 'Medieval Tavern',
        assetPath: 'assets/audio/medieval/tavern.wav',
        imagePath: 'assets/images/tavern_bg.jpg',
        description: 'Murmurs and clinking cups',
        environment: EnvironmentType.neutral,
      ),
    ],
  ),
  CategoryModel(
    id: 'quran',
    name: 'Quran',
    imagePath: 'assets/images/quran_bg.jpg',
    sounds: [],
    comingSoon: true,
  ),
];