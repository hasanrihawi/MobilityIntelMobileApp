import 'package:MobilityIntelMobileApp/config/routes/routes.dart';
import 'package:MobilityIntelMobileApp/config/routes/routes_config.dart';
import 'package:MobilityIntelMobileApp/models/_index.dart';
import 'package:MobilityIntelMobileApp/models/response_result.dart';
import 'package:MobilityIntelMobileApp/models/post.dart';
import 'package:MobilityIntelMobileApp/models/userSocialSummary.dart';
import 'package:MobilityIntelMobileApp/ui/views/networking/bloc/networking_bloc.dart';
import 'package:MobilityIntelMobileApp/ui/views/networking/bloc/post_card_bloc/post_card_bloc.dart';
import 'package:MobilityIntelMobileApp/ui/views/networking/bloc/profile_bloc/profile_bloc.dart';
import 'package:MobilityIntelMobileApp/ui/views/networking/screens/widgets/NewPostBox.dart';
import 'package:MobilityIntelMobileApp/ui/views/networking/screens/widgets/postCard.dart';
import 'package:MobilityIntelMobileApp/utils/ui/ui_utils.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shimmer/shimmer.dart';

class NetworkProfile extends StatefulWidget {
  final String userId;
  NetworkProfile(this.userId);
  @override
  _ProfileState createState() => _ProfileState(userId);
}

class _ProfileState extends State<NetworkProfile> {
  ProfileBloc profileBloc;
  PostCardBloc postCardBloc;
  String userId;
  bool isSelfProfile = true;
  ResponseResult<PostForReturn> userPosts;
  UserSocialSummary userSocialSummary;
  bool followedByMe = false;

  _ProfileState(this.userId);

