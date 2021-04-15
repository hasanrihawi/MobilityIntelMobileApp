class CurrentUserReaction {
  final String referenceId;
  final DateTime createdDate;
  final String reactionType;

  CurrentUserReaction({this.referenceId, this.createdDate, this.reactionType});

  static fromMap(Map<String, dynamic> map) => CurrentUserReaction(
        referenceId: map['referenceId'],
        createdDate: DateTime.parse(map['createdDate']),
        reactionType: map['reactionType'],
      );
}
