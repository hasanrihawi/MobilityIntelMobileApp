import 'package:MobilityIntelMobileApp/models/user.dart';

class PostReportRequest {
  final String referenceId;
  final int reportType;
  PostReportRequest({this.referenceId, this.reportType});
  static fromMap(Map<String, dynamic> map) => PostReportRequest(
      referenceId: map['referenceId'], reportType: map['reportType']);

  Map<String, dynamic> toJson() =>
      {'postReferenceId': referenceId, 'reportType': reportType};

  static List<PostReportRequest> listFromJson(dynamic str) =>
      List<PostReportRequest>.from(str.map((x) => fromMap(x)));
}
