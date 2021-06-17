import 'package:MobilityIntelMobileApp/config/routes/routes.dart';
import 'package:MobilityIntelMobileApp/config/routes/routes_config.dart';
import 'package:MobilityIntelMobileApp/constants/app_colors.dart';
import 'package:MobilityIntelMobileApp/constants/app_constants.dart';
import 'package:MobilityIntelMobileApp/constants/assest_path.dart';
import 'package:MobilityIntelMobileApp/models/brandsDaily.dart';
import 'package:MobilityIntelMobileApp/models/userTopics.dart';
import 'package:MobilityIntelMobileApp/ui/shared/widgets/FlatRoundedButton.dart';
import 'package:MobilityIntelMobileApp/ui/views/dashboard/bloc/dashboard_bloc.dart';
import 'package:MobilityIntelMobileApp/utils/ui/app_dialogs.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:carousel_pro/carousel_pro.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_sparkline/flutter_sparkline.dart';
import 'package:shimmer/shimmer.dart';

class DashBoard extends StatefulWidget {
  DashBoardState createState() => DashBoardState();
}

class DashBoardState extends State<DashBoard> {
  bool loadCard = true;
  DashboardBloc dashboardBloc;

  @override
  void initState() {
    dashboardBloc = DashboardBloc();
    dashboardBloc.add(LoadScreenDataEvent());
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
    dashboardBloc.close();
  }

  Widget build(BuildContext context) {
    //final ScrollController _scrollController = ScrollController();
    return BlocProvider(
      create: (context) => dashboardBloc,
      child: BlocConsumer<DashboardBloc, DashboardState>(
        listener: (context, state) {
          if (state != null) {}
        },
        builder: (context, state) => buildScaffold(context, state),
      ),
    );
  }

  Scaffold buildScaffold(BuildContext context, DashboardState state) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: <Widget>[
            ///
            /// Header image slider
            ///
            if (state is DashboardLoadingFinished)
              SizedBox(
                  height: 210.0,
                  width: double.infinity,
                  child: new Carousel(
                    boxFit: BoxFit.cover,
                    dotColor: Colors.white.withOpacity(0.8),
                    dotSize: 5.5,
                    dotSpacing: 16.0,
                    dotBgColor: Colors.transparent,
                    showIndicator: true,
                    overlayShadow: true,
                    overlayShadowColors: Theme.of(context)
                        .scaffoldBackgroundColor
                        .withOpacity(0.9),
                    overlayShadowSize: 0.25,
                    images: [
                      for (int i = 0; i < state.headerImagesUrls.length; i++)
                        CachedNetworkImage(
                          imageUrl: state.headerImagesUrls[i],
                          placeholder: (context, url) =>
                              Center(child: CircularProgressIndicator()),
                        )
                    ],
                  ))
            else
              SizedBox(
                  height: 210.0,
                  width: double.infinity,
                  child: new Carousel(
                    boxFit: BoxFit.cover,
                    dotColor: Colors.white.withOpacity(0.8),
                    dotSize: 5.5,
                    dotSpacing: 16.0,
                    dotBgColor: Colors.transparent,
                    showIndicator: true,
                    overlayShadow: true,
                    overlayShadowColors: Theme.of(context)
                        .scaffoldBackgroundColor
                        .withOpacity(0.9),
                    overlayShadowSize: 0.25,
                    images: [
                      AssetImage(AssetPath.banner4),
                    ],
                  )),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.only(left: 10, right: 5),
                      height: 35,
                      alignment: Alignment.center,
                      child: Text(
                        "Market Ratio",
                        style: TextStyle(fontSize: 18),
                      ),
                    ),
                    InkWell(
                      onTap: () {
                        showInfo(context, AppConstants.marketRationInfoMessage);
                      },
                      child: Icon(
                        CupertinoIcons.info_circle_fill,
                        color: SharedColors.successColor,
                        size: 25,
                      ),
                    )
                  ],
                ),
              ],
            ),

            marketRationWidget(context, state),

            Container(
              padding: EdgeInsets.only(
                  top: 20,
                  bottom: 10,
                  left: MediaQuery.of(context).size.width / 8,
                  right: MediaQuery.of(context).size.width / 8),
              child: Text(
                "Want to find price information for any product?",
                textAlign: TextAlign.center,
                style: TextStyle(
                    color: Theme.of(context).textSelectionTheme.selectionColor,
                    fontWeight: FontWeight.w500,
                    fontSize: 18),
              ),
            ),
            flatRoundedButton(
                "Get Started",
                Theme.of(context).canvasColor,
                SharedColors.textLightBlueColor,
                111,
                28,
                14,
                () => {
                      Application.router.navigateTo(context, Routes.networking)
                    }),

            userTopicsWidget(context, state),

            SizedBox(
              height: 10,
            )
          ],
        ),
      ),
    );
  }
}

