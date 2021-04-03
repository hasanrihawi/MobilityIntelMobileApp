import 'package:MobilityIntelMobileApp/config/routes/routes.dart';
import 'package:MobilityIntelMobileApp/config/routes/routes_config.dart';
import 'package:MobilityIntelMobileApp/constants/app_colors.dart';
import 'package:MobilityIntelMobileApp/models/_index.dart';
import 'package:MobilityIntelMobileApp/models/brandsDaily.dart';
import 'package:MobilityIntelMobileApp/ui/shared/widgets/img-preview.dart';
import 'package:MobilityIntelMobileApp/ui/views/networking/bloc/networking_bloc.dart';
import 'package:MobilityIntelMobileApp/utils/ui/searchBar/search_bar.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_sparkline/flutter_sparkline.dart';
import 'package:shimmer/shimmer.dart';
// import 'package:flutter/scheduler.dart' show timeDilation;
import 'package:timeago/timeago.dart' as timeago;

class Networking extends StatefulWidget {
  NetworkingWidgetState createState() => NetworkingWidgetState();
}

class NetworkingWidgetState extends State<Networking> {
  bool loadCard = true;
  NetworkingBloc networkingBloc;
  SearchBar searchBar;

  @override
  void initState() {
    networkingBloc = NetworkingBloc();
    networkingBloc.add(LoadScreenDataEvent());
    searchBar = new SearchBar(
        setState: setState,
        hintText: 'Find Post ...',
        onSubmitted: print,
        buildDefaultAppBar: buildAppBar);
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
    networkingBloc.close();
  }

  Widget build(BuildContext context) {
    // timeDilation = 2.0;
    return BlocProvider(
      create: (context) => networkingBloc,
      child: BlocConsumer<NetworkingBloc, NetworkingState>(
        listener: (context, state) {
          if (state != null) {}
        },
        builder: (context, state) => buildScaffold(context, state),
      ),
    );
  }