  @override
  void initState() {
    profileBloc = ProfileBloc();
    postCardBloc = PostCardBloc();
    profileBloc.add(ProfileLoadScreenDataEvent(userId));
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
    userPosts = null;
    profileBloc.close();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<ProfileBloc>(
          create: (context) => profileBloc,
        ),
        BlocProvider<PostCardBloc>(
          create: (context) => postCardBloc,
        ),
      ],
      child: BlocConsumer<ProfileBloc, ProfileState>(
        listener: (context, state) {
          if (state is ProfileLoadingFinished) {
            userPosts = state.globalPosts;
            isSelfProfile = state.isSelfProfile;
            userSocialSummary = state.userSocialSummary;
            followedByMe = state.userSocialSummary.followedByMe;
          }
        },
        builder: (context, state) => buildScaffold(context, state),
      ),
    );
  }

  Scaffold buildScaffold(BuildContext context, ProfileState state) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SingleChildScrollView(
        child: Column(
          children: <Widget>[
            Stack(
              children: <Widget>[
                ///
                /// Create wave appbar
                ///
                ClipPath(
                  child: Container(
                    height: 200.0,
                    width: double.infinity,
                    decoration: BoxDecoration(
                        gradient: LinearGradient(
                            colors: [Color(0xFF6c7eec), Color(0xFF726ce7)])),
                  ),
                  clipper: BottomWaveClipper(),
                ),

                ///
                /// Get triangle widget
                ///
                _triangle(
                  20.0,
                  10.0,
                ),
                _triangle(
                  100.0,
                  80.0,
                ),
                _triangle(
                  40.0,
                  190.0,
                ),
                _triangle(
                  90.0,
                  270.0,
                ),
                _triangle(
                  20.0,
                  270.0,
                ),
                _triangle(
                  80.0,
                  360.0,
                ),

                buildActionBox(context, state, isSelfProfile),

                profile(context, userSocialSummary),
              ],
            ),
            if (isSelfProfile)
              NewPostBox(userSocialSummary, NetworkingBloc(), profileBloc),
            postsWidget(context, userPosts, userSocialSummary)
          ],
        ),
      ),
    );
  }

  Padding buildActionBox(
      BuildContext context, ProfileState state, bool isSelfProfile) {
    return Padding(
      padding: const EdgeInsets.only(
          left: 25.0, right: 25.0, top: 130.0, bottom: 0.0),
      child: Container(
        height: 100.0,
        width: double.infinity,
        decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.all(Radius.circular(10.0)),
            boxShadow: [
              BoxShadow(
                  color: Colors.black12.withOpacity(0.1),
                  blurRadius: 10.0,
                  spreadRadius: 4.0)
            ]),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: <Widget>[
            if (!isSelfProfile)
              if (!followedByMe)
                ElevatedButton(
                    child: Text("Follow",
                        style: TextStyle(
                            fontSize: 14,
                            color: Theme.of(context).textSelectionHandleColor)),
                    style: ButtonStyle(
                        foregroundColor:
                            MaterialStateProperty.all<Color>(Colors.white),
                        backgroundColor:
                            MaterialStateProperty.all<Color>(Color(0xFFFAF9FC)),
                        shape:
                            MaterialStateProperty.all<RoundedRectangleBorder>(
                                RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(25),
                                    side: BorderSide(
                                        color: Theme.of(context)
                                            .accentColor
                                            .withOpacity(0.5))))),
                    onPressed: () {
                      setState(() {
                        followedByMe = true;
                      });
                      profileBloc.add(FollowUserDataEvent(userId));
                    })
              else
                ElevatedButton(
                    child: Text("Unfollow",
                        style: TextStyle(
                            fontSize: 14,
                            color: Theme.of(context).textSelectionHandleColor)),
                    style: ButtonStyle(
                        foregroundColor: MaterialStateProperty.all<Color>(Colors.white),
                        backgroundColor: MaterialStateProperty.all<Color>(Color(0xFFFAF9FC)),
                        shape: MaterialStateProperty.all<RoundedRectangleBorder>(RoundedRectangleBorder(borderRadius: BorderRadius.circular(25), side: BorderSide(color: Theme.of(context).accentColor.withOpacity(0.5))))),
                    onPressed: () {
                      setState(() {
                        followedByMe = false;
                      });
                      profileBloc.add(UnfollowUserDataEvent(userId));
                    }),
            if (state is ProfileLoadingFinished)
              if (isSelfProfile) MessagesCountWidget() else SendMessageWidget()
            else
              CircularInfoCardLoading(),
            if (state is ProfileLoadingFinished)
              CircularInfoCard("Following", userSocialSummary.followingCount)
            else
              CircularInfoCardLoading(),
            if (state is ProfileLoadingFinished)
              CircularInfoCard("Followers", userSocialSummary.followersCount)
            else
              CircularInfoCardLoading(),
          ],
        ),
      ),
    );
  }
}

class MessagesCountWidget extends StatelessWidget {
  const MessagesCountWidget({
    Key key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        Container(
          height: 47.0,
          width: 47.0,
          decoration: BoxDecoration(
              borderRadius: BorderRadius.all(Radius.circular(50.0)),
              color: Color(0xFFFAF9FC)),
          child: Center(
            child: Icon(
              Icons.message,
              color: Theme.of(context).accentColor,
            ),
          ),
        ),
        SizedBox(
          height: 7.0,
        ),
        Text("Messages",
            style:
                TextStyle(color: Colors.black87, fontWeight: FontWeight.w600))
      ],
    );
  }
}

class SendMessageWidget extends StatelessWidget {
  const SendMessageWidget({
    Key key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        Container(
          height: 47.0,
          width: 47.0,
          decoration: BoxDecoration(
              borderRadius: BorderRadius.all(Radius.circular(50.0)),
              color: Color(0xFFFAF9FC)),
          child: Center(
            child: Icon(
              Icons.message,
              color: Theme.of(context).accentColor,
            ),
          ),
        ),
        SizedBox(
          height: 7.0,
        ),
        Text("Message",
            style:
                TextStyle(color: Colors.black87, fontWeight: FontWeight.w600))
      ],
    );
  }
}

