class VisitorModel {
  String name;
  String age;
  String gender;
  String idType;
  String idNumber;
  String? mobile;

  VisitorModel({
    this.name = '',
    this.age = '',
    this.gender = '',
    this.idType = '',
    this.idNumber = '',
    this.mobile,
  });

  bool get isValid {
    return name.isNotEmpty &&
        age.isNotEmpty &&
        gender.isNotEmpty &&
        idType.isNotEmpty &&
        idNumber.isNotEmpty &&
        (mobile == null || mobile!.isNotEmpty);
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'age': age,
      'gender': gender,
      'idType': idType,
      'idNumber': idNumber,
      'mobile': mobile,
    };
  }
}

class BookingModel {
  DateTime? date;
  String? timeSlot;
  int visitorCount;
  List<VisitorModel> visitors;
  String? bookingId;

  BookingModel({
    this.date,
    this.timeSlot,
    this.visitorCount = 1,
    List<VisitorModel>? visitors,
    this.bookingId,
  }) : visitors = visitors ?? [];

  String generateBookingId() {
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    final random = (timestamp % 10000).toString().padLeft(4, '0');
    return 'TEMP$random';
  }

  Map<String, dynamic> toJson() {
    return {
      'bookingId': bookingId,
      'date': date,
      'timeSlot': timeSlot,
      'visitorCount': visitorCount,
      'visitors': visitors.map((v) => v.toJson()).toList(),
    };
  }
}
