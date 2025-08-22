import 'package:first_aid_app/data/major.dart';
import 'package:first_aid_app/data/minor.dart';
import 'package:first_aid_app/models/injury.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:flutter/material.dart';

class FirstAidPrinciple {
  final String id;
  final String title;
  final String description;
  final List<String> actions;

  FirstAidPrinciple({
    required this.id,
    required this.title,
    required this.description,
    required this.actions,
  });
}

final List<FirstAidPrinciple> firstAidPrinciples = [
  FirstAidPrinciple(
    id: '1',
    title: 'Preserve Life',
    description: 'The most important goal is to keep the injured or ill person alive.',
    actions: [
      'Act promptly to protect the person from further harm.',
    ],
  ),
  FirstAidPrinciple(
    id: '2',
    title: 'Protect the Casualty from Further Harm',
    description: 'Ensure the casualty is safe from additional dangers at the scene.',
    actions: [
      'Remove danger from the scene if possible (moving sharp objects, switching off electricity, moving away from fire, etc.).',
      'If moving the casualty is unsafe, protect them where they are.',
    ],
  ),
  FirstAidPrinciple(
    id: '3',
    title: 'Prevent the Condition from Worsening',
    description: 'Take steps to stop injuries or conditions from escalating.',
    actions: [
      'Control bleeding, immobilize fractures, and manage shock to stop injuries from escalating.',
      'Keep the casualty warm, calm, and comfortable.',
    ],
  ),
  FirstAidPrinciple(
    id: '4',
    title: 'Promote Recovery',
    description: 'Support the casualty’s recovery through reassurance and monitoring.',
    actions: [
      'Provide reassurance and comfort.',
      'Encourage slow, steady breathing and talk calmly to ease panic and anxiety.',
      'Monitor the casualty’s condition until professional medical help arrives.',
    ],
  ),
  FirstAidPrinciple(
    id: '5',
    title: 'Call for Professional Medical Help',
    description: 'Recognize when advanced medical care is needed and act quickly.',
    actions: [
      'Know when to seek advanced care.',
      'In emergencies like choking, fractures, seizures, severe bleeding, unconsciousness, or heatstroke — call 911/999/112 immediately.',
    ],
  ),
  FirstAidPrinciple(
    id: '6',
    title: 'Assess the Situation Quickly and Safely',
    description: 'Evaluate the scene to ensure safety and prioritize care.',
    actions: [
      'Check for hazards to yourself, the casualty, and bystanders.',
      'Prioritize which casualties need attention first in case of multiple victims (triage).',
    ],
  ),
  FirstAidPrinciple(
    id: '7',
    title: 'Follow the DRSABC Action Plan',
    description: 'Use the standard international first aid routine for emergencies.',
    actions: [
      'D — Danger: Check for danger around you.',
      'R — Response: Check if the casualty responds to voice/touch.',
      'S — Shout for help.',
      'A — Airway: Open the casualty’s airway.',
      'B — Breathing: Check for normal breathing.',
      'C — CPR: If not breathing, begin CPR immediately.',
    ],
  ),
  FirstAidPrinciple(
    id: '8',
    title: 'Use Protective Barriers if Available',
    description: 'Minimize infection risk for both the first aider and the casualty.',
    actions: [
      'Wear gloves, use a face shield or mask when possible to reduce risk of infection.',
    ],
  ),
  FirstAidPrinciple(
    id: '9',
    title: 'Do Not Move the Casualty Unnecessarily',
    description: 'Avoid moving the casualty unless absolutely necessary to prevent further injury.',
    actions: [
      'Unless the person is in immediate danger (fire, collapsed building, or other hazards), avoid moving them to prevent worsening spinal or internal injuries.',
    ],
  ),
  FirstAidPrinciple(
    id: '10',
    title: 'Stay Calm and Reassure the Casualty',
    description: 'Maintain a calm demeanor to support the casualty emotionally.',
    actions: [
      'Maintain a steady, calm demeanor.',
      'Speak gently and let them know help is on the way.',
    ],
  ),
];

class FirstAidController extends GetxController {
  // final firstAidPrinciples = Injury(
  //   id: 'heart_attack',
  //   name: 'Full Principles of First Aid',
  //   description: 'Sudden blockage of blood flow to the heart muscle.',
  //   symptoms: [
  //     'Chest pain or discomfort',
  //     'Shortness of breath',
  //     'Nausea or vomiting',
  //     'Cold sweats',
  //     'Pain in arms, neck, jaw, or back',
  //   ],
  //   firstAidSteps: [
  //     'Call emergency services immediately (911 or local emergency number)',
  //     'Help the person sit down and rest',
  //     'If available, give aspirin (unless allergic)',
  //     'Loosen tight clothing around neck and chest',
  //     'Monitor breathing and pulse, be ready to perform CPR',
  //   ],
  //   warnings:
  //       'Do not leave the person alone. If unconscious, begin CPR immediately.',
  //   icon: Icons.favorite,
  // );
   final firstAidPrinciples = InjuryMain(
        id: '1',
        step: 'Full Principles of First Aid',
        action: 'Apply gentle but firm pressure directly to the cut using a clean cloth, sterile gauze, or your hand if nothing else is available. Maintain pressure for 5-10 minutes without lifting.',
        reason: 'Stops blood loss and promotes clotting.',
        image: 'assets/MINOR/CutWound/CutWound_step_1.jpg',
      );

  final majorInjuries = firstAidMajorData.obs;

  final minorInjuries = firstAidMinorData.obs;

  FirstAidCategory? selectedInjury;

  void selectInjury(FirstAidCategory injury) {
    selectedInjury = injury;
  }
}
