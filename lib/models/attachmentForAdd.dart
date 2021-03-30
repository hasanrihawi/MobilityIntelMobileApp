class AttachmentForAdd {
  final FileType type;
  final String url;
  final String thumbUrl;
  AttachmentForAdd({this.type, this.url, this.thumbUrl});

  Map<String, dynamic> toJson() => {
        'type': type.toString().split('.').last,
        'url': url,
        'thumbUrl': thumbUrl,
      };

  static fromMap(Map<String, dynamic> map) => AttachmentForAdd(
        type: FileType.values.firstWhere((e) =>
            e.toString().split('.').last.toLowerCase() ==
            map['type'].toString().toLowerCase()),
        url: map['url'],
        thumbUrl: map['thumbUrl'],
      );

  static dynamic listToJson(List<AttachmentForAdd> str) =>
      List<dynamic>.from(str.map((x) => x.toJson()));

  static List<AttachmentForAdd> listFromJson(dynamic str) =>
      List<AttachmentForAdd>.from(str.map((x) => fromMap(x)));
}

enum FileType {
  image,
  video,
}