  Scaffold buildScaffold(BuildContext context, NetworkingState state) {
    return Scaffold(
      appBar: searchBar.build(context),
      body: CustomScrollView(
        slivers: <Widget>[
          SliverAppBar(
            pinned: false,
            snap: false,
            floating: false,
            stretch: true,
            backgroundColor: Theme.of(context).scaffoldBackgroundColor,
            expandedHeight: 220.0,
            flexibleSpace: FlexibleSpaceBar(
              background: Column(
                children: [
                  marketRatioWidget(context, state),
                  newPostWidget(context, state),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: postsWidget(context, state),
          ),
        ],
      ),
    );
  }

  Widget buildAppBar(BuildContext context) {
    return AppBar(
      title: Center(
        child: Text(
          'Networking',
          style: TextStyle(
              color: Theme.of(context).textSelectionColor,
              fontSize: 30,
              fontWeight: FontWeight.w100),
        ),
      ),
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      elevation: 0,
      actions: [searchBar.getSearchAction(context)],
    );
  }
}

newPostWidget(BuildContext context, NetworkingState state) {
  return Stack(
    children: [
      Container(
        padding: EdgeInsets.fromLTRB(5, 5, 5, 0),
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

// enum FileType { image, video }

Widget postsWidget(BuildContext context, NetworkingState state) {
  if (state is NetworkingLoadingFinished)
    return ListView.builder(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      itemCount: state.globalPosts.result.length,
      itemBuilder: (context, index) {
        return PostCard(state.globalPosts.result[index]);
      },
    );
  else
    return ListView.builder(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      itemCount: 3,
      itemBuilder: (context, index) {
        return PostCardLoading();
      },
    );
}

class PostCard extends StatelessWidget {
  final PostForReturn item;

  const PostCard(this.item);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(5, 5, 5, 0),
      child: Card(
        clipBehavior: Clip.antiAlias,
        child: Column(
          children: [
            ListTile(
              leading: Container(
                width: 50,
                height: 50,
                child: CachedNetworkImage(
                  imageUrl: item.user.imageUrl ?? "",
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
                    foregroundColor: Theme.of(context).textSelectionColor,
                    backgroundColor:
                        Theme.of(context).accentColor.withOpacity(0.4),
                    child: Text(item.user.fullName[0]),
                  ),
                ),
              ),
              title: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  ConstrainedBox(
                    constraints: BoxConstraints(maxWidth: 140),
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        item.user.fullName,
                        style: TextStyle(fontWeight: FontWeight.w900),
                      ),
                    ),
                  ),
                  SizedBox(
                    width: 2,
                  ),
                  ConstrainedBox(
                    constraints: BoxConstraints(maxWidth: 80),
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        '@' + item.user?.businessName ?? "",
                        style: TextStyle(fontSize: 11),
                      ),
                    ),
                  ),
                ],
              ),
              trailing: PopupMenuButton(
                icon: Icon(
                  CupertinoIcons.ellipsis,
                  size: 20,
                ),
                itemBuilder: (context) => [
                  PopupMenuItem(
                    child: Text("Follow"),
                  ),
                  PopupMenuItem(
                    child: Text("Delete"),
                  ),
                ],
              ),
              subtitle: Text(
                timeago.format(item.createdDate.toLocal()),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(15, 5, 15, 5),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(item.description,
                    textAlign: TextAlign.left,
                    style:
                        TextStyle(fontSize: 14, fontWeight: FontWeight.w100)),
              ),
            ),
            if (item.attachments.length > 0 &&
                item.attachments[0].type == FileType.image)
              Container(
                  padding: EdgeInsets.fromLTRB(15, 5, 15, 5),
                  child: GestureDetector(
                      child: Hero(
                        tag: item.referenceId,
                        child: Image.network(
                          item.attachments == null ||
                                  item.attachments.length == 0
                              ? ""
                              : item.attachments[0].thumbUrl,
                          fit: BoxFit.fitHeight,
                        ),
                      ),
                      onTap: () async {
                        await Application.router.navigateTo(
                          context,
                          Routes.imagePreview,
                          routeSettings: RouteSettings(
                            arguments: item,
                          ),
                        );
                      })),
            if (item.attachments.length > 0 &&
                item.attachments[0].type == FileType.video)
              Container(
                padding: EdgeInsets.fromLTRB(15, 10, 15, 10),
                width: 300,
                child: GestureDetector(
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        Image.network(item.attachments == null ||
                                item.attachments.length == 0
                            ? ""
                            : item.attachments[0].thumbUrl),
                        Icon(
                          CupertinoIcons.play_circle,
                          color: Theme.of(context).textSelectionColor,
                          size: 60,
                        ),
                      ],
                    ),
                    onTap: () async {
                      await Application.router.navigateTo(
                        context,
                        Routes.videoPreview,
                        routeSettings: RouteSettings(
                          arguments: item,
                        ),
                      );
                    }),
              ),
            Padding(
              padding: const EdgeInsets.only(left: 5),
              child: Row(
                children: [
                  Row(
                    children: [
                      IconButton(
                        onPressed: () {},
                        icon: Icon(
                          Icons.comment_rounded,
                          color: Theme.of(context).textSelectionColor,
                        ),
                        iconSize: 20.0,
                      ),
                      Text(item.comments.length.toString(),
                          style: TextStyle(
                            color: Theme.of(context).textSelectionColor,
                          )),
                    ],
                  ),
                  SizedBox(
                    width: 10,
                  ),
                  Row(
                    children: [
                      IconButton(
                        onPressed: () {},
                        icon: Icon(
                          CupertinoIcons.heart,
                          color: Theme.of(context).textSelectionColor,
                        ),
                        iconSize: 20.0,
                      ),
                      Text('1',
                          style: TextStyle(
                            color: Theme.of(context).textSelectionColor,
                          )),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 5,
            )
          ],
        ),
      ),
    );
  }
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

Widget marketRatioWidget(BuildContext context, NetworkingState state) {
  if (state is NetworkingLoadingFinished)
    return ConstrainedBox(
        constraints: BoxConstraints(maxHeight: 80),
        child: GridView.count(
            shrinkWrap: true,
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: 10.0, vertical: 0.0),
            crossAxisSpacing: 12.0,
            mainAxisSpacing: 12.0,
            childAspectRatio: 0.5,
            crossAxisCount: 1,
            primary: false,
            children: List.generate(
              state.brandsDailyList.length,
              (index) => RatioCard(state.brandsDailyList[index]),
            )));
  else
    return ConstrainedBox(
      constraints: BoxConstraints(maxHeight: 80),
      child: GridView.count(
          shrinkWrap: true,
          scrollDirection: Axis.horizontal,
          padding: EdgeInsets.symmetric(horizontal: 10.0, vertical: 0.0),
          crossAxisSpacing: 12.0,
          mainAxisSpacing: 12.0,
          childAspectRatio: 0.5,
          crossAxisCount: 1,
          primary: false,
          children: List.generate(
            4,
            (index) => CardLoading(),
          )),
    );
}