///
///
/// Calling ImageLoaded animation for set a grid layout
///
///
Widget marketRationWidget(BuildContext context, DashboardState state) {
  if (state is DashboardLoadingFinished) if (state.brandsDailyList.length > 0)
    return ConstrainedBox(
        constraints: BoxConstraints(maxHeight: 230),
        child: GridView.count(
            shrinkWrap: true,
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: 10.0, vertical: 0.0),
            crossAxisSpacing: 12.0,
            mainAxisSpacing: 12.0,
            childAspectRatio: 0.58,
            crossAxisCount: 2,
            primary: false,
            children: List.generate(
              state.brandsDailyList.length,
              (index) => RatioCard(state.brandsDailyList[index]),
            )));
  else
    return Stack(
      children: [
        GridView.count(
            shrinkWrap: true,
            padding: EdgeInsets.symmetric(horizontal: 10.0, vertical: 0.0),
            crossAxisSpacing: 12.0,
            mainAxisSpacing: 12.0,
            childAspectRatio: 1.745,
            crossAxisCount: 2,
            primary: false,
            children: List.generate(
              4,
              (index) => CardLoading(),
            )),
        Positioned.fill(
          child: Align(
              alignment: Alignment.center,
              child: Text(
                "Oops, no data to display currently!",
                style: TextStyle(fontSize: 18),
              )),
        ),
      ],
    );
  else
    return GridView.count(
        shrinkWrap: true,
        padding: EdgeInsets.symmetric(horizontal: 10.0, vertical: 0.0),
        crossAxisSpacing: 12.0,
        mainAxisSpacing: 12.0,
        childAspectRatio: 1.745,
        crossAxisCount: 2,
        primary: false,
        children: List.generate(
          4,
          (index) => CardLoading(),
        ));
}

Column userTopicsWidget(BuildContext context, DashboardState state) {
  return Column(
    children: [
      Container(
        padding: EdgeInsets.only(
            top: 0,
            bottom: 10,
            left: MediaQuery.of(context).size.width / 35,
            right: MediaQuery.of(context).size.width / 35),
        child: Container(
          color: Theme.of(context).canvasColor,
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(10, 0, 0, 0),
                    child: Text(
                      "Your Preferred Topics To Listen on:",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          color: Theme.of(context)
                              .textSelectionTheme
                              .selectionColor,
                          fontWeight: FontWeight.w500,
                          fontSize: 11),
                    ),
                  ),
                  // PopupMenuButton<int>(
                  //   icon: Icon(
                  //     CupertinoIcons.ellipsis,
                  //     size: 20,
                  //   ),
                  //   itemBuilder: (context) => [
                  //     PopupMenuItem(
                  //       value: 1,
                  //       child: Text("Customize"),
                  //     ),
                  //   ],
                  // ),
                ],
              ),
              if (state is DashboardLoadingFinished)
                ConstrainedBox(
                  constraints: BoxConstraints(maxHeight: 160),
                  child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: state.userTopicsList.length,
                      itemBuilder: (context, index) =>
                          CircularInfoCard(state.userTopicsList[index])),
                )
              else
                ConstrainedBox(
                    constraints: BoxConstraints(maxHeight: 160),
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: 6,
                      itemBuilder: (context, index) =>
                          CircularInfoCardLoading(),
                    ))
            ],
          ),
        ),
      ),
    ],
  );
}

class CircularInfoCardLoading extends StatelessWidget {
  CircularInfoCardLoading();
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(top: 5),
      width: 100,
      child: Shimmer.fromColors(
        baseColor: Color(0xFF3B4659),
        highlightColor: Color(0xFF606B78),
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.only(left: 12.0),
              width: 85,
              height: 85,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Theme.of(context).hintColor,
              ),
            ),
            SizedBox(
              height: 10,
            ),
            Container(
              color: Theme.of(context).hintColor,
              height: 20.0,
              width: 85.0,
            ),
          ],
        ),
      ),
    );
  }
}

class CircularInfoCard extends StatelessWidget {
  final UserTopics item;
  CircularInfoCard(this.item);
  @override
  Widget build(BuildContext context) {
    // double _width = MediaQuery.of(context).size.width;
    return Container(
      padding: EdgeInsets.only(top: 5),
      width: 100,
      child: InkWell(
        onTap: () {
          Application.router.navigateTo(
              context,
              Routes.hashTag
                  .replaceFirst(":tagName", item.name.replaceAll(" ", "_")));
        },
        child: Column(
          children: [
            Center(
              child: Container(
                height: 85.0,
                width: 85.0,
                decoration: BoxDecoration(
                    color: Theme.of(context).scaffoldBackgroundColor,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                          color: Theme.of(context)
                              .scaffoldBackgroundColor
                              .withOpacity(0.15),
                          blurRadius: 1.0,
                          spreadRadius: 1.0,
                          offset: Offset(0.1, 1.0))
                    ]),
                child: Column(
                  children: [
                    Container(
                      child: Text(
                        item.newTopicsCount.toString(),
                        style: TextStyle(
                            color: SharedColors.successColor,
                            fontWeight: FontWeight.w900,
                            fontSize: 30),
                      ),
                    ),
                    Container(
                      width: 70,
                      child: Text(
                        "New Discussion",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                            color: Theme.of(context)
                                .textSelectionTheme
                                .selectionColor,
                            fontWeight: FontWeight.w500,
                            fontSize: 10),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(
              height: 10,
            ),
            Flexible(
              child: Text(
                item.name,
                textAlign: TextAlign.center,
                style: TextStyle(
                    color: Theme.of(context).textSelectionTheme.selectionColor,
                    fontWeight: FontWeight.w500,
                    fontSize: 14),
              ),
            ),
          ],
        ),
      ),
    );
  }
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
                    alignment: Alignment.centerLeft,
                    width: 120,
                    padding: EdgeInsets.only(left: 15),
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        item.brandName,
                        textAlign: TextAlign.start,
                        style: TextStyle(
                            color: Theme.of(context)
                                .textSelectionTheme
                                .selectionColor,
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
                          size: 32,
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
                                fontSize: 22),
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
                      height: 40.0)),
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
                padding: const EdgeInsets.only(top: 12.0, left: 10.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Container(
                      color: Theme.of(context).hintColor,
                      height: 20.0,
                      width: 70.0,
                    ),
                    Padding(
                      padding: const EdgeInsets.only(right: 6.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Container(
                            height: 17.0,
                            width: 70.0,
                          ),
                          Container(
                            color: Theme.of(context).hintColor,
                            height: 17.0,
                            width: 70.0,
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
