import 'package:MobilityIntelMobileApp/models/user.dart';

class UserSocialSummary {
  final User user;
  final int followingCount;
  final int followersCount;
  final bool followedByMe;

  UserSocialSummary(
      {this.user, this.followingCount, this.followersCount, this.followedByMe});

  static fromMap(Map<String, dynamic> map) => UserSocialSummary(
        user: User.fromMap(map['user']),
        followingCount: map['followingCount'],
        followersCount: map['followersCount'],
        followedByMe: map['followedByMe'],
      );
}
