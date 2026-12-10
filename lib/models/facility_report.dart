class FacilityReport {
  static const types = ['Cleanliness', 'Electricity', 'Classroom'];
  static const statuses = ['Pending', 'Handling', 'Done'];

  final int id;
  final String locationTitle;
  final String issueDetail;
  final String facilityType;
  String status;
  final double latitude;
  final double longitude;

  FacilityReport({
    required this.id,
    required this.locationTitle,
    required this.issueDetail,
    required this.facilityType,
    this.status = 'Pending',
    this.latitude = 0.0,
    this.longitude = 0.0,
  });

  factory FacilityReport.fromJson(Map<String, dynamic> json) {
    final int id = json['id'] ?? 0;
    return FacilityReport(
      id: id,
      locationTitle: json['name'] ?? '',
      issueDetail: json['body'] ?? '',
      facilityType: json['facilityType'] ?? types[id % types.length],
      status: json['status'] ?? 'Pending',
      latitude: (json['latitude'] as num?)?.toDouble() ?? 0.0,
      longitude: (json['longitude'] as num?)?.toDouble() ?? 0.0,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': locationTitle,
    'body': issueDetail,
    'facilityType': facilityType,
    'status': status,
    'latitude': latitude,
    'longitude': longitude,
  };


  static int countByStatus(List<FacilityReport> list, String status) =>
      list.where((r) => r.status == status).length;
}