class CommentForAdd {
  final String postReferenceId;
  final String description;
  CommentForAdd({this.postReferenceId, this.description});

  Map<String, dynamic> toJson() => {
        'postReferenceId': postReferenceId,
        'description': description,
      };
}
