class Category {
  final String referenceId;
  final String name;
  final List<Attribute> attributes;
  bool isSelected = false;
  Category({this.referenceId, this.name, this.attributes});

  static Category fromMap(Map<String, dynamic> map) {
    List<Attribute> attributeList = <Attribute>[];

    for (var i = 0; i < (map['attributes'].length); i++) {
      attributeList.add(Attribute.fromMap((map['attributes'][i])));
    }

    return new Category(
        referenceId: map['referenceId'],
        name: map['name'],
        attributes: attributeList);
  }

  void setIsSelected(bool isSelected) {
    this.isSelected = isSelected;
  }

  @override
  String toString() {
    return this.name;
  }
}

class Attribute {
  final String name;
  final List<String> values;
  final bool isEditionAttribute;

  Attribute({this.values, this.isEditionAttribute, this.name});

  static fromMap(Map<String, dynamic> map) => Attribute(
      isEditionAttribute: map['isEditionAttribute'] as bool,
      values: new List<String>.from(map['values']),
      name: map['name']);

  @override
  String toString() {
    return this.name;
  }
}
