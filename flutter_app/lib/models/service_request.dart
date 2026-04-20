class ServiceRequest {
  final int id;
  final int patientId;
  final int providerId;
  final String serviceType;
  final String location;
  final DateTime scheduledDate;
  final String status; // pending, scheduled, completed, cancelled
  final String? notes;
  final DateTime createdAt;

  ServiceRequest({
    required this.id,
    required this.patientId,
    required this.providerId,
    required this.serviceType,
    required this.location,
    required this.scheduledDate,
    required this.status,
    this.notes,
    required this.createdAt,
  });

  factory ServiceRequest.fromJson(Map<String, dynamic> json) {
    return ServiceRequest(
      id: json['id'] ?? 0,
      patientId: json['patientId'] ?? 0,
      providerId: json['providerId'] ?? 0,
      serviceType: json['serviceType'] ?? '',
      location: json['location'] ?? '',
      scheduledDate: DateTime.parse(json['scheduledDate'] ?? DateTime.now().toString()),
      status: json['status'] ?? 'pending',
      notes: json['notes'],
      createdAt: DateTime.parse(json['createdAt'] ?? DateTime.now().toString()),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'patientId': patientId,
      'providerId': providerId,
      'serviceType': serviceType,
      'location': location,
      'scheduledDate': scheduledDate.toIso8601String(),
      'status': status,
      'notes': notes,
      'createdAt': createdAt.toIso8601String(),
    };
  }
}
