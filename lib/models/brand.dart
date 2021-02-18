class Brand {
  final String referenceId;
  final String name;
  Brand({this.referenceId, this.name});

  static fromMap(Map<String, dynamic> map) =>
      Brand(referenceId: map['referenceId'], name: map['name']);

  @override
  String toString() {
    return this.name;
  }
}
