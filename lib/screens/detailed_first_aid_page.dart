import 'package:first_aid_app/controllers/first_aid_controller.dart';
import 'package:first_aid_app/data/minor.dart';
import 'package:first_aid_app/models/injury.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DetailedFirstAidPage extends StatelessWidget {
  final FirstAidController controller = Get.find();

  DetailedFirstAidPage({super.key});

  @override
  Widget build(BuildContext context) {
    final injury = controller.selectedInjury;

    if (injury == null) {
      return Scaffold(
        appBar: AppBar(title: Text('Error')),
        body: Center(child: Text('No injury selected')),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(injury.title),
        backgroundColor: Color(0xFF4FC3F7),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: SizedBox(height: 700, child: AsthmaAttackList(data: injury)),

        // child: Column(
        //   crossAxisAlignment: CrossAxisAlignment.start,
        //   children: [
        //     // SizedBox(height: 200, child: AsthmaAttackList()),

        //     // // Header Card
        //     // Card(
        //     //   elevation: 4,
        //     //   shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        //     //   child: Padding(
        //     //     padding: EdgeInsets.all(20),
        //     //     child: Row(
        //     //       children: [
        //     //         Container(
        //     //           padding: EdgeInsets.all(16),
        //     //           decoration: BoxDecoration(
        //     //             color: Color(0xFF4FC3F7).withOpacity(0.1),
        //     //             borderRadius: BorderRadius.circular(12),
        //     //           ),
        //     //           child: Icon(
        //     //             injury.icon,
        //     //             size: 32,
        //     //             color: Color(0xFF4FC3F7),
        //     //           ),
        //     //         ),
        //     //         SizedBox(width: 16),
        //     //         Expanded(
        //     //           child: Column(
        //     //             crossAxisAlignment: CrossAxisAlignment.start,
        //     //             children: [
        //     //               Text(
        //     //                 injury.name,
        //     //                 style: TextStyle(
        //     //                   fontSize: 24,
        //     //                   fontWeight: FontWeight.bold,
        //     //                   color: Colors.grey[800],
        //     //                 ),
        //     //               ),
        //     //               SizedBox(height: 8),
        //     //               Text(
        //     //                 injury.description,
        //     //                 style: TextStyle(
        //     //                   fontSize: 16,
        //     //                   color: Colors.grey[600],
        //     //                 ),
        //     //               ),
        //     //             ],
        //     //           ),
        //     //         ),
        //     //       ],
        //     //     ),
        //     //   ),
        //     // ),

        //     // SizedBox(height: 20),

        //     // // Symptoms Section
        //     // _SectionCard(
        //     //   title: 'Symptoms',
        //     //   icon: Icons.info_outline,
        //     //   color: Color(0xFF4FC3F7),
        //     //   children: injury.symptoms.map<Widget>((symptom) =>
        //     //     _BulletPoint(text: symptom)
        //     //   ).toList(),
        //     // ),

        //     // SizedBox(height: 16),

        //     // // First Aid Steps Section
        //     // _SectionCard(
        //     //   title: 'First Aid Steps',
        //     //   icon: Icons.medical_services,
        //     //   color: Color(0xFF26A69A),
        //     //   children: injury.firstAidSteps.asMap().entries.map<Widget>((entry) =>
        //     //     _NumberedStep(
        //     //       number: entry.key + 1,
        //     //       text: entry.value,
        //     //     )
        //     //   ).toList(),
        //     // ),

        //     // // Warnings Section
        //     // if (injury.warnings != null && injury.warnings!.isNotEmpty) ...[
        //     //   SizedBox(height: 16),
        //     //   Card(
        //     //     elevation: 4,
        //     //     shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        //     //     child: Container(
        //     //       padding: EdgeInsets.all(16),
        //     //       decoration: BoxDecoration(
        //     //         color: Color(0xFFD32F2F).withOpacity(0.1),
        //     //         borderRadius: BorderRadius.circular(12),
        //     //       ),
        //     //       child: Row(
        //     //         crossAxisAlignment: CrossAxisAlignment.start,
        //     //         children: [
        //     //           Icon(
        //     //             Icons.warning,
        //     //             color: Color(0xFFD32F2F),
        //     //             size: 24,
        //     //           ),
        //     //           SizedBox(width: 12),
        //     //           Expanded(
        //     //             child: Column(
        //     //               crossAxisAlignment: CrossAxisAlignment.start,
        //     //               children: [
        //     //                 Text(
        //     //                   'Important Warning',
        //     //                   style: TextStyle(
        //     //                     fontSize: 16,
        //     //                     fontWeight: FontWeight.bold,
        //     //                     color: Color(0xFFD32F2F),
        //     //                   ),
        //     //                 ),
        //     //                 SizedBox(height: 8),
        //     //                 Text(
        //     //                   injury.warnings!,
        //     //                   style: TextStyle(
        //     //                     fontSize: 14,
        //     //                     color: Colors.grey[800],
        //     //                   ),
        //     //                 ),
        //     //               ],
        //     //             ),
        //     //           ),
        //     //         ],
        //     //       ),
        //     //     ),
        //     //   ),
        //     // ],
        //     SizedBox(height: 100), // Space for FAB
        //   ],
        // ),
      ),
      floatingActionButton: EmergencyButton(),
    );
  }
}

