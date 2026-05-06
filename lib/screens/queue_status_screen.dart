import 'package:flutter/material.dart';
import '../utils/app_colors.dart';

class QueueStatusScreen extends StatelessWidget {
  const QueueStatusScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Live Queue', style: TextStyle(color: AppColors.textPrimary, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(vertical: 40),
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [AppColors.primary, Color(0xFF3730A3)]),
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(color: AppColors.primary.withOpacity(0.4), blurRadius: 20, offset: const Offset(0, 10)),
                ],
              ),
              child: const Column(
                children: [
                  Text('Now Serving', style: TextStyle(color: Colors.white70, fontSize: 18)),
                  SizedBox(height: 8),
                  Text('Token #42', style: TextStyle(color: Colors.white, fontSize: 48, fontWeight: FontWeight.bold)),
                  SizedBox(height: 8),
                  Text('Estimated Wait: 15 mins', style: TextStyle(color: Colors.white, fontSize: 16)),
                ],
              ),
            ),
            const SizedBox(height: 32),
            const Align(
              alignment: Alignment.centerLeft,
              child: Text('Your Status', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
            ),
            const SizedBox(height: 16),
            Card(
              elevation: 0,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: const ListTile(
                contentPadding: EdgeInsets.all(16),
                leading: CircleAvatar(
                  backgroundColor: AppColors.secondary,
                  radius: 24,
                  child: Icon(Icons.person, color: Colors.white),
                ),
                title: Text('Token #45', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                subtitle: Text('Queue Position: 3rd\nService: General Checkup'),
                isThreeLine: true,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
