class TopicForAdd {
  final String name;
  TopicForAdd({this.name});

  Map<String, dynamic> toJson() => {
        'name': name,
      };

  static dynamic listToJson(List<TopicForAdd> str) =>
      List<dynamic>.from(str.map((x) => x.toJson()));
}
