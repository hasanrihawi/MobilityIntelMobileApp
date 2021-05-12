import 'package:MobilityIntelMobileApp/models/_index.dart';
import 'package:MobilityIntelMobileApp/ui/views/networking/bloc/hash_tag_bloc/hash_tag_bloc.dart';
import 'package:MobilityIntelMobileApp/ui/views/networking/bloc/post_card_bloc/post_card_bloc.dart';
import 'package:MobilityIntelMobileApp/ui/views/networking/screens/widgets/hashTagSummaryCard.dart';
import 'package:MobilityIntelMobileApp/ui/views/networking/screens/widgets/postCard.dart';
import 'package:MobilityIntelMobileApp/utils/services/user_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:lazy_load_scrollview/lazy_load_scrollview.dart';
import 'package:shimmer/shimmer.dart';

import 'widgets/hashTagSummaryLoading.dart';

class HashTag extends StatefulWidget {
  final String tagName;
  const HashTag(this.tagName);

  @override
  _HashTagState createState() => _HashTagState();
}

class _HashTagState extends State<HashTag> {
  HashTagSummary headerModel;
  HashTagBloc bloc;

  int skip;
  int take;
  int totalItems;
  bool _isLazyLoading = false;
  ResponseResult<PostForReturn> globalPosts = ResponseResult<PostForReturn>();
  bool loadCard = true;
  PostCardBloc postCardBloc;
  String userReferenceId;
  Future loadMore() async {
    if (skip >= totalItems) return;
    setState(() {
      _isLazyLoading = true;
    });
    skip += 20;
    // widget.take += 20;
    bloc.add(LoadMoreDataEvent(skip, take));
  }

  Future<void> pullRefresh() async {
    skip = 0;
    take = 20;
    bloc.add(HashTagLoad(widget.tagName));
  }

  @override
  void initState() {
    bloc = HashTagBloc(widget.tagName);
    headerModel = HashTagSummary();
    postCardBloc = PostCardBloc();
    skip = 0;
    take = 20;
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<HashTagBloc>(
          create: (context) => bloc,
        ),
        BlocProvider<PostCardBloc>(
          create: (context) => postCardBloc,
        ),
      ],
      child: BlocProvider(
        create: (context) => bloc,
        child: BlocConsumer<HashTagBloc, HashTagState>(
          listener: (context, state) {
            EasyLoading.dismiss();
            if (state is HashTagSummaryLoaded) {
              userReferenceId = state.userReferenceId;
              headerModel = state.result;
              globalPosts = state.globalPosts;
              totalItems = state.globalPosts.totalCount;
            } else if (state is HashTagError) {
              EasyLoading.showError(state.errorMessage,
                  duration: Duration(seconds: 5));
            } else if (state is FollowingHashTag) {
              headerModel.isFollowing = true;
              headerModel.interestedCount += 1;
            } else if (state is UnfollowingHashTag) {
              headerModel.isFollowing = false;
              headerModel.interestedCount -= 1;
            } else if (state is LoadMoreDataFinished) {
              globalPosts.result.addAll(state.globalPosts.result);
              totalItems = state.globalPosts.totalCount;
              setState(() {
                _isLazyLoading = false;
              });
            }
          },
          builder: (context, state) {
            return _buildScaffold(context, state);
          },
        ),
      ),
    );
  }

  Widget _buildScaffold(BuildContext context, HashTagState state) {
    return Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        body: _buildPostList(context, state, globalPosts));
  }

  Widget _header(BuildContext context, HashTagState state) {
    if (state is HashTagInitial || state is HashTagLoading) {
      return HashTagSummaryCard(
        model: HashTagSummary(
            editionCount: 0,
            name: widget.tagName,
            interestedCount: 0,
            isFollowing: false),
        isLoading: true,
      );
    } else
      return HashTagSummaryCard(
        model: headerModel,
        isLoading: false,
      );
  }

  Widget _buildPostList(BuildContext context, HashTagState state,
      ResponseResult<PostForReturn> globalPosts) {
    if (state is HashTagSummaryLoaded ||
        state is LoadMoreDataFinished ||
        state is FollowingHashTag ||
        state is UnfollowingHashTag ||
        state is LoadMoreDataLoading)
      return Stack(
        children: [
          LazyLoadScrollView(
            isLoading: _isLazyLoading,
            onEndOfPage: () => loadMore(),
            child: Scrollbar(
              child: RefreshIndicator(
                onRefresh: pullRefresh,
                child: ListView(
                  children: [
                    _header(context, state),
                    ListView.builder(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: globalPosts?.result?.length,
                      itemBuilder: (context, index) {
                        return PostCard(globalPosts.result[index], true, true,
                            userReferenceId);
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
          if (_isLazyLoading)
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
            _header(context, state),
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
