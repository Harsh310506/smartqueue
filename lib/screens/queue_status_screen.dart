import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/appointment_provider.dart';

class QueueStatusScreen extends ConsumerWidget {
  const QueueStatusScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentlyServing = ref.watch(currentServingProvider);
    final allToday = ref.watch(todayAppointmentsProvider);

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade400),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('NOW SERVING:', style: TextStyle(fontWeight: FontWeight.bold)),
                Text(
                  currentlyServing != null ? 'Token ${currentlyServing.queuePosition}' : 'None',
                  style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.deepPurple),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const Text('Waiting List', style: TextStyle(fontWeight: FontWeight.bold, decoration: TextDecoration.underline)),
          const SizedBox(height: 10),
          Expanded(
            child: SingleChildScrollView(
              child: DataTable(
                columns: const [
                  DataColumn(label: Text('Token')),
                  DataColumn(label: Text('Name')),
                  DataColumn(label: Text('Status')),
                ],
                rows: allToday
                    .where((a) => a.status != 'Completed' && a.status != 'Cancelled')
                    .map(
                      (appt) => DataRow(
                        cells: [
                          DataCell(Text('${appt.queuePosition}')),
                          DataCell(Text(appt.name)),
                          DataCell(Text(appt.status)),
                        ],
                      ),
                    )
                    .toList(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
