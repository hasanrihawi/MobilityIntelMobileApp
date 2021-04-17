import 'package:MobilityIntelMobileApp/config/routes/routes.dart';
import 'package:MobilityIntelMobileApp/config/routes/routes_config.dart';
import 'package:MobilityIntelMobileApp/models/userSocialSummary.dart';
import 'package:MobilityIntelMobileApp/ui/views/networking/bloc/networking_bloc.dart';
import 'package:MobilityIntelMobileApp/ui/views/networking/bloc/profile_bloc/profile_bloc.dart';
import 'package:MobilityIntelMobileApp/ui/views/networking/screens/post.dart';
import 'package:MobilityIntelMobileApp/utils/ui/ui_utils.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class NewPostBox extends StatelessWidget {
  final UserSocialSummary userInfo;
  final NetworkingBloc networkingBloc;
  final ProfileBloc profileBloc;
  NewPostBox(this.userInfo, this.networkingBloc, this.profileBloc);
  @override
  Widget build(BuildContext context) {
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
                      if (userInfo != null)
                        Padding(
                          padding: EdgeInsets.only(top: 10),
                          child: Container(
                            height: 50.0,
                            width: 50.0,
                            child: CachedNetworkImage(
                              imageUrl: userInfo.user.imageUrl ?? "",
                              imageBuilder: (context, imageProvider) =>
                                  Container(
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  image: DecorationImage(
                                    image: imageProvider,
                                    fit: BoxFit.fill,
                                  ),
                                ),
                              ),
                              placeholder: (context, url) =>
                                  CircularProgressIndicator(),
                              errorWidget: (context, url, error) =>
                                  CircleAvatar(
                                foregroundColor:
                                    Theme.of(context).textSelectionColor,
                                backgroundColor: Theme.of(context)
                                    .accentColor
                                    .withOpacity(0.4),
                                child: Text(userInfo.user.fullName),
                              ),
                            ),
                          ),
                        )
                      else
                        Padding(
                          padding: EdgeInsets.only(top: 10),
                          child: CirculeLoading(50, 50),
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
            onTap: () async {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) {
                    return Post(
                      userInfo: userInfo,
                      networkingBloc: networkingBloc,
                      profileBloc: profileBloc,
                    );
                  },
                ),
              );
              // await Application.router.navigateTo(
              //   context,
              //   Routes.post,
              //   routeSettings: RouteSettings(
              //     arguments: userInfo,
              //   ),
              // );
            },
            child: new Container(
              width: MediaQuery.of(context).size.width,
              height: 140,
              color: Colors.transparent,
            )),
      ],
    );
  }
}
