import 'package:first_aid_app/controllers/first_aid_controller.dart';
import 'package:flutter/material.dart';

class FirstAidPrinciplesList extends StatelessWidget {
  final List<FirstAidPrinciple> principles;
  const FirstAidPrinciplesList({super.key, required this.principles});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('First Aid Principle'),
        backgroundColor: Color(0xFFD32F2F),
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        itemCount: principles.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.symmetric(
              vertical: 8.0,
              horizontal: 16.0,
            ),
            child: PrincipleCard(principle: principles[index]),
          );
        },
      ),
    );
  }
}

class PrincipleCard extends StatelessWidget {
  final FirstAidPrinciple principle;

  const PrincipleCard({super.key, required this.principle});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              principle.title,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              principle.description,
              style: TextStyle(fontSize: 16, color: Colors.black),
            ),
            const SizedBox(height: 8),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: principle.actions
                  .map(
                    (action) => Padding(
                      padding: const EdgeInsets.only(bottom: 4.0),
                      child: Text(
                        '• $action',
                        style: TextStyle(
                          fontSize: 15,
                          color: Colors.black,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }
}
