import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/appointment_provider.dart';

class AdminDashboardScreen extends ConsumerWidget {
  const AdminDashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final todayAppts = ref.watch(todayAppointmentsProvider);
    
    final waitingCount = todayAppts.where((a) => a.status == 'Scheduled').length;
    final doneCount = todayAppts.where((a) => a.status == 'Completed').length;

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildStatBox('Waiting', waitingCount),
              _buildStatBox('Completed', doneCount),
            ],
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              ref.read(appointmentProvider.notifier).moveQueueForward(DateTime.now());
            },
            child: const Text('Move Queue to Next Person'),
          ),
          const SizedBox(height: 20),
          const Text('Today\'s Appointments:', style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          Expanded(
            child: todayAppts.isEmpty 
              ? const Center(child: Text('No appointments today'))
              : ListView.builder(
              itemCount: todayAppts.length,
              itemBuilder: (context, index) {
                final appt = todayAppts[index];
                return ListTile(
                  title: Text(appt.name),
                  subtitle: Text('${appt.serviceType} | Status: ${appt.status}'),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.check, color: Colors.green),
                        onPressed: () => ref.read(appointmentProvider.notifier).updateStatus(appt.id, 'Completed'),
                      ),
                      IconButton(
                        icon: const Icon(Icons.close, color: Colors.red),
                        onPressed: () => ref.read(appointmentProvider.notifier).cancelAppointment(appt.id),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatBox(String label, int count) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black26),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          Text('$count', style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          Text(label),
        ],
      ),
    );
  }
}
