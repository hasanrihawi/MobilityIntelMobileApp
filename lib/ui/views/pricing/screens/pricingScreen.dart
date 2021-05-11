import 'package:MobilityIntelMobileApp/constants/app_colors.dart';
import 'package:MobilityIntelMobileApp/models/brandsDaily.dart';
import 'package:MobilityIntelMobileApp/models/editionForReturn.dart';
import 'package:MobilityIntelMobileApp/models/post.dart';
import 'package:MobilityIntelMobileApp/models/response_result.dart';
import 'package:MobilityIntelMobileApp/models/userSocialSummary.dart';
import 'package:MobilityIntelMobileApp/ui/views/networking/screens/widgets/editionCard.dart';
import 'package:MobilityIntelMobileApp/ui/views/pricing/bloc/pricing_bloc.dart';
import 'package:MobilityIntelMobileApp/utils/ui/searchBar/search_bar.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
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
  ResponseResult<EditionForReturn> editions =
      ResponseResult<EditionForReturn>();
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
            editions = state.editions;
            totalItems = state.editions.totalCount;
          } else if (state is LoadMoreDataFinished) {
            editions.result.addAll(state.editions.result);
            totalItems = state.editions.totalCount;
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
              editions,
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
    ResponseResult<EditionForReturn> editions,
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
                  if (editions.result.length > 0)
                    ListView.builder(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: editions?.result?.length,
                      itemBuilder: (context, index) {
                        return EditionCard(editions.result[index]);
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

class PostCardLoading extends StatelessWidget {
  const PostCardLoading();

  @override
  Widget build(BuildContext context) {
    double _width = MediaQuery.of(context).size.width;
    return Padding(
      padding: EdgeInsets.fromLTRB(10, 10, 10, 10),
      child: Container(
        height: 120,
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
