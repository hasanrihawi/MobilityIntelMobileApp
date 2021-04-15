import 'package:MobilityIntelMobileApp/models/user.dart';

class UserSocialSummary {
  final User user;
  final int followingCount;
  final int followersCount;

  UserSocialSummary({
    this.user,
    this.followingCount,
    this.followersCount,
  });

  static fromMap(Map<String, dynamic> map) => UserSocialSummary(
        user: User.fromMap(map['user']),
        followingCount: map['followingCount'],
        followersCount: map['followersCount'],
      );
}
