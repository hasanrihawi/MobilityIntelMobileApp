import 'dart:convert';

class EditionDailyForReturn {
  final String editionReferenceId;
  final String editionName;
  final List<EditionDailyItem> values;

  EditionDailyForReturn(
      {this.editionReferenceId, this.editionName, this.values});

  static fromMap(Map<String, dynamic> map) => EditionDailyForReturn(
        editionReferenceId: map['editionReferenceId'],
        editionName: map['editionName'],
        values: EditionDailyItem.listFromJson(map['values']),
      );

  static List<EditionDailyForReturn> listFromJson(dynamic str) =>
      List<EditionDailyForReturn>.from(json.decode(str).map((x) => fromMap(x)));
}

class EditionDailyItem {
  final double open;
  final double close;
  final double highest;
  final double lowest;
  final double ratio;
  final int timeFrame;
  final double averagePrice;

  EditionDailyItem(
      {this.open,
      this.close,
      this.highest,
      this.lowest,
      this.ratio,
      this.timeFrame,
      this.averagePrice});

  static fromMap(Map<String, dynamic> map) => EditionDailyItem(
        open: map['open'],
        close: map['close'],
        highest: map['highest'],
        lowest: map['lowest'],
        ratio: map['ratio'],
        timeFrame: map['timeFrame'],
        averagePrice: map['averagePrice'],
      );

  static List<EditionDailyItem> listFromJson(dynamic str) =>
      List<EditionDailyItem>.from(str.map((x) => fromMap(x)));
}
