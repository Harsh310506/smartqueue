import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/appointment_provider.dart';
import 'search_filter_screen.dart';

class AppointmentListScreen extends ConsumerWidget {
  const AppointmentListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appointments = ref.watch(appointmentProvider);

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TextButton.icon(
                icon: const Icon(Icons.search),
                label: const Text('Search'),
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (_) => const SearchFilterScreen()));
                },
              ),
            ],
          ),
        ),
        Expanded(
          child: appointments.isEmpty
              ? const Center(child: Text('No history found.'))
              : ListView.separated(
                  itemCount: appointments.length,
                  separatorBuilder: (context, index) => const Divider(),
                  itemBuilder: (context, index) {
                    final appt = appointments[index];
                    return ListTile(
                      leading: const Icon(Icons.history),
                      title: Text('${appt.date.toLocal().toString().split(' ')[0]} - ${appt.serviceType}'),
                      subtitle: Text(appt.name),
                      trailing: Text(
                        appt.status,
                        style: TextStyle(
                          color: appt.status == 'Completed' ? Colors.green : Colors.black87,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }
}