Widget postsWidget(
    BuildContext context,
    ResponseResult<PostForReturn> userPosts,
    UserSocialSummary userSocialSummary) {
  if (userPosts != null)
    return ListView.builder(
      padding: EdgeInsets.zero,
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      itemCount: userPosts.result.length,
      itemBuilder: (context, index) {
        return PostCard(userPosts.result[index], false, true,
            userSocialSummary.user.referenceId);
      },
    );
  else
    return ListView.builder(
      padding: EdgeInsets.zero,
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      itemCount: 3,
      itemBuilder: (context, index) {
        return PostCardLoading();
      },
    );
}

class PostCardLoading extends StatelessWidget {
  const PostCardLoading();

  @override
  Widget build(BuildContext context) {
    double _width = MediaQuery.of(context).size.width;
    return Padding(
      padding: EdgeInsets.fromLTRB(10, 10, 10, 10),
      child: Container(
        height: 150,
        width: _width / 2.3,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(5.0)),
            color: Theme.of(context).canvasColor,
            boxShadow: [
              BoxShadow(
                  color: Color(0xFF656565).withOpacity(0.15),
                  blurRadius: 1.0,
                  spreadRadius: 1.0,
                  offset: Offset(0.1, 1.0))
            ]),
        child: Shimmer.fromColors(
          baseColor: Color(0xFF3B4659),
          highlightColor: Color(0xFF606B78),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Padding(
                padding: const EdgeInsets.only(top: 12.0, left: 10.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: EdgeInsets.only(left: 12.0),
                              width: 50,
                              height: 50,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Theme.of(context).hintColor,
                              ),
                            ),
                            SizedBox(
                              width: 10,
                            ),
                            Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  color: Theme.of(context).hintColor,
                                  height: 10.0,
                                  width: 120.0,
                                ),
                                Container(
                                  color: Theme.of(context).hintColor,
                                  height: 10.0,
                                  width: 120.0,
                                ),
                              ],
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            Container(
                              color: Theme.of(context).hintColor,
                              height: 17.0,
                              width: 20.0,
                            ),
                            SizedBox(
                              width: 10,
                            ),
                          ],
                        )
                      ],
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 15.0, left: 15.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      color: Theme.of(context).hintColor,
                      height: 30.0,
                      width: 250.0,
                    ),
                    SizedBox(
                      height: 15,
                    ),
                    Container(
                      color: Theme.of(context).hintColor,
                      height: 10.0,
                      width: 60.0,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

///
/// Triangle for appbar wave
///
Widget _triangle(double top, left) {
  return Padding(
    padding: EdgeInsets.only(top: top, left: left),
    child: ClipPath(
      child: Container(
        height: 40.0,
        width: 40.0,
        color: Colors.white12.withOpacity(0.09),
      ),
      clipper: TriangleClipper(),
    ),
  );
}

///
/// Create profile widget
///
Widget profile(BuildContext context, UserSocialSummary userInfo) {
  return Row(
    children: [
      Padding(
        padding: const EdgeInsets.only(left: 15.0, top: 40.0),
        child: InkWell(
          onTap: () {
            Navigator.pop(context);
          },
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.arrow_back,
                size: 24,
                color: Theme.of(context).textSelectionColor,
              ),
            ],
          ),
        ),
      ),
      Padding(
        padding: EdgeInsets.only(top: 40.0, left: 5.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[
            if (userInfo != null)
              Container(
                height: 75.0,
                width: 75.0,
                child: CachedNetworkImage(
                  imageUrl: userInfo.user.imageUrl ?? "",
                  imageBuilder: (context, imageProvider) => Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(100.0)),
                      border: Border.all(color: Colors.white, width: 2.0),
                      image: DecorationImage(
                        image: imageProvider,
                        fit: BoxFit.fill,
                      ),
                    ),
                  ),
                  placeholder: (context, url) => CircularProgressIndicator(),
                  errorWidget: (context, url, error) => CircleAvatar(
                    foregroundColor: Theme.of(context).textSelectionColor,
                    backgroundColor:
                        Theme.of(context).accentColor.withOpacity(0.4),
                    child: Text(
                      userInfo.user.fullName[0],
                      style:
                          TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              )
            else
              CirculeLoading(75, 75),
            SizedBox(
              width: 15.0,
            ),
            if (userInfo != null)
              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    userInfo.user.fullName,
                    style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 17.0,
                        color: Theme.of(context).textSelectionColor),
                  ),
                  GestureDetector(
                    child: ConstrainedBox(
                      constraints: BoxConstraints(maxWidth: 80),
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          userInfo.user?.businessName == null
                              ? " "
                              : userInfo.user?.businessName,
                          style: TextStyle(fontSize: 11),
                        ),
                      ),
                    ),
                    onTap: () async {
                      // if (!widget.isNavigationEnabled) return;
                      var businessName = userInfo.user?.businessName ?? "";
                      if (businessName == null || businessName.isEmpty) return;

                      Application.router.navigateTo(
                          context,
                          Routes.businessProfile
                              .replaceFirst(":name", businessName));
                    },
                  ),
                ],
              )
            else
              TwoTextLinesLoading(),
          ],
        ),
      ),
    ],
  );
}

