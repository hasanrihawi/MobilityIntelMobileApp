import 'package:MobilityIntelMobileApp/models/user.dart';

class UserSocialSummary {
  final User user;
  final int followingCount;
  final int followersCount;
  final bool followedByMe;
  bool blockByMe;

  UserSocialSummary(
      {this.user,
      this.followingCount,
      this.followersCount,
      this.followedByMe,
      this.blockByMe});

  static fromMap(Map<String, dynamic> map) => UserSocialSummary(
        user: User.fromMap(map['user']),
        followingCount: map['followingCount'],
        followersCount: map['followersCount'],
        followedByMe: map['followedByMe'],
        blockByMe: map['blockByMe'],
      );
}
