import 'package:MobilityIntelMobileApp/constants/ReportPostType.dart';
import 'package:MobilityIntelMobileApp/ui/core/account_info/bloc/account_info_bloc.dart';
import 'package:MobilityIntelMobileApp/ui/shared/widgets/flatRoundedButton.dart';
import 'package:MobilityIntelMobileApp/ui/views/networking/bloc/post_card_bloc/post_card_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ReportPostBottomSheet extends StatefulWidget {
  final String postId;
  ReportPostBottomSheet({Key key, @required this.postId}) : super(key: key);
  // List<ReportPostType> reportPostType;
  @override
  ReportPostBottomState createState() => ReportPostBottomState();
}

// const ReportPostBottomSheet({Key key, this.postId}) : super(key: key);
class ReportPostBottomState extends State<ReportPostBottomSheet> {
  ReportPostType selectedUser;
  int selectedRadio;
  bool loading = false;
  List<ReportPostType> reportPostType = [];
  setSelectedUser(ReportPostType report) {
    setState(() {
      selectedUser = report;
    });
  }

  setSelectedRadio(int val) {
    setState(() {
      selectedRadio = val;
    });
  }

  @override
  void initState() {
    super.initState();
    reportPostType = ReportPostType.getReportPostType();
    selectedUser = new ReportPostType();
    // selectedUser = ;
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider<PostCardBloc>(
        create: (context) => PostCardBloc(),
        child: BlocConsumer<PostCardBloc, PostCardState>(
            listener: (context, state) {
              loading = false;

              if (state is PostCardReporting) {
                loading = true;
                final snackBar = SnackBar(
                  content: Text('Sending your report request'),
                );
                ScaffoldMessenger.of(context).showSnackBar(snackBar);
              }
              if (state is PostCardReported) {
                loading = false;
                final snackBar = SnackBar(
                  content: Text(
                      'We got your report request, we will check it during 24 hours'),
                );
                ScaffoldMessenger.of(context).showSnackBar(snackBar);
                Navigator.pop(context);
              }
            },
            builder: (context, state) => _buildPage(context)));
  }

  _buildPage(BuildContext context) {
    final lableStyle = TextStyle(fontSize: 19, fontWeight: FontWeight.bold);
    final textStyle = TextStyle(fontSize: 14, fontWeight: FontWeight.bold);
    return ListView(children: [
      Padding(
        padding: const EdgeInsets.only(left: 20, top: 20),
        child: Text(
          "Report Post",
          style: lableStyle,
        ),
      ),
      Padding(
        padding: const EdgeInsets.only(left: 20, top: 20, bottom: 20),
        child: Text(
          "Please select a problem to continue",
          style: textStyle,
        ),
      ),
      ListView.builder(
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          itemCount: reportPostType.length,
          itemBuilder: (context, index) {
            return RadioListTile(
              value: reportPostType[index].type,
              groupValue: selectedUser.type,
              title: Text(reportPostType[index].type),
              subtitle: Text(reportPostType[index].description),
              onChanged: (currentUser) {
                print("Current User ${reportPostType[index].type}");
                setSelectedUser(reportPostType[index]);
              },
              activeColor: Colors.green,
              selected: selectedUser.type == reportPostType[index].type,
            );
          }),
      Container(
        width: double.infinity,
        child: flatRoundedButton("Send", Theme.of(context).canvasColor,
            Theme.of(context).accentColor, 300, 57, 24, () {
          _saveBtn(context);
        }, isLoading: loading),
      ),
    ]);
  }

  _saveBtn(BuildContext context) {
    if (selectedUser == null || selectedUser.typeId == null) return;
    final event = new ReportPostCardEvent(widget.postId, selectedUser.typeId);
    final bloc = BlocProvider.of<PostCardBloc>(context);
    bloc.add(event);
  }
}