///
/// Create wave appbar
///
class BottomWaveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    var path = new Path();
    path.lineTo(0.0, size.height - 20);

    var firstControlPoint = Offset(size.width / 4, size.height);
    var firstEndPoint = Offset(size.width / 2.25, size.height - 30.0);
    path.quadraticBezierTo(firstControlPoint.dx, firstControlPoint.dy,
        firstEndPoint.dx, firstEndPoint.dy);

    var secondControlPoint =
        Offset(size.width - (size.width / 3.25), size.height - 65);
    var secondEndPoint = Offset(size.width, size.height - 40);
    path.quadraticBezierTo(secondControlPoint.dx, secondControlPoint.dy,
        secondEndPoint.dx, secondEndPoint.dy);

    path.lineTo(size.width, size.height - 40);
    path.lineTo(size.width, 0.0);
    path.close();

    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}

///
/// Create triangle clipper
///
class TriangleClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();

    // path.lineTo(size.width, 0.0);
    // path.lineTo(size.width / 2, size.height);
    // path.close();

    path.moveTo(size.width / 2, 0); // move path point to (w/2,0)
    path.lineTo(0, size.width);
    path.lineTo(size.width, size.height);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(TriangleClipper oldClipper) => false;
}

class CircularInfoCardLoading extends StatelessWidget {
  CircularInfoCardLoading();
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Shimmer.fromColors(
          baseColor: Color(0xFF3B4659),
          highlightColor: Color(0xFF606B78),
          child: Container(
            padding: EdgeInsets.only(left: 12.0),
            width: 47,
            height: 47,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Theme.of(context).hintColor,
            ),
          ),
        ),
        SizedBox(
          height: 7,
        ),
        Shimmer.fromColors(
          baseColor: Color(0xFF3B4659),
          highlightColor: Color(0xFF606B78),
          child: Container(
            color: Theme.of(context).hintColor,
            height: 10.0,
            width: 60.0,
          ),
        ),
      ],
    );
  }
}

class CircularInfoCard extends StatelessWidget {
  final String title;
  final int count;
  CircularInfoCard(this.title, this.count);
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        Container(
          height: 47.0,
          width: 47.0,
          decoration: BoxDecoration(
              borderRadius: BorderRadius.all(Radius.circular(50.0)),
              color: Color(0xFFFAF9FC)),
          child: Center(
            child: Text(
              count.toString(),
              style: TextStyle(
                  color: Theme.of(context).accentColor,
                  fontWeight: FontWeight.w600),
            ),
          ),
        ),
        SizedBox(
          height: 7.0,
        ),
        Text(title,
            style:
                TextStyle(color: Colors.black87, fontWeight: FontWeight.w600))
      ],
    );
  }
}
