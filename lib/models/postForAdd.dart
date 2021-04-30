import 'package:MobilityIntelMobileApp/models/_index.dart';
import 'package:MobilityIntelMobileApp/models/attachmentForAdd.dart';
import 'package:MobilityIntelMobileApp/models/mentionsRequest.dart';

class PostForAdd {
  final String description;
  final List<TopicForAdd> topics;
  final List<AttachmentForAdd> attachments;
  final List<MentionsRequest> mentions;
  PostForAdd({this.description, this.topics, this.attachments, this.mentions});

  Map<String, dynamic> toJson() => {
        'description': description,
        'topics': topics != null && topics.length > 0
            ? TopicForAdd.listToJson(topics)
            : <TopicForAdd>[],
        'attachments': attachments != null && attachments.length > 0
            ? AttachmentForAdd.listToJson(attachments)
            : <AttachmentForAdd>[],
        'mentions': mentions != null && mentions.length > 0
            ? MentionsRequest.listToJson(mentions)
            : <MentionsRequest>[],
      };
}