class RatioCard extends StatelessWidget {
  final BrandsDaily item;
  RatioCard(this.item);
  @override
  Widget build(BuildContext context) {
    double _width = MediaQuery.of(context).size.width;
    return Padding(
      padding: const EdgeInsets.only(top: 3.0, bottom: 3.0),
      child: InkWell(
        onTap: () {},
        child: Container(
          height: 70.0,
          width: _width / 2.2,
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
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: <Widget>[
                  Container(
                    width: 100,
                    alignment: Alignment.centerLeft,
                    padding: EdgeInsets.only(left: 15),
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        item.brandName,
                        textAlign: TextAlign.start,
                        style: TextStyle(
                            color: Theme.of(context).textSelectionColor,
                            fontWeight: FontWeight.w500,
                            fontSize: 20),
                      ),
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.only(left: 10),
                    child: Row(
                      children: [
                        Icon(
                          item.ratio > 0
                              ? CupertinoIcons.chevron_up
                              : CupertinoIcons.chevron_down,
                          color: item.ratio > 0
                              ? SharedColors.successColor
                              : SharedColors.failerColor,
                          size: 25,
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 2.0),
                          child: Text(
                            item.ratio.toString() + "%",
                            style: TextStyle(
                                color: item.ratio > 0
                                    ? SharedColors.successColor
                                    : SharedColors.failerColor,
                                fontWeight: FontWeight.bold,
                                fontSize: 18),
                          ),
                        ),
                      ],
                    ),
                  )
                ],
              ),
              Container(
                  padding: EdgeInsets.only(right: 10),
                  alignment: Alignment.centerRight,
                  child: Image.asset(
                      "assets/images/" + item.brandName.toLowerCase() + ".png",
                      height: 36.0)),
            ],
          ),
        ),
      ),
    );
  }
}

class CardLoading extends StatelessWidget {
  CardLoading();
  @override
  Widget build(BuildContext context) {
    double _width = MediaQuery.of(context).size.width;
    return Padding(
      padding: const EdgeInsets.only(top: 3.0, bottom: 3.0),
      child: Container(
        height: 70.0,
        width: _width / 2.2,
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
          child: Stack(
            children: <Widget>[
              Padding(
                padding: EdgeInsets.only(top: 12.0, left: 10.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Container(
                      color: Theme.of(context).hintColor,
                      height: 15.0,
                      width: 50.0,
                    ),
                    Padding(
                      padding: const EdgeInsets.only(right: 6.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Container(
                            height: 15.0,
                            width: 60.0,
                          ),
                          Container(
                            color: Theme.of(context).hintColor,
                            height: 15.0,
                            width: 50.0,
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              ),
              Align(
                alignment: Alignment.bottomCenter,
                child: Container(
                  height: 30.0,
                  child: new Sparkline(
                    data: [
                      0.0,
                      0.5,
                      0.9,
                      1.4,
                      2.2,
                      1.0,
                      3.3,
                      0.0,
                      -0.5,
                      -1.0,
                      -0.5,
                      0.0,
                      0.0
                    ],
                    lineWidth: 0.3,
                    fillMode: FillMode.below,
                    lineColor: Theme.of(context).hintColor,
                    fillGradient: new LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Theme.of(context).hintColor.withOpacity(0.2),
                        Theme.of(context).hintColor.withOpacity(0.01)
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
