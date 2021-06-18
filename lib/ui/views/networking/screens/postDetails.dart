import 'package:MobilityIntelMobileApp/models/_index.dart';
import 'package:MobilityIntelMobileApp/ui/views/networking/bloc/postDetails/postdetails_bloc.dart';
import 'package:MobilityIntelMobileApp/ui/views/networking/bloc/post_card_bloc/post_card_bloc.dart';
import 'package:MobilityIntelMobileApp/ui/views/networking/screens/widgets/commentCard.dart';
import 'package:MobilityIntelMobileApp/ui/views/networking/screens/widgets/postCard.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';

class PostDetailsScreen extends StatefulWidget {
  final PostForReturn postForReturn;

  const PostDetailsScreen({Key key, this.postForReturn}) : super(key: key);
  @override
  _PostDetailsScreenState createState() => _PostDetailsScreenState();
}

class _PostDetailsScreenState extends State<PostDetailsScreen> {
  PostDetailsBloc postDetailsBloc;
  PostCardBloc postCardBloc;
  bool postButtonActive = false;
  String currentUserId;
  ScrollController scrollController = ScrollController();
  TextEditingController _commentController = TextEditingController();

  @override
  void initState() {
    postDetailsBloc = PostDetailsBloc();
    postCardBloc = PostCardBloc();

    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
    postDetailsBloc.close();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<PostDetailsBloc>(
          create: (context) => postDetailsBloc,
        ),
        BlocProvider<PostCardBloc>(
          create: (context) => postCardBloc,
        ),
      ],
      child: _buildPage(context),
    );
  }

  _buildPage(BuildContext context) {
    return BlocConsumer<PostDetailsBloc, PostDetailsState>(
        listener: (context, state) {
          EasyLoading.dismiss();
          if (state is PostdetailsLoaded) {
            currentUserId = state.currentUserId;
          } else if (state is Error) {
            EasyLoading.showError(state.errorMessage,
                duration: Duration(seconds: 5));
          } else if (state is CommentAdding) {
            EasyLoading.show(
                status: "Loading...", maskType: EasyLoadingMaskType.black);
          } else if (state is CommentAdded) {
            _commentController.text = "";
            setState(() {
              widget.postForReturn.comments.add(state.comment);
            });
            EasyLoading.showSuccess(
                "Your Comment has been submitted successfully!",
                duration: Duration(seconds: 3));
            scrollController.animateTo(
              0.0,
              curve: Curves.easeOut,
              duration: const Duration(milliseconds: 2000),
            );
          }
        },
        builder: (context, state) => Stack(
              children: [
                Scaffold(
                  resizeToAvoidBottomInset: false,
                  appBar: AppBar(
                    leading: BackButton(),
                    brightness: Brightness.dark,
                    centerTitle: true,
                    title: Text(
                      "Post",
                      style: TextStyle(
                          color: Theme.of(context)
                              .textSelectionTheme
                              .selectionColor),
                    ),
                    iconTheme: IconThemeData(
                        color: Theme.of(context)
                            .textSelectionTheme
                            .selectionColor),
                    elevation: 0.0,
                    backgroundColor: Theme.of(context).scaffoldBackgroundColor,
                  ),
                  body: SingleChildScrollView(
                    controller: scrollController,
                    reverse: true,
                    child: Column(
                      children: [
                        PostCard(
                            widget.postForReturn, true, false, currentUserId),
                        ListView.builder(
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                          itemCount: widget.postForReturn.comments.length,
                          itemBuilder: (context, index) {
                            return CommentCard(
                                widget.postForReturn.comments[index]);
                          },
                        ),
                        SizedBox(
                          height: 60,
                        ),
                      ],
                    ),
                  ),
                ),
                Positioned(
                  bottom: MediaQuery.of(context).viewInsets.bottom,
                  left: 0.0,
                  right: 0.0,
                  child: Card(
                    elevation: 5,
                    child: Row(
                      children: [
                        Container(
                          padding: EdgeInsets.fromLTRB(15, 0, 0, 0),
                          width: MediaQuery.of(context).size.width / 1.33,
                          child: TextField(
                            controller: _commentController,
                            keyboardType: TextInputType.multiline,
                            onChanged: (text) {
                              if (text.length > 0) {
                                setState(() {
                                  postButtonActive = true;
                                });
                              } else {
                                setState(() {
                                  postButtonActive = false;
                                });
                              }
                            },
                            decoration: InputDecoration(
                              border: InputBorder.none,
                              focusedBorder: InputBorder.none,
                              enabledBorder: InputBorder.none,
                              errorBorder: InputBorder.none,
                              disabledBorder: InputBorder.none,
                              contentPadding: EdgeInsets.only(
                                  left: 15, bottom: 11, top: 11, right: 15),
                              hintText: 'Write a comment..',
                            ),
                            minLines: 1,
                            maxLines: 2,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.only(right: 5),
                          child: ElevatedButton.icon(
                            onPressed: postButtonActive
                                ? () async {
                                    postButtonActive = false;
                                    FocusScope.of(context)
                                        .requestFocus(FocusNode());
                                    final postDetailsBloc =
                                        BlocProvider.of<PostDetailsBloc>(
                                            context);
                                    CommentForAdd commentForAdd = CommentForAdd(
                                        description: _commentController.text,
                                        postReferenceId:
                                            widget.postForReturn.referenceId);
                                    postDetailsBloc.add(
                                        SaveNewCommentEvent(commentForAdd));
                                  }
                                : null,
                            icon:
                                Icon(CupertinoIcons.paperplane_fill, size: 15),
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
                            label: Text("Reply"),
                          ),
                        )
                      ],
                    ),
                  ),
                ),
              ],
            ));
  }
}
