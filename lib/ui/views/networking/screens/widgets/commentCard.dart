import 'package:MobilityIntelMobileApp/config/routes/routes.dart';
import 'package:MobilityIntelMobileApp/config/routes/routes_config.dart';
import 'package:MobilityIntelMobileApp/models/comment.dart';
import 'package:MobilityIntelMobileApp/ui/views/networking/bloc/post_card_bloc/post_card_bloc.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:timeago/timeago.dart' as timeago;

class CommentCard extends StatefulWidget {
  final Comment item;

  const CommentCard(this.item);

  @override
  _CommentCardState createState() => _CommentCardState();
}

class _CommentCardState extends State<CommentCard> {
  bool loading = false;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<PostCardBloc, PostCardState>(
        listener: (context, state) {},
        builder: (context, state) => _buildBody(context));
  }

  Container _buildBody(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(15, 5, 5, 0),
      child: Card(
        color: Theme.of(context).canvasColor.withOpacity(0.3),
        elevation: 0,
        clipBehavior: Clip.antiAlias,
        child: Column(
          children: [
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
                    placeholder: (context, url) => CircularProgressIndicator(),
                    errorWidget: (context, url, error) => CircleAvatar(
                      foregroundColor:
                          Theme.of(context).textSelectionTheme.selectionColor,
                      backgroundColor:
                          Theme.of(context).accentColor.withOpacity(0.4),
                      child: Text(widget.item.user.fullName[0]),
                    ),
                  ),
                  onTap: () async {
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
                  if (widget.item.user?.businessName != null)
                    ConstrainedBox(
                      constraints: BoxConstraints(maxWidth: 80),
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          '@' + widget.item.user?.businessName ?? "",
                          style: TextStyle(fontSize: 11),
                        ),
                      ),
                    ),
                ],
              ),
              subtitle: Text(
                timeago.format(widget.item.createdDate.toLocal()),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(15, 5, 15, 5),
              child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(widget.item.description)),
            ),
            SizedBox(
              height: 10,
            ),
          ],
        ),
      ),
    );
  }
}
