import 'package:MobilityIntelMobileApp/config/routes/routes.dart';
import 'package:MobilityIntelMobileApp/config/routes/routes_config.dart';
import 'package:MobilityIntelMobileApp/constants/app_colors.dart';
import 'package:MobilityIntelMobileApp/models/userTopics.dart';
import 'package:MobilityIntelMobileApp/ui/views/networking/bloc/profile_bloc/profile_bloc.dart';
import 'package:MobilityIntelMobileApp/ui/views/networking/screens/widgets/postCard.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shimmer/shimmer.dart';

class NetworkProfile extends StatefulWidget {
  @override
  _ProfileState createState() => _ProfileState();
}

class _ProfileState extends State<NetworkProfile> {
  ProfileBloc profileBloc;

  @override
  void initState() {
    profileBloc = ProfileBloc();
    profileBloc.add(LoadScreenDataEvent());
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
    profileBloc.close();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => profileBloc,
      child: BlocConsumer<ProfileBloc, ProfileState>(
        listener: (context, state) {
          if (state != null) {}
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

                buildActionBox(context, state),

                profile(context),
              ],
            ),
            newPostWidget(context, state),
            postsWidget(context, state)
          ],
        ),
      ),
    );
  }

  Padding buildActionBox(BuildContext context, ProfileState state) {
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
            if (state is ProfileLoadingFinished)
              MessagesCountWidget()
            else
              CircularInfoCardLoading(),
            if (state is ProfileLoadingFinished)
              CircularInfoCard("Following", 428)
            else
              CircularInfoCardLoading(),
            if (state is ProfileLoadingFinished)
              CircularInfoCard("Followers", 784)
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

Widget postsWidget(BuildContext context, ProfileState state) {
  if (state is ProfileLoadingFinished)
    return ListView.builder(
      padding: EdgeInsets.zero,
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      itemCount: state.globalPosts.result.length,
      itemBuilder: (context, index) {
        return PostCard(state.globalPosts.result[index]);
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

newPostWidget(BuildContext context, ProfileState state) {
  return Stack(
    children: [
      Container(
        padding: EdgeInsets.fromLTRB(5, 10, 5, 0),
        child: Card(
          clipBehavior: Clip.antiAlias,
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 15),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: EdgeInsets.only(top: 10),
                      child: Image.asset('assets/images/userPhoto.png'),
                    ),
                    Container(
                      padding: EdgeInsets.fromLTRB(15, 0, 0, 0),
                      width: MediaQuery.of(context).size.width / 1.4,
                      child: TextField(
                        keyboardType: TextInputType.multiline,
                        decoration: InputDecoration(
                          hintText: 'What\'s on your mind?',
                        ),
                        minLines: 2,
                        maxLines: 7,
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 5),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        IconButton(
                          onPressed: () async {
                            // _showPicker(context, FileType.image);
                          },
                          icon: Icon(
                            CupertinoIcons.photo,
                            color: Theme.of(context).accentColor,
                          ),
                          iconSize: 20.0,
                        ),
                        IconButton(
                          onPressed: () async {
                            // _showPicker(context, FileType.video);
                          },
                          icon: Icon(
                            CupertinoIcons.video_camera,
                            color: Theme.of(context).accentColor,
                          ),
                          iconSize: 32.0,
                        ),
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.only(right: 20),
                      child: ElevatedButton.icon(
                        onPressed: () async {},
                        icon: Icon(CupertinoIcons.paperplane_fill, size: 15),
                        style: ButtonStyle(
                          backgroundColor:
                              MaterialStateProperty.resolveWith<Color>(
                            (Set<MaterialState> states) {
                              if (states.contains(MaterialState.pressed))
                                return Theme.of(context).accentColor;
                              return Theme.of(context)
                                  .accentColor; // Use the component's default.
                            },
                          ),
                        ),
                        label: Text("Post"),
                      ),
                    )
                  ],
                ),
              ),
              SizedBox(
                height: 5,
              )
            ],
          ),
        ),
      ),
      GestureDetector(
          onTap: () {
            Application.router.navigateTo(context, Routes.post);
          },
          child: new Container(
            width: MediaQuery.of(context).size.width,
            height: 140,
            color: Colors.transparent,
          )),
    ],
  );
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
Widget profile(BuildContext context) {
  return Padding(
    padding: EdgeInsets.only(top: 50.0, left: 22.0),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: <Widget>[
        Container(
          height: 53.0,
          width: 53.0,
          decoration: BoxDecoration(
              borderRadius: BorderRadius.all(Radius.circular(100.0)),
              border: Border.all(color: Colors.white, width: 2.0),
              image: DecorationImage(
                  image: AssetImage("assets/images/userPhoto.png"),
                  fit: BoxFit.cover)),
        ),
        SizedBox(
          width: 15.0,
        ),
        Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              "Hasan Rihawi",
              style: TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 17.0,
                  color: Theme.of(context).textSelectionColor),
            ),
            Text(
              '@' + "Mobility",
              style: TextStyle(
                  fontWeight: FontWeight.w300,
                  color: Theme.of(context).textSelectionColor),
            )
          ],
        )
      ],
    ),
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
    path.lineTo(size.width, 0.0);
    path.lineTo(size.width / 2, size.height);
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
