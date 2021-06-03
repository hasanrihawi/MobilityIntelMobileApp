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
  final List<AttributeValue> values;
  List<String> selectedValues = <String>[];
  final bool isEditionAttribute;
  bool isSelected = false;
  String currentName;

  Attribute(
      {this.values, this.isEditionAttribute, this.name, this.currentName});

  static fromMap(Map<String, dynamic> map) => Attribute(
        isEditionAttribute: map['isEditionAttribute'] as bool,
        values: List<String>.from(map['values'])
            .map((e) => AttributeValue(value: e))
            .toList(),
        name: map['name'],
        currentName: map['name'],
      );

  void setIsSelected(bool isSelected) {
    this.isSelected = isSelected;
  }

  @override
  String toString() {
    return this.name;
  }
}

class AttributeValue {
  final String value;
  bool isSelected = false;
  AttributeValue({this.value});
}
