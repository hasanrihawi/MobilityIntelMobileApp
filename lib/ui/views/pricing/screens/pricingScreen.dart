import 'package:MobilityIntelMobileApp/constants/app_colors.dart';
import 'package:MobilityIntelMobileApp/models/_index.dart';
import 'package:MobilityIntelMobileApp/models/brandsDaily.dart';
import 'package:MobilityIntelMobileApp/models/editionForReturn.dart';
import 'package:MobilityIntelMobileApp/models/response_result.dart';
import 'package:MobilityIntelMobileApp/models/userSocialSummary.dart';
import 'package:MobilityIntelMobileApp/ui/shared/widgets/editionCard/editionCard.dart';
import 'package:MobilityIntelMobileApp/ui/views/pricing/bloc/pricing_bloc.dart';
import 'package:MobilityIntelMobileApp/ui/views/pricing/screens/widgets/filterByAttributesWidget.dart';
import 'package:MobilityIntelMobileApp/utils/ui/searchBar/search_bar.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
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
  ResponseResult<Brand> brands = ResponseResult<Brand>();
  ResponseResult<Category> categories = ResponseResult<Category>();
  UserSocialSummary userInfo;
  List<BrandsDaily> brandsDailyList;
  bool loadCard = true;
  SearchBar searchBar;
  String searchKeyword;
  List<String> selectedBrands;
  List<String> selectedCategoryNames;
  List<Attribute> currentCategoriesAttributes = <Attribute>[];

  List<AttributeCriteria> attributeCriteria;

  Future loadMore() async {
    if (skip >= totalItems) return;
    setState(() {
      _isLazyLoading = true;
    });
    skip += 20;

    // widget.take += 20;
    pricingBloc.add(LoadMoreDataEvent(skip, take, selectedBrands,
        selectedCategoryNames, searchKeyword, attributeCriteria));
  }

  Future<void> pullRefresh() async {
    skip = 0;
    take = 20;
    selectedBrands = <String>[];
    selectedCategoryNames = <String>[];
    currentCategoriesAttributes = <Attribute>[];
    attributeCriteria = null;
    pricingBloc.add(LoadScreenDataEvent(skip, take, searchKeyword));
  }

  Future<void> filterEditions() async {
    setState(() {
      _isLazyLoading = true;
    });
    skip = 0;
    take = 20;
    selectedBrands = brands.result
        .where((element) => element.isSelected == true)
        .map((e) => e.name)
        .toList();
    selectedCategoryNames = categories.result
        .where((element) => element.isSelected == true)
        .map((e) => e.name)
        .toList();

    attributeCriteria = currentCategoriesAttributes
        .where((element) => element.isSelected == true)
        .map((e) => AttributeCriteria(
            attributeKey: e.name, attributeValues: e.selectedValues))
        .toList();
    pricingBloc.add(FilterDataEvent(skip, take, selectedBrands,
        selectedCategoryNames, searchKeyword, attributeCriteria));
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

  Widget postsWidget(
      BuildContext context,
      PricingState state,
      UserSocialSummary userInfo,
      PricingScreen widget,
      Future Function() loadMore,
      PricingBloc pricingBloc,
      ResponseResult<EditionForReturn> editions,
      ResponseResult<Brand> brands,
      ResponseResult<Category> categories,
      bool isLazyLoading,
      List<BrandsDaily> brandsDailyList,
      Future<void> Function() pullRefresh) {
    if (state is PricingLoadingFinished ||
        state is LoadMoreDataFinished ||
        state is LoadMoreDataLoading ||
        state is FilterDataFinished ||
        state is FilterDataLoading)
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
                    filtersWidget(context, brands, categories),
                    if (editions.result.length > 0)
                      ListView.builder(
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        itemCount: editions?.result?.length,
                        itemBuilder: (context, index) {
                          return EditionCard(
                              item: editions.result[index],
                              parent: editionCardContainer.pricing);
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

  Column filtersWidget(BuildContext context, ResponseResult<Brand> brands,
      ResponseResult<Category> categories) {
    return Column(
      children: [
        Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(10, 0, 0, 0),
                  child: Text(
                    "Filter By Brand/Category:",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        color:
                            Theme.of(context).textSelectionTheme.selectionColor,
                        fontWeight: FontWeight.w500,
                        fontSize: 11),
                  ),
                ),
              ],
            ),
            if (brands.result.length > 0)
              ConstrainedBox(
                constraints: BoxConstraints(maxHeight: 30),
                child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: brands.result.length,
                    itemBuilder: (context, index) => _buildChip(
                        brands.result[index],
                        SharedColors.textLightBlueColor.withOpacity(0.5))),
              )
            else
              ConstrainedBox(
                  constraints: BoxConstraints(maxHeight: 30),
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: 6,
                    itemBuilder: (context, index) => Container(),
                  )),
            if (categories.result.length > 0)
              ConstrainedBox(
                constraints: BoxConstraints(maxHeight: 30),
                child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: categories.result.length,
                    itemBuilder: (context, index) => _buildChip(
                        categories.result[index],
                        SharedColors.textLightBlueColor.withOpacity(0.3))),
              )
            else
              ConstrainedBox(
                  constraints: BoxConstraints(maxHeight: 30),
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: 6,
                    itemBuilder: (context, index) => Container(),
                  )),
            if (currentCategoriesAttributes.length > 0)
              ConstrainedBox(
                constraints: BoxConstraints(maxHeight: 30),
                child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: currentCategoriesAttributes.length,
                    itemBuilder: (context, index) => _buildAttributeChip(
                        currentCategoriesAttributes[index],
                        SharedColors.textLightBlueColor.withOpacity(0.3))),
              )
          ],
        ),
      ],
    );
  }

  Widget _buildChip(dynamic obj, Color color) {
    return Padding(
      padding: EdgeInsets.only(left: 5),
      child: FilterChip(
        selectedColor: Theme.of(context).accentColor.withOpacity(0.7),
        selected: obj.isSelected,
        labelPadding: EdgeInsets.all(0),
        padding: EdgeInsets.only(left: 10, right: 10),
        visualDensity: VisualDensity(horizontal: 0.0, vertical: -4),
        label: Text(
          obj.name,
          style: TextStyle(
            color: Theme.of(context).textSelectionTheme.selectionColor,
            fontSize: 12,
          ),
        ),
        onSelected: (bool value) {
          setState(() {
            obj.setIsSelected(value);
          });
          if (obj is Category) {
            currentCategoriesAttributes = categories.result
                .where((element) => element.isSelected == true)
                .expand((e) => e.attributes)
                .toList();
          }
          filterEditions();
        },
        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
        elevation: 2.0,
        shadowColor: Colors.grey[60],
      ),
    );
  }

  Widget _buildAttributeChip(Attribute attribute, Color color) {
    return Padding(
      padding: EdgeInsets.only(left: 5),
      child: InputChip(
        labelPadding: EdgeInsets.all(0),
        padding: EdgeInsets.only(left: 10, right: 10),
        visualDensity: VisualDensity(horizontal: 0.0, vertical: -4),
        selectedColor: Theme.of(context).accentColor.withOpacity(0.7),
        selected: attribute.isSelected,
        label: Text(
          attribute.currentName,
          style: TextStyle(
            color: Theme.of(context).textSelectionTheme.selectionColor,
            fontSize: 12,
          ),
        ),
        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
        elevation: 2.0,
        shadowColor: Colors.grey[60],
        onPressed: () {
          showModalBottomSheet(
              context: context,
              enableDrag: false,
              builder: (context) {
                return FilterByAttributesWidget(
                  attribute: attribute,
                );
              }).then((value) => applyFiltering(value, attribute));
        },
        // onDeleted: attribute.isSelected == true
        //     ? () {
        //         setState(() {
        //           attribute.isSelected = false;
        //         });
        //       }
        //     : null,
      ),
    );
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
            brands = state.brands;
            categories = state.categories;
            totalItems = state.editions.totalCount;
          } else if (state is LoadMoreDataFinished) {
            editions.result.addAll(state.editions.result);
            totalItems = state.editions.totalCount;
            setState(() {
              _isLazyLoading = false;
            });
          } else if (state is FilterDataFinished) {
            editions = state.editions;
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
              brands,
              categories,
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
              color: Theme.of(context).textSelectionTheme.selectionColor,
              fontSize: 30,
              fontWeight: FontWeight.w100),
        ),
      ),
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      elevation: 0,
      actions: [searchBar.getSearchAction(context)],
    );
  }

  applyFiltering(value, Attribute attribute) {
    if (value.toString() == "Filter") {
      attribute.selectedValues = attribute.values
          .where((element) => element.isSelected == true)
          .map((e) => e.value)
          .toList();
      if (attribute.selectedValues.length > 0) {
        setState(() {
          attribute.currentName =
              "${attribute.name} : ${attribute.selectedValues.length}";
          attribute.isSelected = true;
        });
      } else {
        setState(() {
          attribute.isSelected = false;
          attribute.currentName = attribute.name;
        });
      }
      filterEditions();
    } else if (value.toString() == "Clear") {
      if (attribute.selectedValues.length > 0) {
        attribute.selectedValues = <String>[];
        filterEditions();
      }
      setState(() {
        attribute.isSelected = false;
        attribute.currentName = attribute.name;
      });
    }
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
