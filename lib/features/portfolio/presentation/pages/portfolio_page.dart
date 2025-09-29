import 'package:baraka_mobile_assignment/design_system/app_bar/baraka_custom_app_bar.dart';
import 'package:baraka_mobile_assignment/design_system/layout/responsive_layout.dart';
import 'package:baraka_mobile_assignment/design_system/loading/custom_loading.dart';
import 'package:baraka_mobile_assignment/di/service_locator.dart';
import 'package:baraka_mobile_assignment/features/portfolio/data/models/portfolio_response.dart';
import 'package:baraka_mobile_assignment/features/portfolio/domain/models/portfolio_header_model.dart';
import 'package:baraka_mobile_assignment/features/portfolio/presentation/builders/portfolio_mobile_builder.dart';
import 'package:baraka_mobile_assignment/features/portfolio/presentation/cubit/portfolio_cubit.dart';
import 'package:baraka_mobile_assignment/features/portfolio/presentation/cubit/portfolio_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PortfolioPage extends StatefulWidget {
  const PortfolioPage({super.key});

  @override
  State<PortfolioPage> createState() => _PortfolioPageState();
}

class _PortfolioPageState extends State<PortfolioPage> {
  late PortfolioCubit _portfolioCubit;

  @override
  void initState() {
    super.initState();
    _portfolioCubit = locator.get<PortfolioCubit>();
    _portfolioCubit.loadPortfolio();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _portfolioCubit,
      child: BlocBuilder<PortfolioCubit, PortfolioState>(
        builder: (context, state) {
          bool isArabic = false;
          double pnl = 0;
          List<Position> positions = const [];
          PortfolioHeaderModel? header;

          if (state is PortfolioLoaded) {
            header = state.headerModel;
            pnl = state.portfolio.portfolio.balance.pnl;
            positions = state.portfolio.portfolio.positions;
            isArabic = state.isArabic;
          }

          if (state is PortfolioError) {
            return Scaffold(
              body: Center(child: Text("Error: ${state.message}")),
            );
          }

          if (state is PortfolioLoading || state is PortfolioInitial) {
            return const Scaffold(
              body: CustomLoadingIndicator(
                indicatorColor: Colors.blue,
                message: "Loading portfolio...",
              ),
            );
          }

          return Scaffold(
            appBar: BarakaCustomAppBar(
              userName: 'John Doe',
              netValueDisplay: header?.netValueDisplay ?? '0.00',
              pnlDisplay: header?.pnlDisplay ?? '0.00',
              pnlPercentDisplay: header?.pnlPercentDisplay ?? '0.00%',
              pnlColor: pnl >= 0 ? Colors.green : Colors.red,
              isArabic: isArabic,
              onLanguageToggle: () => _portfolioCubit.toggleLanguage(),
            ),
            body: ResponsiveLayout(
              narrowLayout: PortfolioMobileBuilder(
                positions: positions,
                onItemTap: (item, index) {},
              ),
            ),
          );
        },
      ),
    );
  }
}
