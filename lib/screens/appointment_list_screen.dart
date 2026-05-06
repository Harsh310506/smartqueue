import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../utils/app_colors.dart';
import '../providers/appointment_provider.dart';
import 'search_filter_screen.dart';

class AppointmentListScreen extends ConsumerWidget {
  const AppointmentListScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appointments = ref.watch(appointmentProvider);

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
              Navigator.push(context, MaterialPageRoute(builder: (_) => const SearchFilterScreen()));
            },
          )
        ],
      ),
      body: appointments.isEmpty
          ? const Center(child: Text('No appointments yet.'))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: appointments.length,
              itemBuilder: (context, index) {
                final appt = appointments[index];
                final isCompleted = appt.status == 'Completed';
                final isCancelled = appt.status == 'Cancelled';

                return Card(
                  margin: const EdgeInsets.only(bottom: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(16),
                    title: Text('${appt.serviceType} - ${appt.timeSlot}', style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text('${appt.date.toLocal().toString().split(' ')[0]} - ${appt.name}'),
                    trailing: Chip(
                      label: Text(appt.status, style: TextStyle(color: isCompleted || isCancelled ? Colors.white : AppColors.primary)),
                      backgroundColor: isCompleted ? AppColors.secondary : isCancelled ? AppColors.error : AppColors.primary.withOpacity(0.1),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
