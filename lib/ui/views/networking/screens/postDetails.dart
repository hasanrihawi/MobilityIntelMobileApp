import 'package:MobilityIntelMobileApp/models/_index.dart';
import 'package:MobilityIntelMobileApp/ui/views/networking/bloc/postDetails/postdetails_bloc.dart';
import 'package:MobilityIntelMobileApp/ui/views/networking/bloc/post_card_bloc/post_card_bloc.dart';
import 'package:MobilityIntelMobileApp/ui/views/networking/screens/widgets/postCard.dart';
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
            appBar: AppBar(
              leading: BackButton(),
              brightness: Brightness.dark,
              centerTitle: true,
              title: Text(
                "Post Details",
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
                  PostCard(widget.postForReturn, true),
                  SizedBox(
                    height: 5,
                  )
                ],
              ),
            )));
  }
}
