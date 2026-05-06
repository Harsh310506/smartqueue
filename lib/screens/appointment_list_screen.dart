import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
import '../models/appointment.dart';

class AppointmentListScreen extends StatelessWidget {
  const AppointmentListScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Placeholder data
    final appointments = [
      Appointment(id: '1', name: 'John Doe', serviceType: 'Dental', date: DateTime.now(), timeSlot: '10:00 AM', status: 'Scheduled'),
      Appointment(id: '2', name: 'Jane Smith', serviceType: 'Eye Exam', date: DateTime.now(), timeSlot: '11:00 AM', status: 'Completed'),
    ];

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('My Appointments', style: TextStyle(color: AppColors.textPrimary, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: AppColors.primary),
            onPressed: () {
              // Navigate to search screen
            },
          )
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: appointments.length,
        itemBuilder: (context, index) {
          final appt = appointments[index];
          final isCompleted = appt.status == 'Completed';
          return Card(
            margin: const EdgeInsets.only(bottom: 16),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: ListTile(
              contentPadding: const EdgeInsets.all(16),
              title: Text('${appt.serviceType} - ${appt.timeSlot}', style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text(appt.date.toLocal().toString().split(' ')[0]),
              trailing: Chip(
                label: Text(appt.status, style: TextStyle(color: isCompleted ? Colors.white : AppColors.primary)),
                backgroundColor: isCompleted ? AppColors.secondary : AppColors.primary.withOpacity(0.1),
              ),
            ),
          );
        },
      ),
    );
  }
}
