// We do call the rest store data on a remote api
// for that we need to write the rest API call at a single place and need to return the data
import 'dart:async';
import 'package:MobilityIntelMobileApp/models/chatListItem.dart';
import 'package:MobilityIntelMobileApp/utils/services/user_service.dart';

class LocalChatList {
  static Map<String, List<ChatListItem>> chatListItems =
      new Map<String, List<ChatListItem>>();
  static StreamController<ChatListItem> controller =
      new StreamController<ChatListItem>();
  static Stream stream;
  void run(String userId) {
    controller = StreamController.broadcast();
    controller.stream.listen((p) {
      if (chatListItems[userId] == null) {
        chatListItems = new Map<String, List<ChatListItem>>();
        chatListItems[userId] = [];
      }
      var isMessageExist =
          chatListItems[userId].where((element) => element.id == p.id).toList();

      if (isMessageExist.length > 0) {
        if (isMessageExist[0].lastMessage != p.lastMessage) {
          chatListItems[userId].removeWhere((element) => element.id == p.id);
          chatListItems[userId].add(p);
          sortList(userId);
        }

        return;
      }
      chatListItems[userId].add(p);
      sortList(userId);
      // messageList.sort((a, b) => a.timestamp.compareTo(b.timestamp));
    });
    stream = controller.stream;
  }

  Future clearList() async {
    UserService currentUser = new UserService();
    var userInfo = await currentUser.getUser(force: true);
    chatListItems.remove(userInfo.referenceId);
  }

  void sortList(String userId) {
    chatListItems[userId].sort((a, b) {
      var adate = a.timestamp;
      var bdate = b.timestamp;
      return bdate.compareTo(adate);
    });
  }

  Future<void> sendMessage(ChatListItem chatListItem) async {
    controller.add(chatListItem);
  }

  void dispose() {
    controller?.close();
    controller = null;
  }
}
