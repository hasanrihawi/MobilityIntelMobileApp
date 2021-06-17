import 'package:MobilityIntelMobileApp/models/_index.dart';
import 'package:MobilityIntelMobileApp/models/editionForReturn.dart';
import 'package:MobilityIntelMobileApp/ui/views/pricing/bloc/product_chart_bloc/product_chart_bloc.dart';
import 'package:MobilityIntelMobileApp/ui/views/pricing/bloc/product_details_bloc/product_details_bloc.dart';
import 'package:MobilityIntelMobileApp/ui/views/pricing/screens/widgets/productDetails_Chart.dart';
import 'package:MobilityIntelMobileApp/ui/views/pricing/screens/widgets/productDetails_footer.dart';
import 'package:MobilityIntelMobileApp/ui/views/pricing/screens/widgets/productDetails_header.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';

class ProductDetailsScreen extends StatefulWidget {
  final String referenceId;

  ProductDetailsScreen(this.referenceId);

  @override
  ProductDetailsScreenState createState() => ProductDetailsScreenState();
}

class ProductDetailsScreenState extends State<ProductDetailsScreen> {
  EditionForReturn model;
  ProductDetailsBloc bloc;
  ProductChartBloc _productChartBloc;

  @override
  void initState() {
    bloc = ProductDetailsBloc(widget.referenceId);
    _productChartBloc = ProductChartBloc();
    _productChartBloc.add(
        ChartDataLoadEvent(widget.referenceId, DailyTimeFrameEnum.oneMonth));
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<ProductDetailsBloc>(
          create: (context) => bloc,
        ),
        BlocProvider<ProductChartBloc>(
          create: (context) => _productChartBloc,
        ),
      ],
      child: BlocProvider(
        create: (context) => bloc,
        child: BlocConsumer<ProductDetailsBloc, ProductDetailsState>(
          listener: (context, state) {
            EasyLoading.dismiss();

            if (state is ProductDetailsLoaded) {
              model = state.model;
            } else if (state is ProductDetailsError) {
              EasyLoading.showError(state.errorMessage,
                  duration: Duration(seconds: 5));
            }
          },
          builder: (context, state) {
            return _buildScaffold(context, state);
          },
        ),
      ),
    );
  }

  Widget _buildScaffold(BuildContext context, ProductDetailsState state) {
    return Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        body: _buildBody(context, state));
  }

  Widget _buildBody(BuildContext context, ProductDetailsState state) {
    return Scrollbar(
      child: ListView(
        children: [
          ProductDetailsHeader(model: model),
          ProductDetailsChart(widget.referenceId),
          ProductDetailsFooter(model: model)
        ],
      ),
    );
  }
}
