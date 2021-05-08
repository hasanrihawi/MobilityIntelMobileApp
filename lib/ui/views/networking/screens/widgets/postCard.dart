import 'package:MobilityIntelMobileApp/config/routes/routes.dart';
import 'package:MobilityIntelMobileApp/config/routes/routes_config.dart';
import 'package:MobilityIntelMobileApp/models/_index.dart';
import 'package:MobilityIntelMobileApp/ui/views/networking/bloc/post_card_bloc/post_card_bloc.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'package:url_launcher/url_launcher.dart';

class PostCard extends StatefulWidget {
  final PostForReturn item;
  final bool isNavigationEnabled;
  final bool isCommentsNavigationEnabled;

  final String userReferenceId;
  const PostCard(this.item, this.isNavigationEnabled,
      this.isCommentsNavigationEnabled, this.userReferenceId);

  @override
  _PostCardState createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {
  bool loading = false;
  bool isDeleted = false;
  bool isDeleting = false;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<PostCardBloc, PostCardState>(
        listener: (context, state) {
          loading = false;

          if (state is PostCardLiked) {
            if (state.referenceId != widget.item.referenceId) return;

            widget.item.currentUserReaction = CurrentUserReaction(
                createdDate: DateTime.now(),
                reactionType: "Like",
                referenceId: "");

            widget.item.reactionLikeCount += 1;
          } else if (state is PostCardUnliked) {
            if (state.referenceId != widget.item.referenceId) return;

            widget.item.currentUserReaction = null;
            widget.item.reactionLikeCount -= 1;
          } else if (state is PostCardLoading) {
            if (state.referenceId != widget.item.referenceId) return;

            loading = true;
          } else if (state is PostCardDeleting) {
            if (state.referenceId != widget.item.referenceId) return;

            isDeleting = true;
          } else if (state is PostCardDeleted) {
            if (state.referenceId != widget.item.referenceId) return;

            isDeleted = true;
          }
        },
        builder: (context, state) => _buildBody(context));
  }

