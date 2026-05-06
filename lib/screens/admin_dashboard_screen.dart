import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../utils/app_colors.dart';
import '../providers/appointment_provider.dart';

class AdminDashboardScreen extends ConsumerWidget {
  const AdminDashboardScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final todayAppts = ref.watch(todayAppointmentsProvider);
    
    final totalCount = todayAppts.length;
    final waitingCount = todayAppts.where((a) => a.status == 'Scheduled').length;
    final doneCount = todayAppts.where((a) => a.status == 'Completed').length;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Admin Dashboard', style: TextStyle(color: AppColors.textPrimary, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(child: _buildStatCard('Total\nAppts', '$totalCount', Icons.list)),
                const SizedBox(width: 16),
                Expanded(child: _buildStatCard('Waiting', '$waitingCount', Icons.hourglass_empty, color: AppColors.accent)),
                const SizedBox(width: 16),
                Expanded(child: _buildStatCard('Done', '$doneCount', Icons.check_circle, color: AppColors.secondary)),
              ],
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Queue Management', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                ElevatedButton.icon(
                  onPressed: () {
                    ref.read(appointmentProvider.notifier).moveQueueForward(DateTime.now());
                  },
                  icon: const Icon(Icons.arrow_forward),
                  label: const Text('Move Queue'),
                  style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary, foregroundColor: Colors.white),
                )
              ],
            ),
            const SizedBox(height: 16),
            Expanded(
              child: todayAppts.isEmpty 
                ? const Center(child: Text('No appointments today'))
                : ListView.builder(
                itemCount: todayAppts.length,
                itemBuilder: (context, index) {
                  final appt = todayAppts[index];
                  return Card(
                    margin: const EdgeInsets.only(bottom: 12),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: appt.status == 'In Progress' ? AppColors.secondary : Colors.grey.shade300,
                        child: Text('${appt.queuePosition}'),
                      ),
                      title: Text(appt.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                      subtitle: Text('${appt.serviceType} - ${appt.status}'),
                      trailing: PopupMenuButton<String>(
                        onSelected: (value) {
                          if (value == 'cancel') {
                            ref.read(appointmentProvider.notifier).cancelAppointment(appt.id);
                          } else {
                            ref.read(appointmentProvider.notifier).updateStatus(appt.id, value);
                          }
                        },
                        itemBuilder: (context) => [
                          const PopupMenuItem(value: 'In Progress', child: Text('Mark In Progress')),
                          const PopupMenuItem(value: 'Completed', child: Text('Mark Completed')),
                          const PopupMenuItem(value: 'cancel', child: Text('Cancel Appointment')),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(String title, String count, IconData icon, {Color color = AppColors.primary}) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 32),
          const SizedBox(height: 8),
          Text(count, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          Text(title, textAlign: TextAlign.center, style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
        ],
      ),
    );
  }
}
