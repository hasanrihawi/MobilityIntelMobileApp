class AttributeKeyValue {
  final String attributeName;
  final String attributeValue;
  AttributeKeyValue({this.attributeName, this.attributeValue});

  static fromMap(Map<String, dynamic> map) => AttributeKeyValue(
      attributeName: map['attributeName'],
      attributeValue: map['attributeValue']);

  static List<AttributeKeyValue> listFromJson(dynamic str) =>
      List<AttributeKeyValue>.from(str.map((x) => fromMap(x)));
}
