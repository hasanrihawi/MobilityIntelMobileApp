import 'package:MobilityIntelMobileApp/models/_index.dart';
import 'package:MobilityIntelMobileApp/models/comment.dart';
import 'package:MobilityIntelMobileApp/models/topic.dart';
import 'package:MobilityIntelMobileApp/models/user.dart';

class PostForReturn {
  final String referenceId;
  final DateTime createdDate;
  final User user;
  final String title;
  final String description;
  final List<Comment> comments;
  final List<Topic> topics;
  final List<AttachmentForAdd> attachments;
  CurrentUserReaction currentUserReaction;
  int reactionLikeCount;
  PostForReturn(
      {this.referenceId,
      this.createdDate,
      this.user,
      this.title,
      this.description,
      this.comments,
      this.topics,
      this.attachments,
      this.currentUserReaction,
      this.reactionLikeCount});

  static fromMap(Map<String, dynamic> map) => PostForReturn(
      referenceId: map['referenceId'],
      createdDate: DateTime.parse(map['createdDate']),
      user: map['user'] == null ? null : User.fromMap(map['user']),
      title: map['title'],
      description: map['description'],
      comments: Comment.listFromJson(map['comments']),
      topics: Topic.listFromJson(map['topics']),
      currentUserReaction: map['currentUserReaction'] == null
          ? null
          : CurrentUserReaction.fromMap(map['currentUserReaction']),
      reactionLikeCount: map['reactionLikeCount'],
      attachments: AttachmentForAdd.listFromJson(map['attachments']));

  bool get isCurrentUserLike {
    if (currentUserReaction != null &&
        currentUserReaction.reactionType == "Like")
      return true;
    else
      return false;
  }
}
