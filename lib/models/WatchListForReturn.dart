import 'package:MobilityIntelMobileApp/models/editionForReturn.dart';

class WatchListForReturn {
  final String referenceId;
  final List<EditionForReturn> editions;

  WatchListForReturn({this.referenceId, this.editions});

  static fromMap(Map<String, dynamic> map) => WatchListForReturn(
      referenceId: map['referenceId'],
      editions: EditionForReturn.listFromJson(map['editions']));
}
