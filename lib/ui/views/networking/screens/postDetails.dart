import 'package:MobilityIntelMobileApp/models/_index.dart';
import 'package:MobilityIntelMobileApp/ui/views/networking/bloc/postDetails/postdetails_bloc.dart';
import 'package:MobilityIntelMobileApp/ui/views/networking/bloc/post_card_bloc/post_card_bloc.dart';
import 'package:MobilityIntelMobileApp/ui/views/networking/screens/widgets/commentCard.dart';
import 'package:MobilityIntelMobileApp/ui/views/networking/screens/widgets/postCard.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PostDetailsScreen extends StatefulWidget {
  final PostForReturn postForReturn;

  const PostDetailsScreen({Key key, this.postForReturn}) : super(key: key);
  @override
  _PostDetailsScreenState createState() => _PostDetailsScreenState();
}

class _PostDetailsScreenState extends State<PostDetailsScreen> {
  PostDetailsBloc postDetailsBloc;
  PostCardBloc postCardBloc;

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
          // if (state is AttachmentLoaded)
          //   attachment = state.attachment;
        },
        builder: (context, state) => Scaffold(
              resizeToAvoidBottomInset: false,
              appBar: AppBar(
                leading: BackButton(),
                brightness: Brightness.dark,
                centerTitle: true,
                title: Text(
                  "Post",
                  style: TextStyle(color: Theme.of(context).textSelectionColor),
                ),
                iconTheme:
                    IconThemeData(color: Theme.of(context).textSelectionColor),
                elevation: 0.0,
                backgroundColor: Theme.of(context).scaffoldBackgroundColor,
              ),
              body: SingleChildScrollView(
                child: Column(
                  children: [
                    PostCard(widget.postForReturn, true, false, "user"),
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
                      height: 5,
                    ),
                  ],
                ),
              ),
              bottomNavigationBar: Card(
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxHeight: 60),
                  child: Row(
                    children: [
                      Container(
                        padding: EdgeInsets.fromLTRB(15, 0, 0, 0),
                        width: MediaQuery.of(context).size.width / 1.3,
                        child: TextField(
                          keyboardType: TextInputType.multiline,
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
              ),
            ));
  }
}
