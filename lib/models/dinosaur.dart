import 'package:flutter/material.dart';

enum DinoDiet { herbivore, carnivore, omnivore }

enum DinoSpecies {
  tRex,
  triceratops,
  stegosaurus,
  velociraptor,
  brachiosaurus,
  pteranodon,
}

enum DigTool {
  pickaxe,
  hammer,
  brush,
}

extension DigToolInfo on DigTool {
  String get label {
    switch (this) {
      case DigTool.pickaxe:
        return 'Pickaxe';
      case DigTool.hammer:
        return 'Hammer';
      case DigTool.brush:
        return 'Brush';
    }
  }

  String get hint {
    switch (this) {
      case DigTool.pickaxe:
        return 'Breaks Rock';
      case DigTool.hammer:
        return 'Cracks Dirt';
      case DigTool.brush:
        return 'Sweeps Sand';
    }
  }

  IconData get icon {
    switch (this) {
      case DigTool.pickaxe:
        return Icons.hardware_rounded;
      case DigTool.hammer:
        return Icons.gavel_rounded;
      case DigTool.brush:
        return Icons.brush_rounded;
    }
  }

  Color get color {
    switch (this) {
      case DigTool.pickaxe:
        return const Color(0xFF6E7681);
      case DigTool.hammer:
        return const Color(0xFFA06A3E);
      case DigTool.brush:
        return const Color(0xFFF5A623);
    }
  }
}

class Dinosaur {
  final String id;
  final String name;
  final String pronunciation;
  final String meaning;
  final String era;
  final String location;
  final String length;
  final String height;
  final String weight;
  final DinoDiet diet;
  final DinoSpecies species;
  final Color accentColor;
  final List<String> funFacts;
  final String digSiteName;
  final String digDifficulty;

  const Dinosaur({
    required this.id,
    required this.name,
    required this.pronunciation,
    required this.meaning,
    required this.era,
    required this.location,
    required this.length,
    required this.height,
    required this.weight,
    required this.diet,
    required this.species,
    required this.accentColor,
    required this.funFacts,
    required this.digSiteName,
    required this.digDifficulty,
  });

  String get dietLabel {
    switch (diet) {
      case DinoDiet.herbivore:
        return 'Plant Eater';
      case DinoDiet.carnivore:
        return 'Meat Eater';
      case DinoDiet.omnivore:
        return 'Eats Both';
    }
  }
}

class QuizQuestion {
  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;
  final String dinoId;

  const QuizQuestion({
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
    required this.dinoId,
  });
}

class ExplorerBadge {
  final String id;
  final String title;
  final String description;
  final IconData icon;
  final Color color;
  final bool unlocked;

  const ExplorerBadge({
    required this.id,
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
    required this.unlocked,
  });
}
