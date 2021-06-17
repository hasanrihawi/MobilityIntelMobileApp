import 'package:MobilityIntelMobileApp/config/routes/routes.dart';
import 'package:MobilityIntelMobileApp/config/routes/routes_config.dart';
import 'package:MobilityIntelMobileApp/models/userBrief.dart';
import 'package:MobilityIntelMobileApp/ui/views/networking/bloc/followers_bloc/followers_bloc.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FollowersScreen extends StatefulWidget {
  final FollowersTab tab;

  const FollowersScreen({Key key, this.tab}) : super(key: key);
  @override
  _FollowersScreenState createState() => _FollowersScreenState();
}

class _FollowersScreenState extends State<FollowersScreen> {
  FollowersBloc bloc;
  List<UserBrief> followers;
  List<UserBrief> following;

  @override
  void initState() {
    bloc = FollowersBloc();
    bloc.add(LoadScreenDataEvent());

    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
    bloc.close();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
        create: (context) => bloc,
        child: BlocConsumer<FollowersBloc, FollowersState>(
          listener: (context, state) {
            if (state is SecreenLoaded) {
              followers = state.followers;
              following = state.following;
            }
          },
          builder: (context, state) {
            return _buildScaffold(context, state);
          },
        ));
  }

  _buildScaffold(BuildContext context, FollowersState state) {
    return DefaultTabController(
      initialIndex: widget.tab == FollowersTab.Following ? 0 : 1,
      length: 2,
      child: Scaffold(
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          appBar: AppBar(
            backgroundColor: Theme.of(context).scaffoldBackgroundColor,
            bottom: TabBar(
              labelColor: Theme.of(context).bottomAppBarColor,
              tabs: [
                Tab(text: "Following"),
                Tab(text: "Followers"),
              ],
            ),
            title: Text(
              'Network Relationship',
              style: TextStyle(
                  color: Theme.of(context).bottomAppBarColor,
                  fontSize: 25,
                  fontWeight: FontWeight.w100),
            ),
            leading: IconButton(
              icon: Icon(
                Icons.arrow_back,
                color: Theme.of(context).textSelectionTheme.selectionColor,
              ),
              onPressed: () => Navigator.of(context).pop(),
            ),
          ),
          body: TabBarView(
            children: [
              _buildFollowing(context, state),
              _buildFollowers(context, state)
            ],
          )),
    );
  }

  Widget _buildFollowers(BuildContext context, FollowersState state) {
    if (state is Loading) {
      return _buildLabel(context, "Loading");
    } else if (followers == null) {
      return _buildLabel(context, "List is empty!!");
    } else
      return ListView.builder(
        padding: EdgeInsets.only(top: 10),
        itemCount: followers.length,
        itemBuilder: (BuildContext context, int index) {
          return _buildUser(context, followers[index]);
        },
      );
  }

  Widget _buildFollowing(BuildContext context, FollowersState state) {
    if (state is Loading) {
      return _buildLabel(context, "Loading");
    } else if (following == null) {
      return _buildLabel(context, "List is empty!!");
    } else
      return ListView.builder(
        padding: EdgeInsets.only(top: 10),
        itemCount: following.length,
        itemBuilder: (BuildContext context, int index) {
          return _buildUser(context, following[index]);
        },
      );
  }

  Widget _buildUser(BuildContext context, UserBrief user) {
    return ListTile(
      leading: Container(
        width: 50,
        height: 50,
        child: GestureDetector(
          child: CachedNetworkImage(
            imageUrl: user.imageUrl ?? "",
            imageBuilder: (context, imageProvider) => Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                image: DecorationImage(
                  image: imageProvider,
                  fit: BoxFit.fill,
                ),
              ),
            ),
            placeholder: (context, url) => CircularProgressIndicator(),
            errorWidget: (context, url, error) => CircleAvatar(
              foregroundColor:
                  Theme.of(context).textSelectionTheme.selectionColor,
              backgroundColor: Theme.of(context).accentColor.withOpacity(0.4),
              child: Text(
                user.fullName[0],
                style: TextStyle(fontSize: 25),
              ),
            ),
          ),
          onTap: () async {
            await Application.router.navigateTo(
              context,
              Routes.networkingProfile,
              routeSettings: RouteSettings(
                arguments: user.referenceId,
              ),
            );
          },
        ),
      ),
      title: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          GestureDetector(
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: 140),
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  user.fullName,
                  style: TextStyle(fontWeight: FontWeight.w900),
                ),
              ),
            ),
            onTap: () async {
              await Application.router
                  .navigateTo(
                    context,
                    Routes.networkingProfile,
                    routeSettings: RouteSettings(
                      arguments: user.referenceId,
                    ),
                  )
                  .then((value) => bloc.add(LoadScreenDataEvent()));
            },
          ),
          SizedBox(
            width: 2,
          ),
          GestureDetector(
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: 80),
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  bussinessName(user),
                  style: TextStyle(fontSize: 11),
                ),
              ),
            ),
            onTap: () async {
              // if (!widget.isNavigationEnabled) return;
              var businessName = user?.businessName ?? "";
              if (businessName == null || businessName.isEmpty) return;

              Application.router.navigateTo(context,
                  Routes.businessProfile.replaceFirst(":name", businessName));
            },
          ),
        ],
      ),
    );
  }

  String bussinessName(UserBrief user) {
    if (user?.businessName == null)
      return " ";
    else
      return "@" + user?.businessName;
  }

  Widget _buildLabel(BuildContext context, String label) {
    return Container(
        alignment: Alignment.center,
        padding: EdgeInsets.only(top: 10, left: 5),
        child: Text(label,
            style: TextStyle(
                fontSize: 20,
                color: Theme.of(context).textSelectionTheme.selectionColor)));
  }
}

enum FollowersTab { Followers, Following }
