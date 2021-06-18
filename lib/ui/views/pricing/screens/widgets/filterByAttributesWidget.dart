import 'package:MobilityIntelMobileApp/models/category.dart';
import 'package:MobilityIntelMobileApp/ui/shared/widgets/flatRoundedButton.dart';
import 'package:flutter/material.dart';

class FilterByAttributesWidget extends StatefulWidget {
  final Attribute attribute;
  FilterByAttributesWidget({Key key, @required this.attribute})
      : super(key: key);
  @override
  FilterByAttributesState createState() => FilterByAttributesState();
}

class FilterByAttributesState extends State<FilterByAttributesWidget> {
  // ReportPostType selectedUser;
  int selectedRadio;
  bool loading = false;
  // List<ReportPostType> reportPostType = [];
  // setSelectedUser(ReportPostType report) {
  //   setState(() {
  //     selectedUser = report;
  //   });
  // }

  setSelectedRadio(int val) {
    setState(() {
      selectedRadio = val;
    });
  }

  @override
  void initState() {
    super.initState();
    // reportPostType = ReportPostType.getReportPostType();
    // selectedUser = new ReportPostType();
    // selectedUser = ;
  }

  @override
  Widget build(BuildContext context) {
    return _buildPage(context);
  }

  _buildPage(BuildContext context) {
    final lableStyle = TextStyle(fontSize: 19, fontWeight: FontWeight.bold);
    final textStyle = TextStyle(fontSize: 14, fontWeight: FontWeight.bold);
    return Column(
      children: [
        Container(
          height: 330,
          child: Scrollbar(
            child: ListView(children: [
              Padding(
                padding: const EdgeInsets.only(left: 20, top: 20),
                child: Text(
                  widget.attribute.name,
                  style: lableStyle,
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 20, top: 20, bottom: 20),
                child: Text(
                  "Please select values and click filter",
                  style: textStyle,
                ),
              ),
              ListView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: widget.attribute.values.length,
                  itemBuilder: (context, index) {
                    return CheckboxListTile(
                      value: widget.attribute.values[index].isSelected,
                      title: Text(widget.attribute.values[index].value),
                      onChanged: (value) {
                        setState(() {
                          widget.attribute.values[index].isSelected = value;
                        });
                      },
                      activeColor: Colors.green,
                      selected: widget.attribute.values[index].isSelected,
                    );
                  }),
            ]),
          ),
        ),
        Container(
          height: 50,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              flatRoundedButton(
                  "Clear & Apply",
                  Theme.of(context).canvasColor,
                  Theme.of(context).textSelectionTheme.selectionColor,
                  150,
                  57,
                  16, () {
                _clearBtn(context);
              }, isLoading: loading),
              flatRoundedButton("Filter", Theme.of(context).canvasColor,
                  Theme.of(context).accentColor, 100, 57, 20, () {
                _saveBtn(context);
              }, isLoading: loading),
            ],
          ),
        ),
      ],
    );
  }

  _saveBtn(BuildContext context) {
    Navigator.pop(
      context,
      "Filter",
    );
  }

  _clearBtn(BuildContext context) {
    widget.attribute.values.forEach((element) {
      element.isSelected = false;
    });
    Navigator.pop(context, "Clear");
  }
}
