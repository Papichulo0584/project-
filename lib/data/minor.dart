import 'package:first_aid_app/models/injury.dart';

final List<FirstAidCategory> firstAidMinorData = [
  // FirstAidCategory(
  //   id: '1',
  //   title: 'Asthma Attack',
  //   data: [
  //     InjuryMain(
  //       id: '1',
  //       step: 'Step 1: Sit the Person Upright & Stay Calm',
  //       action: 'Help them sit upright in a comfortable position—don’t lie them down.',
  //       reason: 'Keeps airways open and helps breathing.',
  //       image: 'assets/MINOR/CutWound/CutWound_step_1.jpg',
  //     ),
  //     InjuryMain(
  //       id: '2',
  //       step: 'Step 2: Shake & Use the Reliever Inhaler (Blue/Grey Puffer)',
  //       action: 'Shake inhaler and attach to spacer if available. Administer: 4 separate puffs. Guide them to inhale slowly and hold for 10 seconds each puff.',
  //       reason: 'Delivers medication to open airways.',
  //       image: 'assets/MINOR/CutWound/CutWound_step_1.jpg',
  //     ),
  //     InjuryMain(
  //       id: '3',
  //       step: 'Step 3: Wait 4 Minutes & Reassess',
  //       action: 'After 4 minutes, check if breathing has improved. If improved: continue to calm and monitor. If not improved: give another 4 puffs the same way.',
  //       reason: 'Allows time for medication to work and assesses need for further action.',
  //       image: 'assets/MINOR/CutWound/CutWound_step_1.jpg',
  //     ),
  //     InjuryMain(
  //       id: '4',
  //       step: 'Step 4: Repeat Puffs & Call Emergency If No Improvement',
  //       action: 'If still no relief after the second set of puffs, call an ambulance immediately (e.g., 000/911). Continue: giving 4 puffs every 4 minutes until help arrives.',
  //       reason: 'Ensures professional medical help is sought if symptoms persist.',
  //       image: 'assets/MINOR/CutWound/CutWound_step_1.jpg',
  //     ),
  //     InjuryMain(
  //       id: '5',
  //       step: 'Step 5: Monitor & Provide Comfort',
  //       action: 'Reassure the person, remain seated with them. Watch for danger signs: Difficulty speaking full sentences, wheezing, chest tightness, lips turning blue.',
  //       reason: 'Keeps the person calm and monitors for critical symptoms requiring immediate action.',
  //       image: 'assets/MINOR/CutWound/CutWound_step_1.jpg',
  //     ),
  //   ],
  // ),
  
  
  FirstAidCategory(
    id: '2',
    title: 'Cut/Wound',
    data: [
      InjuryMain(
        id: '1',
        step: 'Step 1: Stop the Bleeding',
        action: 'Apply gentle but firm pressure directly to the cut using a clean cloth, sterile gauze, or your hand if nothing else is available. Maintain pressure for 5-10 minutes without lifting.',
        reason: 'Stops blood loss and promotes clotting.',
        image: 'assets/MINOR/CutWound/CutWound_step_1.jpg',
      ),
      InjuryMain(
        id: '2',
        step: 'Step 2: Clean the Wound',
        action: 'Once bleeding has stopped, rinse the wound gently under clean, running water. Remove any dirt or debris using sterile tweezers (if necessary). Avoid using soap inside the wound.',
        reason: 'Reduces the risk of infection by removing contaminants.',
        image: 'assets/MINOR/CutWound/CutWound_step_2.jpg',
      ),
      InjuryMain(
        id: '3',
        step: 'Step 3: Apply Antiseptic',
        action: 'Dab an antiseptic cream or solution (if available) around the wound to reduce infection risk.',
        reason: 'Prevents bacterial growth and infection.',
        image: 'assets/MINOR/CutWound/CutWound_step_3.jpg',
      ),
      InjuryMain(
        id: '4',
        step: 'Step 4: Cover the Wound',
        action: 'Cover with a clean sterile dressing, bandage, or adhesive plaster. Change the dressing daily or if it gets wet or dirty.',
        reason: 'Protects the wound from further contamination and supports healing.',
        image: 'assets/MINOR/CutWound/CutWound_step_4.jpg',
      ),
      InjuryMain(
        id: '5',
        step: 'Step 5: Seek Medical Help If Needed',
        action: 'If the cut is deep, heavily bleeding, gaping, contains debris that cannot be removed, or was caused by a dirty or rusty object — seek medical attention. Watch for signs of infection: redness, swelling, warmth, pus, or increasing pain.',
        reason: 'Ensures professional treatment for severe cases and prevents complications.',
        image: 'assets/MINOR/CutWound/CutWound_step_5.jpg',
      ),
      InjuryMain(
        id: '6',
        step: 'What NOT To Do',
        action: 'Don’t remove embedded objects (leave it for professionals). Don’t apply cotton wool directly inside a wound. Don’t use hydrogen peroxide or iodine directly in deep wounds.',
        reason: 'Prevents worsening the injury or introducing harmful substances.',
        image: null,
      ),
    ],
  ),
  FirstAidCategory(
    id: '3',
    title: 'Blisters',
    data: [
      InjuryMain(
        id: '1',
        step: 'Step 1: Clean the Area Gently',
        action: 'Wash the blister and surrounding skin with mild soap and clean, lukewarm water. Pat dry with a clean cloth.',
        reason: 'Removes dirt and bacteria to prevent infection.',
        image: 'assets/MINOR/BLISTERS/BLISTERS_STEP_1.jpg',
      ),
      InjuryMain(
        id: '2',
        step: 'Step 2: Do Not Pop the Blister',
        action: 'Leave the blister intact. It protects the underlying skin from infection. Only drain it if it’s large, painful, or likely to burst on its own.',
        reason: 'Keeps the natural barrier to reduce infection risk.',
        image: 'assets/MINOR/BLISTERS/BLISTERS_STEP_2.jpg',
      ),
      InjuryMain(
        id: '3',
        step: 'Step 3: Apply a Clean Dressing',
        action: 'Cover the blister with a sterile, non-stick dressing or plaster to protect it from friction.',
        reason: 'Prevents further irritation and contamination.',
        image: 'assets/MINOR/BLISTERS/BLISTERS_STEP_3.jpg',
      ),
      InjuryMain(
        id: '4',
        step: 'Step 4: Cushion the Blister (If on Foot or Hand)',
        action: 'Use a padded plaster, blister plaster, or donut-shaped moleskin padding to relieve pressure.',
        reason: 'Reduces pain and prevents rupture from friction.',
        image: 'assets/MINOR/BLISTERS/BLISTERS_STEP_4.jpg',
      ),
      InjuryMain(
        id: '5',
        step: 'Step 5: If the Blister Bursts',
        action: 'Let the fluid drain naturally. Clean the area gently with antiseptic and cover with a fresh dressing.',
        reason: 'Minimizes infection risk and supports healing.',
        image: 'assets/MINOR/BLISTERS/BLISTERS_STEP_5.jpg',
      ),
      InjuryMain(
        id: '6',
        step: 'Step 6: Monitor for Infection',
        action: 'Check for signs like redness, swelling, warmth, pus, or increasing pain. If these occur, seek medical help.',
        reason: 'Ensures timely treatment for potential infections.',
        image: 'assets/MINOR/BLISTERS/BLISTERS_STEP_6.jpg',
      ),
      InjuryMain(
        id: '7',
        step: 'What NOT To Do',
        action: 'Don’t burst a blister unnecessarily. Don’t peel off the top skin of a blister. Don’t use dirty instruments.',
        reason: 'Prevents infection and further damage to the skin.',
        image: null,
      ),
    ],
  ),
  FirstAidCategory(
    id: '4',
    title: 'Fire Burn',
    data: [
      InjuryMain(
        id: '1',
        step: 'Step 1: Stop the Burn',
        action: 'Immediately remove the person from the heat source. If clothing is on fire, use stop-drop-roll technique (drop to the ground and roll to extinguish flames).',
        reason: 'Prevents further burning and injury.',
        image: 'assets/MINOR/FIRE_BURN/FIRE_BURN_STEP_1.jpg',
      ),
      InjuryMain(
        id: '2',
        step: 'Step 2: Cool the Burn',
        action: 'Run cool (not cold) tap water over the affected area for at least 10–20 minutes to reduce pain and swelling.',
        reason: 'Reduces tissue damage and alleviates pain.',
        image: 'assets/MINOR/FIRE_BURN/FIRE_BURN_STEP_2.jpg',
      ),
      InjuryMain(
        id: '3',
        step: 'Step 3: Remove Tight Items',
        action: 'After cooling starts, gently remove jewelry or tight clothing near the burn—unless stuck—in anticipation of swelling.',
        reason: 'Prevents constriction due to swelling.',
        image: 'assets/MINOR/FIRE_BURN/FIRE_BURN_STEP_3.jpg',
      ),
      InjuryMain(
        id: '4',
        step: 'Step 4: Cover the Burn',
        action: 'Cover the burn loosely with cling film, a sterile non-stick dressing, or a clean plastic bag to protect it and allow for swelling.',
        reason: 'Protects the burn from infection and further trauma.',
        image: 'assets/MINOR/FIRE_BURN/FIRE_BURN_STEP_4.jpg',
      ),
      InjuryMain(
        id: '5',
        step: 'Step 5: Monitor and Seek Help',
        action: 'Watch for shock signs (greyish skin, cold sweats, confusion). Call emergency services (999/911/000) immediately if the burn is large, severe, on face/hands/genitals, or in young children. Continue to cool and monitor while waiting.',
        reason: 'Ensures timely medical intervention for severe cases.',
        image: 'assets/MINOR/FIRE_BURN/FIRE_BURN_STEP_5.jpg',
      ),
      InjuryMain(
        id: '6',
        step: 'What Not to Do',
        action: 'Don’t apply ice, butter, toothpaste, creams, or oily substances. Don’t burst blisters or remove clothing stuck to the skin.',
        reason: 'Prevents further damage and complications.',
        image: null,
      ),
    ],
  ),
  FirstAidCategory(
    id: '5',
    title: 'Stings & Bites',
    data: [
      InjuryMain(
        id: '1',
        step: 'Step 1: Remove the Stinger (If Present)',
        action: 'If the sting is visible (like a bee sting), carefully scrape it out sideways using a clean card or fingernail. Do not pinch or squeeze it with tweezers as it may release more venom.',
        reason: 'Removes the stinger without releasing additional venom.',
        image: 'assets/MINOR/STINGS & BITES/STINGS & BITES_STEP_1.jpg',
      ),
      InjuryMain(
        id: '2',
        step: 'Step 2: Wash the Area',
        action: 'Wash the area gently with soap and clean water to reduce infection risk.',
        reason: 'Cleans the area to prevent bacterial infection.',
        image: 'assets/MINOR/STINGS & BITES/STINGS & BITES_STEP_2.jpg',
      ),
      InjuryMain(
        id: '3',
        step: 'Step 3: Apply a Cold Compress',
        action: 'Place a cold compress or ice pack (wrapped in cloth) on the area for 10–20 minutes to reduce pain and swelling.',
        reason: 'Reduces swelling and alleviates pain.',
        image: 'assets/MINOR/STINGS & BITES/STINGS & BITES_STEP_3.jpg',
      ),
      InjuryMain(
        id: '4',
        step: 'Step 4: Elevate the Affected Area (If Possible)',
        action: 'If the sting or bite is on a limb, keep it raised to minimize swelling.',
        reason: 'Helps reduce swelling by improving blood flow.',
        image: 'assets/MINOR/STINGS & BITES/STINGS & BITES_STEP_4.jpg',
      ),
      InjuryMain(
        id: '5',
        step: 'Step 5: Use Medication If Required',
        action: 'If swelling or itching is bothersome, give an antihistamine tablet (if safe and appropriate) or apply hydrocortisone cream to the area.',
        reason: 'Reduces discomfort from swelling or itching.',
        image: 'assets/MINOR/STINGS & BITES/STINGS & BITES_STEP_5.jpg',
      ),
      InjuryMain(
        id: '6',
        step: 'Step 6: Watch for Severe Allergic Reaction (Anaphylaxis)',
        action: 'Look out for signs such as difficulty breathing, swollen lips/face, dizziness, or rapid heartbeat. If these occur, call emergency services immediately (911/999) and use an epinephrine auto-injector (if available).',
        reason: 'Ensures prompt response to life-threatening reactions.',
        image: 'assets/MINOR/STINGS & BITES/STINGS & BITES_STEP_6.jpg',
      ),
      InjuryMain(
        id: '7',
        step: 'What NOT to Do',
        action: 'Don’t squeeze the sting with tweezers. Don’t scratch the bite/sting area. Don’t ignore serious allergic reactions.',
        reason: 'Prevents worsening of the condition or complications.',
        image: null,
      ),
    ],
  ),
];








