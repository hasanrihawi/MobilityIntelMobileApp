import 'package:MobilityIntelMobileApp/models/brandsDaily.dart';
import 'package:MobilityIntelMobileApp/models/post.dart';
import 'package:MobilityIntelMobileApp/models/response_result.dart';
import 'package:MobilityIntelMobileApp/models/userSocialSummary.dart';
import 'package:MobilityIntelMobileApp/ui/views/pricing/bloc/pricing_bloc.dart';
import 'package:MobilityIntelMobileApp/utils/ui/searchBar/search_bar.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:flutter_sparkline/flutter_sparkline.dart';
import 'package:lazy_load_scrollview/lazy_load_scrollview.dart';
import 'package:shimmer/shimmer.dart';

class PricingScreen extends StatefulWidget {
  PricingScreenState createState() => PricingScreenState();
}

class PricingScreenState extends State<PricingScreen> {
  PricingBloc pricingBloc;
  int skip;
  int take;
  int totalItems;
  bool _isLazyLoading = false;
  ResponseResult<PostForReturn> globalPosts = ResponseResult<PostForReturn>();
  UserSocialSummary userInfo;

  List<BrandsDaily> brandsDailyList;

  bool loadCard = true;
  SearchBar searchBar;
  String searchKeyword;
  Future loadMore() async {
    if (skip >= totalItems) return;
    setState(() {
      _isLazyLoading = true;
    });
    skip += 20;
    // widget.take += 20;
    pricingBloc.add(LoadMoreDataEvent(skip, take, searchKeyword));
  }

  Future<void> pullRefresh() async {
    skip = 0;
    take = 20;
    pricingBloc.add(LoadScreenDataEvent(skip, take, searchKeyword));
  }

  @override
  void initState() {
    pricingBloc = PricingBloc();
    skip = 0;
    take = 20;
    pricingBloc.add(LoadScreenDataEvent(skip, take, searchKeyword));
    searchBar = new SearchBar(
        setState: setState,
        hintText: 'Find Product ...',
        showClearButton: true,
        closeOnSubmit: false,
        onSubmitted: (keyword) {
          searchKeyword = keyword;
          skip = 0;
          take = 20;
          pricingBloc.add(LoadScreenDataEvent(skip, take, searchKeyword));
        },
        onClosed: () {
          if (searchKeyword == null) return;
          searchKeyword = null;
          skip = 0;
          take = 20;
          pricingBloc.add(LoadScreenDataEvent(skip, take, searchKeyword));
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
    pricingBloc.close();
  }

  Widget build(BuildContext context) {
    // timeDilation = 2.0;
    return MultiBlocProvider(
      providers: [
        BlocProvider<PricingBloc>(
          create: (context) => pricingBloc,
        ),
      ],
      child: BlocConsumer<PricingBloc, PricingState>(
        listener: (context, state) {
          if (state is PricingLoadingFinished) {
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
              pricingBloc,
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
          'Pricing',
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

Widget postsWidget(
    BuildContext context,
    PricingState state,
    UserSocialSummary userInfo,
    PricingScreen widget,
    Future Function() loadMore,
    PricingBloc pricingBloc,
    ResponseResult<PostForReturn> globalPosts,
    bool isLazyLoading,
    List<BrandsDaily> brandsDailyList,
    Future<void> Function() pullRefresh) {
  if (state is PricingLoadingFinished ||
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
                  if (globalPosts.result.length > 0)
                    ListView.builder(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: globalPosts?.result?.length,
                      itemBuilder: (context, index) {
                        return Slidable(
                          actionPane: SlidableDrawerActionPane(),
                          actionExtentRatio: 0.25,
                          child: Container(
                            padding: EdgeInsets.fromLTRB(10, 5, 10, 5),
                            child: ListTile(
                              tileColor: Theme.of(context).cardColor,
                              title: Text('Iphone 6'),
                              trailing: Column(
                                children: [
                                  Text('\$' + "512"),
                                ],
                              ),
                              subtitle: Container(
                                padding: EdgeInsets.fromLTRB(0, 10, 50, 15),
                                child: Wrap(
                                  spacing: 5,
                                  runAlignment: WrapAlignment.start,
                                  runSpacing: 5,
                                  crossAxisAlignment: WrapCrossAlignment.start,
                                  children: <Widget>[
                                    _buildChip(
                                        'Capacity: 64GB',
                                        Theme.of(context)
                                            .accentColor
                                            .withOpacity(0.5)),
                                    _buildChip(
                                        'CPU Generation: 1st',
                                        Theme.of(context)
                                            .accentColor
                                            .withOpacity(0.5)),
                                    _buildChip(
                                        'Graphic Memory: 256MB',
                                        Theme.of(context)
                                            .accentColor
                                            .withOpacity(0.5)),
                                    _buildChip(
                                        'Memory: 8GB',
                                        Theme.of(context)
                                            .accentColor
                                            .withOpacity(0.5)),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          secondaryActions: <Widget>[
                            Container(
                              padding: EdgeInsets.fromLTRB(5, 5, 5, 5),
                              child: IconSlideAction(
                                caption: 'More',
                                color: Theme.of(context)
                                    .backgroundColor
                                    .withOpacity(0.3),
                                icon: Icons.more_horiz,
                                onTap: () => {},
                              ),
                            ),
                            Container(
                              padding: EdgeInsets.fromLTRB(5, 5, 5, 5),
                              child: IconSlideAction(
                                caption: 'Delete',
                                color: Theme.of(context)
                                    .backgroundColor
                                    .withOpacity(0.3),
                                icon: Icons.delete,
                                onTap: () => {},
                              ),
                            ),
                          ],
                        );
                      },
                    )
                  else
                    Padding(
                      padding: EdgeInsets.only(top: 30),
                      child: Align(
                          alignment: Alignment.center,
                          child: Text(
                            "ops, no data to display currently!",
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

Widget _buildChip(String label, Color color) {
  return Chip(
    labelPadding: EdgeInsets.all(0),
    visualDensity: VisualDensity(horizontal: 0.0, vertical: -4),
    label: Text(
      label,
      style: TextStyle(
        color: Colors.white,
        fontSize: 11,
      ),
    ),
    backgroundColor: color,
    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
    elevation: 2.0,
    shadowColor: Colors.grey[60],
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
