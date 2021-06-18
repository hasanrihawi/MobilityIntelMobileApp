import 'package:MobilityIntelMobileApp/constants/app_colors.dart';
import 'package:MobilityIntelMobileApp/models/brandsDaily.dart';
import 'package:MobilityIntelMobileApp/models/post.dart';
import 'package:MobilityIntelMobileApp/models/response_result.dart';
import 'package:MobilityIntelMobileApp/models/userSocialSummary.dart';
import 'package:MobilityIntelMobileApp/ui/views/networking/bloc/networking_bloc.dart';
import 'package:MobilityIntelMobileApp/ui/views/networking/bloc/profile_bloc/profile_bloc.dart';
import 'package:MobilityIntelMobileApp/ui/views/networking/screens/widgets/NewPostBox.dart';
import 'package:MobilityIntelMobileApp/ui/views/networking/bloc/post_card_bloc/post_card_bloc.dart';
import 'package:MobilityIntelMobileApp/ui/views/networking/screens/widgets/postCard.dart';
import 'package:MobilityIntelMobileApp/utils/ui/searchBar/search_bar.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_sparkline/flutter_sparkline.dart';
import 'package:lazy_load_scrollview/lazy_load_scrollview.dart';
import 'package:shimmer/shimmer.dart';

class Networking extends StatefulWidget {
  NetworkingWidgetState createState() => NetworkingWidgetState();
}

class NetworkingWidgetState extends State<Networking> {
  NetworkingBloc networkingBloc;
  int skip;
  int take;
  int totalItems;
  bool _isLazyLoading = false;
  ResponseResult<PostForReturn> globalPosts = ResponseResult<PostForReturn>();
  UserSocialSummary userInfo;

  List<BrandsDaily> brandsDailyList;

  bool loadCard = true;
  PostCardBloc postCardBloc;
  SearchBar searchBar;
  String searchKeyword;
  Future loadMore() async {
    if (skip >= totalItems) return;
    setState(() {
      _isLazyLoading = true;
    });
    skip += 20;
    // widget.take += 20;
    networkingBloc.add(LoadMoreDataEvent(skip, take, searchKeyword));
  }

  Future<void> pullRefresh() async {
    skip = 0;
    take = 20;
    networkingBloc.add(LoadScreenDataEvent(skip, take, searchKeyword));
  }

  @override
  void initState() {
    networkingBloc = NetworkingBloc();
    postCardBloc = PostCardBloc();
    skip = 0;
    take = 20;
    networkingBloc.add(LoadScreenDataEvent(skip, take, searchKeyword));
    searchBar = new SearchBar(
        setState: setState,
        hintText: 'Find Post ...',
        showClearButton: true,
        closeOnSubmit: false,
        onSubmitted: (keyword) {
          searchKeyword = keyword;
          skip = 0;
          take = 20;
          networkingBloc.add(LoadScreenDataEvent(skip, take, searchKeyword));
        },
        onClosed: () {
          if (searchKeyword == null) return;
          searchKeyword = null;
          skip = 0;
          take = 20;
          networkingBloc.add(LoadScreenDataEvent(skip, take, searchKeyword));
        },
        onCleared: () {
          searchKeyword = "";
        },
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
    return MultiBlocProvider(
      providers: [
        BlocProvider<NetworkingBloc>(
          create: (context) => networkingBloc,
        ),
        BlocProvider<PostCardBloc>(
          create: (context) => postCardBloc,
        ),
      ],
      child: BlocConsumer<NetworkingBloc, NetworkingState>(
        listener: (context, state) {
          if (state is NetworkingLoadingFinished) {
            userInfo = state.userInfo;
            globalPosts = state.globalPosts;
            brandsDailyList = state.brandsDailyList;
            totalItems = state.globalPosts.totalCount;
          } else if (state is LoadMoreDataFinished) {
            globalPosts.result.addAll(state.globalPosts.result);
            totalItems = state.globalPosts.totalCount;
            setState(() {
              _isLazyLoading = false;
            });
          }
        },
        builder: (context, state) => Scaffold(
          appBar: searchBar.build(context),
          body: postsWidget(
              context,
              state,
              userInfo,
              widget,
              loadMore,
              networkingBloc,
              globalPosts,
              _isLazyLoading,
              brandsDailyList,
              pullRefresh),
        ),
      ),
    );
  }

  Widget buildAppBar(BuildContext context) {
    return AppBar(
      title: Center(
        child: Text(
          'Networking',
          style: TextStyle(
            color: Theme.of(context).textSelectionTheme.selectionColor,
          ),
        ),
      ),
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      elevation: 0,
      actions: [searchBar.getSearchAction(context)],
    );
  }
}

Widget postsWidget(
    BuildContext context,
    NetworkingState state,
    UserSocialSummary userInfo,
    Networking widget,
    Future Function() loadMore,
    NetworkingBloc networkingBloc,
    ResponseResult<PostForReturn> globalPosts,
    bool isLazyLoading,
    List<BrandsDaily> brandsDailyList,
    Future<void> Function() pullRefresh) {
  if (state is NetworkingLoadingFinished ||
      state is LoadMoreDataFinished ||
      state is LoadMoreDataLoading)
    return Stack(
      children: [
        LazyLoadScrollView(
          isLoading: isLazyLoading,
          onEndOfPage: () => loadMore(),
          child: Scrollbar(
            child: RefreshIndicator(
              onRefresh: pullRefresh,
              child: ListView(
                children: [
                  marketRatioWidget(context, state, brandsDailyList),
                  NewPostBox(userInfo, networkingBloc, ProfileBloc()),
                  if (globalPosts.result.length > 0)
                    ListView.builder(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: globalPosts?.result?.length,
                      itemBuilder: (context, index) {
                        return PostCard(globalPosts.result[index], true, true,
                            userInfo.user.referenceId);
                      },
                    )
                  else
                    Padding(
                      padding: EdgeInsets.only(top: 30),
                      child: Align(
                          alignment: Alignment.center,
                          child: Text(
                            "Oops, no data to display currently!",
                            style: TextStyle(fontSize: 18),
                          )),
                    ),
                ],
              ),
            ),
          ),
        ),
        if (isLazyLoading)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Align(
                alignment: Alignment.bottomCenter,
                child: CircularProgressIndicator()),
          )
      ],
    );
  else
    return Scrollbar(
      child: ListView(
        children: [
          marketRatioWidget(context, state, brandsDailyList),
          NewPostBox(userInfo, networkingBloc, ProfileBloc()),
          ListView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemCount: 5,
            itemBuilder: (context, index) {
              return PostCardLoading();
            },
          ),
        ],
      ),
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

Widget marketRatioWidget(BuildContext context, NetworkingState state,
    List<BrandsDaily> brandsDailyList) {
  if (state is NetworkingLoadingFinished ||
      state is LoadMoreDataFinished ||
      state is LoadMoreDataLoading) if (brandsDailyList !=
          null &&
      brandsDailyList.length > 0)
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
              brandsDailyList?.length,
              (index) => RatioCard(brandsDailyList[index]),
            )));
  else
    return Stack(
      children: [
        ConstrainedBox(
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
        ),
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
