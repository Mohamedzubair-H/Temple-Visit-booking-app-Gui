import 'package:flutter/material.dart';

import '../models/booking_model.dart';
import '../utils/constants.dart';

class BookingProvider extends ChangeNotifier {
  BookingModel _booking = BookingModel();

  BookingModel get booking => _booking;

  void updateDate(DateTime date) {
    _booking.date = date;
    notifyListeners();
  }

  void updateTimeSlot(String slot) {
    _booking.timeSlot = slot;
    notifyListeners();
  }

  void updateVisitorCount(int count) {
    _booking.visitorCount = count;
    _booking.visitors = List.generate(
      count,
      (index) => VisitorModel(mobile: index == 0 ? '' : null),
    );
    notifyListeners();
  }

  void updateVisitor(int index, VisitorModel visitor) {
    if (index < _booking.visitors.length) {
      _booking.visitors[index] = visitor;
      notifyListeners();
    }
  }

  bool get isBookingInitiated {
    return _booking.date != null &&
        _booking.timeSlot != null &&
        _booking.visitorCount > 0;
  }

  bool get areVisitorsValid {
    return _booking.visitors.isNotEmpty &&
        _booking.visitors.every((v) => v.isValid);
  }

  void confirmBooking() {
    _booking.bookingId = _booking.generateBookingId();
    notifyListeners();
  }

  void resetBooking() {
    _booking = BookingModel();
    notifyListeners();
  }

  String getTimeSlotLabel() {
    if (_booking.timeSlot == null) return 'Not selected';

    final slot = TimeSlot.slots.firstWhere(
      (s) => s.id == _booking.timeSlot,
      orElse: () => TimeSlot.slots.first,
    );

    return '${slot.label} (${slot.time})';
  }
}
