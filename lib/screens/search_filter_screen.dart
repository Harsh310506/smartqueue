import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../utils/app_colors.dart';
import '../providers/appointment_provider.dart';
import '../models/appointment.dart';

class SearchFilterScreen extends ConsumerStatefulWidget {
  const SearchFilterScreen({Key? key}) : super(key: key);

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
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Search & Filter', style: TextStyle(color: AppColors.textPrimary)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: AppColors.textPrimary),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search by Name or ID...',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: AppColors.surface,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
              ),
              onChanged: (val) => setState(() => _searchQuery = val),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: DropdownButtonFormField<String>(
              decoration: InputDecoration(
                filled: true,
                fillColor: AppColors.surface,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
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
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    title: Text(appt.name, style: const TextStyle(fontWeight: FontWeight.bold)),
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
