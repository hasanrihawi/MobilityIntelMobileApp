class AttachmentForAdd {
  final FileType type;
  final String url;
  final String thumbUrl;
  AttachmentForAdd({this.type, this.url, this.thumbUrl});

  Map<String, dynamic> toJson() => {
        'type': type,
        'url': url,
        'thumbUrl': thumbUrl,
      };
}

enum FileType {
  image,
  video,
}
