class Attachment {
  final FileType type;
  final String url;
  Attachment({this.type, this.url});
}

enum FileType {
  image,
  video,
}
