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
  PostForReturn(
      {this.referenceId,
      this.createdDate,
      this.user,
      this.title,
      this.description,
      this.comments,
      this.topics,
      this.attachments});

  static fromMap(Map<String, dynamic> map) => PostForReturn(
      referenceId: map['referenceId'],
      createdDate: DateTime.parse(map['createdDate'] + 'Z'),
      user: map['user'] == null ? null : User.fromMap(map['user']),
      title: map['title'],
      description: map['description'],
      comments: Comment.listFromJson(map['comments']),
      topics: Topic.listFromJson(map['topics']),
      attachments: AttachmentForAdd.listFromJson(map['attachments']));
}