  Container _buildBody(BuildContext context) {
    if (isDeleted) {
      return Container();
    } else {
      return Container(
          padding: EdgeInsets.fromLTRB(5, 5, 5, 0),
          child: Card(
            clipBehavior: Clip.antiAlias,
            color: Theme.of(context).cardColor,
            child: Column(children: [
              ListTile(
                leading: Container(
                  width: 50,
                  height: 50,
                  child: GestureDetector(
                    child: CachedNetworkImage(
                      imageUrl: widget.item.user.imageUrl ?? "",
                      imageBuilder: (context, imageProvider) => Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          image: DecorationImage(
                            image: imageProvider,
                            fit: BoxFit.fill,
                          ),
                        ),
                      ),
                      placeholder: (context, url) =>
                          CircularProgressIndicator(),
                      errorWidget: (context, url, error) => CircleAvatar(
                        foregroundColor: Theme.of(context).textSelectionColor,
                        backgroundColor:
                            Theme.of(context).accentColor.withOpacity(0.4),
                        child: Text(
                          widget.item.user.fullName[0],
                          style: TextStyle(fontSize: 25),
                        ),
                      ),
                    ),
                    onTap: () async {
                      if (!widget.isNavigationEnabled) return;
                      await Application.router.navigateTo(
                        context,
                        Routes.networkingProfile,
                        routeSettings: RouteSettings(
                          arguments: widget.item.user.referenceId,
                        ),
                      );
                    },
                  ),
                ),
                title: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    GestureDetector(
                      child: ConstrainedBox(
                        constraints: BoxConstraints(maxWidth: 140),
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Text(
                            widget.item.user.fullName,
                            style: TextStyle(fontWeight: FontWeight.w900),
                          ),
                        ),
                      ),
                      onTap: () async {
                        if (!widget.isNavigationEnabled) return;
                        await Application.router.navigateTo(
                          context,
                          Routes.networkingProfile,
                          routeSettings: RouteSettings(
                            arguments: widget.item.user.referenceId,
                          ),
                        );
                      },
                    ),
                    SizedBox(
                      width: 2,
                    ),
                    GestureDetector(
                      child: ConstrainedBox(
                        constraints: BoxConstraints(maxWidth: 80),
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Text(
                            '@' + widget.item.user?.businessName ?? "",
                            style: TextStyle(fontSize: 11),
                          ),
                        ),
                      ),
                      onTap: () async {
                        // if (!widget.isNavigationEnabled) return;
                        var businessName = widget.item.user?.businessName ?? "";
                        if (businessName == null || businessName.isEmpty)
                          return;

                        Application.router.navigateTo(
                            context,
                            Routes.businessProfile
                                .replaceFirst(":name", businessName));
                      },
                    ),
                  ],
                ),
                trailing: _trailingBuild(context),
                subtitle: Text(
                  timeago.format(widget.item.createdDate.toLocal()),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(15, 5, 15, 5),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text.rich(
                    TextSpan(
                        text: '',
                        children: widget.item.description.split(' ').map((w) {
                          if (w.trim().startsWith('@') && w.length > 1) {
                            return TextSpan(
                              text: ' ' + w,
                              style: TextStyle(
                                  color: Colors.blue,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w100),
                              recognizer: new TapGestureRecognizer()
                                ..onTap = () async {
                                  if (!widget.isNavigationEnabled) return;
                                  var mention = w
                                      .replaceAll("@", "")
                                      .replaceAll("_", " ");
                                  var userReferneceId =
                                      widget.item.getRefrenceIdByName(mention);
                                  if (userReferneceId.isNotEmpty)
                                    await Application.router.navigateTo(
                                      context,
                                      Routes.networkingProfile,
                                      routeSettings: RouteSettings(
                                        arguments: userReferneceId,
                                      ),
                                    );
                                },
                            );
                          } else if (w.trim().startsWith('#') && w.length > 1) {
                            return TextSpan(
                              text: ' ' + w,
                              style: TextStyle(
                                  color: Colors.blue,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w100),
                              recognizer: new TapGestureRecognizer()
                                ..onTap = () async {
                                  //  if (!widget.isNavigationEnabled) return;
                                  await Application.router.navigateTo(
                                      context,
                                      Routes.hashTag.replaceFirst(
                                          ":tagName", w.replaceAll("#", "")));
                                },
                            );
                          } else if (w.trim().startsWith('https://') &&
                              w.length > 1) {
                            return TextSpan(
                                text: ' ' + w,
                                style: TextStyle(
                                    color: Colors.blue,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w100),
                                recognizer: new TapGestureRecognizer()
                                  ..onTap = () async {
                                    if (await canLaunch(w)) {
                                      await launch(
                                        w,
                                        forceSafariVC: true,
                                      );
                                    }
                                  });
                          } else
                            return TextSpan(
                                text: ' ' + w,
                                style: TextStyle(
                                    fontSize: 14, fontWeight: FontWeight.w100));
                        }).toList()),
                  ),
                ),
              ),
              if (widget.item.attachments.length > 0 &&
                  widget.item.attachments[0].type == FileType.image)
                Container(
                    padding: EdgeInsets.fromLTRB(15, 5, 15, 5),
                    child: GestureDetector(
                        child: Hero(
                          tag: widget.item.referenceId,
                          child: Image.network(
                            widget.item.attachments == null ||
                                    widget.item.attachments.length == 0
                                ? ""
                                : widget.item.attachments[0].thumbUrl,
                            fit: BoxFit.fitHeight,
                          ),
                        ),
                        onTap: () async {
                          await Application.router.navigateTo(
                            context,
                            Routes.imagePreview,
                            routeSettings: RouteSettings(
                              arguments: widget.item,
                            ),
                          );
                        })),
              if (widget.item.attachments.length > 0 &&
                  widget.item.attachments[0].type == FileType.video)
                Container(
                  padding: EdgeInsets.fromLTRB(15, 10, 15, 10),
                  width: 300,
                  child: GestureDetector(
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          Image.network(widget.item.attachments == null ||
                                  widget.item.attachments.length == 0
                              ? ""
                              : widget.item.attachments[0].thumbUrl),
                          Icon(
                            CupertinoIcons.play_circle,
                            color: Theme.of(context).textSelectionColor,
                            size: 60,
                          ),
                        ],
                      ),
                      onTap: () async {
                        await Application.router.navigateTo(
                          context,
                          Routes.videoPreview,
                          routeSettings: RouteSettings(
                            arguments: widget.item,
                          ),
                        );
                      }),
                ),
              Padding(
                padding: const EdgeInsets.only(left: 5),
                child: Row(
                  children: [
                    Row(
                      children: [
                        IconButton(
                          onPressed: () {
                            _displayCommentsPressed(context, widget.item);
                          },
                          icon: Icon(
                            Icons.comment_rounded,
                            color: Theme.of(context).textSelectionColor,
                          ),
                          iconSize: 20.0,
                        ),
                        Text(widget.item.comments.length.toString(),
                            style: TextStyle(
                              color: Theme.of(context).textSelectionColor,
                            )),
                      ],
                    ),
                    SizedBox(
                      height: 5,
                    ),
                    Row(
                      children: [
                        IconButton(
                          onPressed: () {
                            _heartPressed(context);
                          },
                          icon: Icon(
                            _icon(),
                            color: Theme.of(context).textSelectionColor,
                          ),
                          iconSize: 20.0,
                        ),
                        Text(widget.item.reactionLikeCount.toString(),
                            style: TextStyle(
                              color: Theme.of(context).textSelectionColor,
                            )),
                      ],
                    ),
                  ],
                ),
              ),
            ]),
          ));
    }
  }

  _heartPressed(BuildContext context) {
    final bloc = BlocProvider.of<PostCardBloc>(context);
    PostCardEvent event;

    if (!widget.item.isCurrentUserLike) {
      event = LikePostCardEvent(widget.item.referenceId);
    } else {
      event = UnlikePostCardEvent(widget.item.referenceId);
    }

    bloc.add(event);
  }

  _deletePressed(BuildContext context) {
    final bloc = BlocProvider.of<PostCardBloc>(context);
    var event = DeletePostCardEvent(widget.item.referenceId);
    bloc.add(event);
  }

  _trailingBuild(BuildContext context) {
    if (isDeleting) {
      return SizedBox(
          width: 20, height: 20, child: new CircularProgressIndicator());
    } else if (widget.userReferenceId == widget.item.user.referenceId)
      return PopupMenuButton(
          onSelected: (newValue) {
            // add this property
            switch (newValue) {
              case 1:
                _deletePressed(context);
                break;
              default:
            }
          },
          icon: Icon(
            CupertinoIcons.ellipsis,
            size: 20,
          ),
          itemBuilder: _buildMenu);
  }

  IconData _icon() {
    if (loading) {
      return CupertinoIcons.smallcircle_circle_fill;
    } else
      return widget.item.isCurrentUserLike
          ? CupertinoIcons.heart_fill
          : CupertinoIcons.heart;
  }

  List<PopupMenuEntry<int>> _buildMenu(BuildContext context) {
    if (widget.userReferenceId == widget.item.user.referenceId)
      return [
        PopupMenuItem(
          child: Text("Delete"),
          value: 1,
        ),
      ];
    else
      return List<PopupMenuEntry<int>>.empty();
  }

  Future<void> _displayCommentsPressed(
      BuildContext context, PostForReturn postForReturn) async {
    if (!widget.isCommentsNavigationEnabled) return;
    await Application.router.navigateTo(
      context,
      Routes.postDetails,
      routeSettings: RouteSettings(
        arguments: postForReturn,
      ),
    );
  }

  extractText() {
    return widget.item.description
        .replaceAll("\n",
            " !#&55t! ") // !#&55t! is a random characters to replace \n to avoid marge the texts after hashtag or mentions
        .split(' ')
        .map((w) {
      if (w.trim().startsWith('@') && w.length > 1) {
        return TextSpan(
          text: ' ' + w,
          style: TextStyle(
              color: Colors.blue, fontSize: 14, fontWeight: FontWeight.w100),
          recognizer: new TapGestureRecognizer()
            ..onTap = () async {
              if (!widget.isNavigationEnabled) return;
              var mention = w.replaceAll("@", "").replaceAll("_", " ");
              var userReferneceId = widget.item.getRefrenceIdByName(mention);
              if (userReferneceId.isNotEmpty)
                await Application.router.navigateTo(
                  context,
                  Routes.networkingProfile,
                  routeSettings: RouteSettings(
                    arguments: userReferneceId,
                  ),
                );
            },
        );
      } else if (w.trim().startsWith('#') && w.length > 1) {
        return TextSpan(
          text: ' ' + w,
          style: TextStyle(
              color: Colors.blue, fontSize: 14, fontWeight: FontWeight.w100),
          recognizer: new TapGestureRecognizer()
            ..onTap = () async {
              //  if (!widget.isNavigationEnabled) return;
              await Application.router.navigateTo(
                  context,
                  Routes.hashTag
                      .replaceFirst(":tagName", w.replaceAll("#", "")));
            },
        );
      } else if (w.trim().startsWith('https://') && w.length > 1) {
        return TextSpan(
            text: ' ' + w,
            style: TextStyle(
                color: Colors.blue, fontSize: 14, fontWeight: FontWeight.w100),
            recognizer: new TapGestureRecognizer()
              ..onTap = () async {
                if (await canLaunch(w)) {
                  await launch(
                    w,
                    forceSafariVC: true,
                  );
                }
              });
      } else
        return TextSpan(
            text: ' ' + w.replaceAll("!#&55t!", "\n"),
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w100));
    }).toList();
  }
}
