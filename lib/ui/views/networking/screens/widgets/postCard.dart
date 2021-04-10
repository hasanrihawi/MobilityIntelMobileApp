import 'package:MobilityIntelMobileApp/config/routes/routes.dart';
import 'package:MobilityIntelMobileApp/config/routes/routes_config.dart';
import 'package:MobilityIntelMobileApp/models/_index.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:timeago/timeago.dart' as timeago;

class PostCard extends StatelessWidget {
  final PostForReturn item;
  final bool isNavigationEnabled;

  const PostCard(this.item, this.isNavigationEnabled);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(5, 5, 5, 0),
      child: Card(
        clipBehavior: Clip.antiAlias,
        child: Column(
          children: [
            ListTile(
              leading: Container(
                width: 50,
                height: 50,
                child: GestureDetector(
                  child: CachedNetworkImage(
                    imageUrl: item.user.imageUrl ?? "",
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
                      foregroundColor: Theme.of(context).textSelectionColor,
                      backgroundColor:
                          Theme.of(context).accentColor.withOpacity(0.4),
                      child: Text(item.user.fullName[0]),
                    ),
                  ),
                  onTap: () async {
                    if (!isNavigationEnabled) return;
                    await Application.router.navigateTo(
                      context,
                      Routes.networkingProfile,
                      routeSettings: RouteSettings(
                        arguments: item.user.referenceId,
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
                          item.user.fullName,
                          style: TextStyle(fontWeight: FontWeight.w900),
                        ),
                      ),
                    ),
                    onTap: () async {
                      if (!isNavigationEnabled) return;
                      await Application.router.navigateTo(
                        context,
                        Routes.networkingProfile,
                        routeSettings: RouteSettings(
                          arguments: item.user.referenceId,
                        ),
                      );
                    },
                  ),
                  SizedBox(
                    width: 2,
                  ),
                  ConstrainedBox(
                    constraints: BoxConstraints(maxWidth: 80),
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        '@' + item.user?.businessName ?? "",
                        style: TextStyle(fontSize: 11),
                      ),
                    ),
                  ),
                ],
              ),
              trailing: PopupMenuButton(
                icon: Icon(
                  CupertinoIcons.ellipsis,
                  size: 20,
                ),
                itemBuilder: (context) => [
                  PopupMenuItem(
                    child: Text("Follow"),
                  ),
                  PopupMenuItem(
                    child: Text("Delete"),
                  ),
                ],
              ),
              subtitle: Text(
                timeago.format(item.createdDate.toLocal()),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(15, 5, 15, 5),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(item.description,
                    textAlign: TextAlign.left,
                    style:
                        TextStyle(fontSize: 14, fontWeight: FontWeight.w100)),
              ),
            ),
            if (item.attachments.length > 0 &&
                item.attachments[0].type == FileType.image)
              Container(
                  padding: EdgeInsets.fromLTRB(15, 5, 15, 5),
                  child: GestureDetector(
                      child: Hero(
                        tag: item.referenceId,
                        child: Image.network(
                          item.attachments == null ||
                                  item.attachments.length == 0
                              ? ""
                              : item.attachments[0].thumbUrl,
                          fit: BoxFit.fitHeight,
                        ),
                      ),
                      onTap: () async {
                        await Application.router.navigateTo(
                          context,
                          Routes.imagePreview,
                          routeSettings: RouteSettings(
                            arguments: item,
                          ),
                        );
                      })),
            if (item.attachments.length > 0 &&
                item.attachments[0].type == FileType.video)
              Container(
                padding: EdgeInsets.fromLTRB(15, 10, 15, 10),
                width: 300,
                child: GestureDetector(
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        Image.network(item.attachments == null ||
                                item.attachments.length == 0
                            ? ""
                            : item.attachments[0].thumbUrl),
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
                          arguments: item,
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
                        onPressed: () {},
                        icon: Icon(
                          Icons.comment_rounded,
                          color: Theme.of(context).textSelectionColor,
                        ),
                        iconSize: 20.0,
                      ),
                      Text(item.comments.length.toString(),
                          style: TextStyle(
                            color: Theme.of(context).textSelectionColor,
                          )),
                    ],
                  ),
                  SizedBox(
                    width: 10,
                  ),
                  Row(
                    children: [
                      IconButton(
                        onPressed: () {},
                        icon: Icon(
                          CupertinoIcons.heart,
                          color: Theme.of(context).textSelectionColor,
                        ),
                        iconSize: 20.0,
                      ),
                      Text('1',
                          style: TextStyle(
                            color: Theme.of(context).textSelectionColor,
                          )),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 5,
            )
          ],
        ),
      ),
    );
  }
}
