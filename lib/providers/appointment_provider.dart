import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:uuid/uuid.dart';
import '../models/appointment.dart';

class AppointmentNotifier extends StateNotifier<List<Appointment>> {
  AppointmentNotifier() : super([]) {
    _loadAppointments();
  }

  void _loadAppointments() {
    final box = Hive.box<Appointment>('appointments');
    state = box.values.toList();
  }

  void _saveAppointments() {
    final box = Hive.box<Appointment>('appointments');
    box.clear();
    box.addAll(state);
  }

  String addAppointment(Appointment appointment) {
    // Conflict Detection Logic
    final hasConflict = state.any((a) =>
        a.date.year == appointment.date.year &&
        a.date.month == appointment.date.month &&
        a.date.day == appointment.date.day &&
        a.timeSlot == appointment.timeSlot &&
        a.status != 'Cancelled');

    if (hasConflict) {
      return 'Time slot already booked';
    }

    // Auto-assign queue position
    final queueCount = state.where((a) =>
        a.date.year == appointment.date.year &&
        a.date.month == appointment.date.month &&
        a.date.day == appointment.date.day).length;

    final newAppt = appointment.copyWith(
      id: const Uuid().v4(),
      queuePosition: queueCount + 1,
      status: 'Scheduled',
    );

    state = [...state, newAppt];
    _saveAppointments();
    return 'Success';
  }

  void updateStatus(String id, String newStatus) {
    state = [
      for (final appt in state)
        if (appt.id == id) appt.copyWith(status: newStatus) else appt
    ];
    _saveAppointments();
  }

  void cancelAppointment(String id) {
    updateStatus(id, 'Cancelled');
  }

  // Admin Controls
  void moveQueueForward(DateTime date) {
    final todayAppts = state.where((a) =>
        a.date.year == date.year &&
        a.date.month == date.month &&
        a.date.day == date.day &&
        (a.status == 'Scheduled' || a.status == 'In Progress')).toList()
      ..sort((a, b) => a.queuePosition.compareTo(b.queuePosition));

    if (todayAppts.isNotEmpty) {
      // Complete current
      final inProgress = todayAppts.where((a) => a.status == 'In Progress').toList();
      if (inProgress.isNotEmpty) {
        updateStatus(inProgress.first.id, 'Completed');
        // Set next to In Progress
        final scheduled = todayAppts.where((a) => a.status == 'Scheduled').toList();
        if (scheduled.isNotEmpty) {
          updateStatus(scheduled.first.id, 'In Progress');
        }
      } else {
        // Just start the first one
        updateStatus(todayAppts.first.id, 'In Progress');
      }
    }
  }
}

final appointmentProvider = StateNotifierProvider<AppointmentNotifier, List<Appointment>>((ref) {
  return AppointmentNotifier();
});

final todayAppointmentsProvider = Provider<List<Appointment>>((ref) {
  final appts = ref.watch(appointmentProvider);
  final now = DateTime.now();
  return appts.where((a) =>
      a.date.year == now.year &&
      a.date.month == now.month &&
      a.date.day == now.day).toList()
    ..sort((a, b) => a.queuePosition.compareTo(b.queuePosition));
});

final currentServingProvider = Provider<Appointment?>((ref) {
  final today = ref.watch(todayAppointmentsProvider);
  try {
    return today.firstWhere((a) => a.status == 'In Progress');
  } catch (e) {
    try {
      return today.firstWhere((a) => a.status == 'Scheduled');
    } catch (e) {
      return null;
    }
  }
});
