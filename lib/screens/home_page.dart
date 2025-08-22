import 'dart:io';

import 'package:first_aid_app/controllers/first_aid_controller.dart';
import 'package:first_aid_app/screens/first_aid_principle.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final FirstAidController controller = Get.put(FirstAidController());
    final principles = controller.firstAidPrinciples;
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF4FC3F7), Colors.white],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.medical_services, size: 100, color: Colors.white),
                SizedBox(height: 30),
                Text(
                  'First Aid App',
                  style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 15),
                Text(
                  'Quick first aid guidance for emergencies',
                  style: TextStyle(fontSize: 16, color: Colors.white70),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 60),
                ElevatedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => FirstAidPrinciplesList(
                          principles: firstAidPrinciples,
                        ),
                      ),
                    );
                  },
                  icon: Icon(Icons.healing, size: 28),
                  label: Text('General First Aid Principles'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFF26A69A),
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.symmetric(vertical: 16, horizontal: 24),
                    minimumSize: Size(double.infinity, 60),
                  ),
                ),
                SizedBox(height: 20),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _CategoryCard(
                      title: 'Major Injuries',
                      description:
                          'Severe conditions requiring immediate attention',
                      icon: Icons.warning,
                      color: Color(0xFFD32F2F),
                      onTap: () => Get.toNamed('/major'),
                    ),
                    SizedBox(height: 20),
                    _CategoryCard(
                      title: 'Minor Injuries',
                      description: 'Less severe conditions and basic first aid',
                      icon: Icons.healing,
                      color: Color(0xFF26A69A),
                      onTap: () => Get.toNamed('/minor'),
                    ),
                    SizedBox(height: 40),
                    OutlinedButton.icon(
                      onPressed: () => _showExitDialog(context),
                      icon: Icon(Icons.exit_to_app),
                      label: Text('Exit App'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.grey[700],
                        side: BorderSide(color: Colors.grey[400]!),
                        minimumSize: Size(200, 50),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showExitDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Exit App'),
          content: Text('Are you sure you want to exit?'),
          actions: [
            TextButton(
              child: Text('Cancel'),
              onPressed: () => Navigator.of(context).pop(),
            ),
            TextButton(
              child: Text('Exit'),
              onPressed: () {
                Navigator.of(context).pop();
                _exitApp();
              },
            ),
          ],
        );
      },
    );
  }

  void _exitApp() {
    if (Platform.isAndroid) {
      // For Android - this is the recommended way
      SystemNavigator.pop();
    } else if (Platform.isIOS) {
      // For iOS - Apple doesn't recommend programmatic app termination
      // Users should use the home button/gesture instead
      // But if you really need it:
      exit(0);
    } else {
      // For other platforms
      exit(0);
    }
  }
}

// Category Card Widget
class _CategoryCard extends StatelessWidget {
  final String title;
  final String description;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _CategoryCard({
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 8,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: EdgeInsets.all(24),
          child: Row(
            children: [
              Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, size: 32, color: color),
              ),
              SizedBox(width: 20),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.grey[800],
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      description,
                      style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                    ),
                  ],
                ),
              ),
              // Icon(Icons.arrow_forward_ios, color: Colors.grey[400]),
            ],
          ),
        ),
      ),
    );
  }
}
