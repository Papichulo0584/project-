// Data Models
import 'package:flutter/material.dart';

// class Injury {
//   final String id;
//   final String name;
//   final String description;
//   final List<String> symptoms;
//   final List<String> firstAidSteps;
//   final String? warnings;
//   final IconData icon;
//   final String? url;

//   Injury({
//     required this.id,
//     required this.name,
//     required this.description,
//     required this.symptoms,
//     required this.firstAidSteps,
//     this.warnings,
//     required this.icon,
//     this.url,
//   });
// }

class Injury {
  final String id;
  final String name;
  final String description;
  final List<String> symptoms;
  final List<String> firstAidSteps;
  final String warnings;
  final IconData icon;
  final String? image; // Optional image field

  Injury({
    required this.id,
    required this.name,
    required this.description,
    required this.symptoms,
    required this.firstAidSteps,
    required this.warnings,
    required this.icon,
    this.image,
  });
}

final asthmaInjury = Injury(
  id: 'asthma_attack',
  name: 'Asthma First Aid',
  description: 'A sudden worsening of asthma symptoms causing difficulty breathing.',
  symptoms: [
    'Wheezing or whistling sound when breathing',
    'Shortness of breath',
    'Chest tightness',
    'Coughing, especially at night or early morning',
    'Difficulty speaking due to breathlessness',
  ],
  firstAidSteps: [
    'Help the person sit upright and remain calm',
    'Shake and use a reliever inhaler (blue/grey puffer): give 4 puffs',
    'Wait 4 minutes; if no improvement, give another 4 puffs',
    'If still no relief, call emergency services (e.g., 000/911) and continue giving 4 puffs every 4 minutes until help arrives',
    'Monitor the person, reassure them, and watch for signs of worsening condition',
  ],
  warnings: 'Do not leave the person alone. Call emergency services immediately if symptoms do not improve after inhaler use.',
  icon: Icons.air,
  image: null, // Optional image, set to null as no image is provided
);

class InjuryMain {
  final String id;
  final String step;
  final String action;
  final String reason;
  final String? image; // Optional image field

  InjuryMain({
    required this.id,
    required this.step,
    required this.action,
    required this.reason,
    this.image,
  });
}

class FirstAidCategory {
  final String id;
  final String title;
  final List<InjuryMain> data;

  FirstAidCategory({
    required this.id,
    required this.title,
    required this.data,
  });
}

