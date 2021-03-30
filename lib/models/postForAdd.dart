import 'package:MobilityIntelMobileApp/models/_index.dart';
import 'package:MobilityIntelMobileApp/models/attachmentForAdd.dart';

class PostForAdd {
  final String description;
  final List<TopicForAdd> topics;
  final List<AttachmentForAdd> attachments;
  PostForAdd({this.description, this.topics, this.attachments});

  Map<String, dynamic> toJson() => {
        'description': description,
        'topics': topics != null && topics.length > 0
            ? TopicForAdd.listToJson(topics)
            : <TopicForAdd>[],
        'attachments': attachments != null && attachments.length > 0
            ? AttachmentForAdd.listToJson(attachments)
            : <AttachmentForAdd>[],
      };
}
