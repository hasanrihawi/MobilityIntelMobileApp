import 'package:MobilityIntelMobileApp/models/editionForReturn.dart';
import 'package:MobilityIntelMobileApp/ui/shared/widgets/editionCard/editionCard.dart';
import 'package:MobilityIntelMobileApp/ui/views/watch_list/bloc/watch_list_bloc/watch_list_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shimmer/shimmer.dart';

class WatchListScreen extends StatefulWidget {
  @override
  _WatchListScreenState createState() => _WatchListScreenState();
}

class _WatchListScreenState extends State<WatchListScreen> {
  WatchListBloc bloc;

  bool _isLazyLoading = false;
  List<EditionForReturn> editions = <EditionForReturn>[];
  bool loadCard = true;

  @override
  void initState() {
    bloc = WatchListBloc();
    bloc.add(LoadScreenDataEvent());
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
    bloc.close();
  }

  Widget postsWidget(
      BuildContext context,
      WatchListState state,
      WatchListScreen widget,
      WatchListBloc pricingBloc,
      List<EditionForReturn> editions) {
    if (state is WatchListLoadingFinished ||
        state is LoadMoreDataFinished ||
        state is LoadMoreDataLoading)
      return ListView(
        children: [
          if (editions.length > 0)
            ListView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: editions?.length,
              itemBuilder: (context, index) {
                return EditionCard(
                    item: editions[index],
                    parent: editionCardContainer.watchList);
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
                return CardLoading();
              },
            ),
          ],
        ),
      );
  }

  Widget build(BuildContext context) {
    // timeDilation = 2.0;
    return MultiBlocProvider(
      providers: [
        BlocProvider<WatchListBloc>(
          create: (context) => bloc,
        ),
      ],
      child: BlocConsumer<WatchListBloc, WatchListState>(
        listener: (context, state) {
          if (state is WatchListLoadingFinished) {
            editions = state.editions;
          }
        },
        builder: (context, state) => Scaffold(
          appBar: buildAppBar(context),
          body: postsWidget(context, state, widget, bloc, editions),
        ),
      ),
    );
  }

  Widget buildAppBar(BuildContext context) {
    return AppBar(
      title: Center(
        child: Text(
          'Watch List',
          style: TextStyle(
              color: Theme.of(context).textSelectionColor,
              fontSize: 30,
              fontWeight: FontWeight.w100),
        ),
      ),
      leading: IconButton(
        icon: Icon(
          Icons.arrow_back,
          color: Theme.of(context).textSelectionColor,
        ),
        onPressed: () => Navigator.of(context).pop(),
      ),
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      elevation: 0,
    );
  }
}

class CardLoading extends StatelessWidget {
  const CardLoading();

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
