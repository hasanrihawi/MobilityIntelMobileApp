class Brand {
  final String referenceId;
  final String name;
  bool isSelected = false;
  Brand({this.referenceId, this.name});

  static fromMap(Map<String, dynamic> map) =>
      Brand(referenceId: map['referenceId'], name: map['name']);

  void setIsSelected(bool isSelected) {
    this.isSelected = isSelected;
  }

  @override
  String toString() {
    return this.name;
  }
}
