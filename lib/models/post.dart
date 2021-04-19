import 'package:MobilityIntelMobileApp/models/_index.dart';
import 'package:MobilityIntelMobileApp/models/comment.dart';
import 'package:MobilityIntelMobileApp/models/topic.dart';
import 'package:MobilityIntelMobileApp/models/user.dart';
import 'package:flutter_mentions/flutter_mentions.dart';

class PostForReturn {
  final String referenceId;
  final DateTime createdDate;
  final User user;
  final String title;
  final String description;
  final List<Comment> comments;
  final List<Topic> topics;
  final List<AttachmentForAdd> attachments;
  final List<PostMentionForReturn> mentions;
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
      this.mentions,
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
      mentions: PostMentionForReturn.listFromJson(map['mentions']),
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

  String getRefrenceIdByName(String mentionName) {
    if (mentions.isEmpty ||
        mentions.where((e) => e.name == mentionName).isEmpty) return "";

    var user = mentions.firstWhere((e) => e.name == mentionName);
    if (user != null)
      return user.referenceId;
    else
      return "";
  }
}