// Bullet Point Widget
class _BulletPoint extends StatelessWidget {
  final String text;

  const _BulletPoint({required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: EdgeInsets.only(top: 8, right: 12),
            width: 6,
            height: 6,
            decoration: BoxDecoration(
              color: Color(0xFF4FC3F7),
              shape: BoxShape.circle,
            ),
          ),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey[700],
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// Numbered Step Widget
class _NumberedStep extends StatelessWidget {
  final int number;
  final String text;

  const _NumberedStep({required this.number, required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 28,
            height: 28,
            margin: EdgeInsets.only(right: 12),
            decoration: BoxDecoration(
              color: Color(0xFF26A69A),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                number.toString(),
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
            ),
          ),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey[700],
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// Section Card Widget
class _SectionCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color color;
  final List<Widget> children;

  const _SectionCard({
    required this.title,
    required this.icon,
    required this.color,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: color, size: 24),
                SizedBox(width: 8),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey[800],
                  ),
                ),
              ],
            ),
            SizedBox(height: 16),
            ...children,
          ],
        ),
      ),
    );
  }
}

// Dummy EmergencyButton widget for completeness
class EmergencyButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      backgroundColor: Color(0xFFD32F2F),
      child: Icon(Icons.call, color: Colors.white),
      onPressed: () {
        // Implement emergency call logic here
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Emergency call initiated!')));
      },
    );
  }
}

class AsthmaAttackList extends StatelessWidget {
  final FirstAidCategory data;
  const AsthmaAttackList({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: data.data.length,
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
          child: InjuryCard(injury: data.data[index]),
        );
      },
    );
  }
}

class InjuryCard extends StatelessWidget {
  final InjuryMain injury;

  const InjuryCard({super.key, required this.injury});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  injury.step,
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  injury.action,
                  style: TextStyle(fontSize: 16, color: Colors.black),
                ),
                SizedBox(height: 8),
                Text(
                  'Reason: ${injury.reason}',
                  style: TextStyle(
                    fontSize: 15,
                    color: Colors.black,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ],
            ),
            SizedBox(height: 6),
            Container(
              // padding: EdgeInsets.all(16),
              // decoration: BoxDecoration(
              //   color: Color(0xFF4FC3F7).withOpacity(0.1),
              //   borderRadius: BorderRadius.circular(12),
              // ),
              child: injury.image != null
                  ? ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.asset(
                        injury.image!,
                        width: double.infinity,
                        height: 400,
                        errorBuilder: (context, error, stackTrace) => Icon(
                          Icons.image_not_supported,
                          size: 32,
                          color: Color(0xFF4FC3F7),
                        ),
                      ),
                    )
                  : Icon(
                      Icons.image_not_supported,
                      size: 32,
                      color: Color(0xFF4FC3F7),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
