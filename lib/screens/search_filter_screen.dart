import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/appointment_provider.dart';

class SearchFilterScreen extends ConsumerStatefulWidget {
  const SearchFilterScreen({super.key});

  @override
  ConsumerState<SearchFilterScreen> createState() => _SearchFilterScreenState();
}

class _SearchFilterScreenState extends ConsumerState<SearchFilterScreen> {
  String _searchQuery = '';
  String? _statusFilter;
  
  @override
  Widget build(BuildContext context) {
    final allAppts = ref.watch(appointmentProvider);
    
    final filteredAppts = allAppts.where((a) {
      final matchesSearch = a.name.toLowerCase().contains(_searchQuery.toLowerCase()) || a.id.contains(_searchQuery);
      final matchesStatus = _statusFilter == null || _statusFilter == 'All' || a.status == _statusFilter;
      return matchesSearch && matchesStatus;
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Search & Filter'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              decoration: const InputDecoration(
                hintText: 'Search by Name or ID...',
                prefixIcon: Icon(Icons.search),
              ),
              onChanged: (val) => setState(() => _searchQuery = val),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: DropdownButtonFormField<String>(
              decoration: const InputDecoration(
                labelText: 'Filter by Status'
              ),
              value: _statusFilter ?? 'All',
              items: ['All', 'Scheduled', 'In Progress', 'Completed', 'Cancelled']
                  .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                  .toList(),
              onChanged: (val) => setState(() => _statusFilter = val),
            ),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: filteredAppts.length,
              itemBuilder: (context, index) {
                final appt = filteredAppts[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 8),
                  child: ListTile(
                    title: Text(appt.name),
                    subtitle: Text('${appt.serviceType} - ${appt.status}'),
                    trailing: Text(appt.date.toLocal().toString().split(' ')[0]),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
