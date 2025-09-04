class BookingModel {
  final String uuid;
  final String uUuid;
  final String uName;
  final String uPhone;
  final String department;
  final String rDate;

  final String field;
  final String gameType;
  final String purpose;
  final String bookedBy;
  final String startTimeSlot;
  final String endTimeSlot;
  final String status;

  final String aUuid;
  final String aName;
  final String aPhone;
  final String aDesignation;
  final String aDate;

  BookingModel({
    required this.uuid,
    required this.uUuid,
    required this.uName,
    required this.uPhone,
    required this.department,
    required this.rDate,
    required this.field,
    required this.gameType,
    required this.purpose,
    required this.bookedBy,
    required this.startTimeSlot,
    required this.endTimeSlot,
    required this.status,
    required this.aUuid,
    required this.aName,
    required this.aPhone,
    required this.aDesignation,
    required this.aDate,
  });

  factory BookingModel.fromJson(Map<String, dynamic> json) {
    return BookingModel(
      uuid: json['uuid'] ?? '',
      uUuid: json['u_uuid'] ?? '',
      uName: json['u_name'] ?? '',
      uPhone: json['u_phone'] ?? '',
      department: json['department'] ?? '',
      rDate: json['r_date'] ?? '',
      field: json['field'] ?? '',
      gameType: json['gameType'] ?? '',
      purpose: json['purpose'] ?? '',
      bookedBy: json['bookedBy'] ?? '',
      startTimeSlot: json['start_timeSlot'] ?? '',
      endTimeSlot: json['end_timeSlot'] ?? '',
      status: json['status'] ?? '',
      aUuid: json['a_uuid'] ?? '',
      aName: json['a_name'] ?? '',
      aPhone: json['a_phone'] ?? '',
      aDesignation: json['a_designation'] ?? '',
      aDate: json['a_date'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'uuid': uuid,
      'u_uuid': uUuid,
      'u_name': uName,
      'u_phone': uPhone,
      'department': department,
      'r_date': rDate,
      'field': field,
      'gameType': gameType,
      'purpose': purpose,
      'bookedBy': bookedBy,
      'start_timeSlot': startTimeSlot,
      'end_timeSlot': endTimeSlot,
      'status': status,
      'a_uuid': aUuid,
      'a_name': aName,
      'a_phone': aPhone,
      'a_designation': aDesignation,
      'a_date': aDate,
    };
  }
}


class UpdateBookingModel {
  final String? uuid;
  final String? uUuid;
  final String? uName;
  final String? uPhone;
  final String? department;
  final String? rDate;

  final String? field;
  final String? gameType;
  final String? purpose;
  final String? bookedBy;
  final String? startTimeSlot;
  final String? endTimeSlot;
  final String? status;

  final String? aUuid;
  final String? aName;
  final String? aPhone;
  final String? aDesignation;
  final String? aDate;

  UpdateBookingModel({
    this.uuid,
    this.uUuid,
    this.uName,
    this.uPhone,
    this.department,
    this.rDate,
    this.field,
    this.gameType,
    this.purpose,
    this.bookedBy,
    this.startTimeSlot,
    this.endTimeSlot,
    this.status,
    this.aUuid,
    this.aName,
    this.aPhone,
    this.aDesignation,
    this.aDate,
  });

  factory UpdateBookingModel.fromJson(Map<String, dynamic> json) {
    return UpdateBookingModel(
      uuid: json['uuid'] ?? '',
      uUuid: json['u_uuid'] ?? '',
      uName: json['u_name'] ?? '',
      uPhone: json['u_phone'] ?? '',
      department: json['department'] ?? '',
      rDate: json['r_date'] ?? '',
      field: json['field'] ?? '',
      gameType: json['gameType'] ?? '',
      purpose: json['purpose'] ?? '',
      bookedBy: json['bookedBy'] ?? '',
      startTimeSlot: json['start_timeSlot'] ?? '',
      endTimeSlot: json['end_timeSlot'] ?? '',
      status: json['status'] ?? '',
      aUuid: json['a_uuid'] ?? '',
      aName: json['a_name'] ?? '',
      aPhone: json['a_phone'] ?? '',
      aDesignation: json['a_designation'] ?? '',
      aDate: json['a_date'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    if (uuid != null && uuid!.isNotEmpty) data['uuid'] = uuid;
    if (uUuid != null && uUuid!.isNotEmpty) data['u_uuid'] = uUuid;
    if (uName != null && uName!.isNotEmpty) data['u_name'] = uName;
    if (uPhone != null && uPhone!.isNotEmpty) data['u_phone'] = uPhone;
    if (department != null && department!.isNotEmpty) data['department'] = department;
    if (rDate != null && rDate!.isNotEmpty) data['r_date'] = rDate;
    if (field != null && field!.isNotEmpty) data['field'] = field;
    if (gameType != null && gameType!.isNotEmpty) data['gameType'] = gameType;
    if (purpose != null && purpose!.isNotEmpty) data['purpose'] = purpose;
    if (bookedBy != null && bookedBy!.isNotEmpty) data['bookedBy'] = bookedBy;
    if (startTimeSlot != null && startTimeSlot!.isNotEmpty) data['start_timeSlot'] = startTimeSlot;
    if (endTimeSlot != null && endTimeSlot!.isNotEmpty) data['end_timeSlot'] = endTimeSlot;
    if (status != null && status!.isNotEmpty) data['status'] = status;
    if (aUuid != null && aUuid!.isNotEmpty) data['a_uuid'] = aUuid;
    if (aName != null && aName!.isNotEmpty) data['a_name'] = aName;
    if (aPhone != null && aPhone!.isNotEmpty) data['a_phone'] = aPhone;
    if (aDesignation != null && aDesignation!.isNotEmpty) data['a_designation'] = aDesignation;
    if (aDate != null && aDate!.isNotEmpty) data['a_date'] = aDate;
    return data;
  }

}

