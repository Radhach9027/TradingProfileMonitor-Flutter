import 'dart:async';
import 'package:baraka_mobile_assignment/core/data_state.dart';
import 'package:baraka_mobile_assignment/core/use_case.dart';
import 'package:baraka_mobile_assignment/features/portfolio/data/models/portfolio_response.dart';
import 'package:baraka_mobile_assignment/features/portfolio/domain/models/portfolio_header_model.dart';
import 'package:baraka_mobile_assignment/features/portfolio/domain/usecases/fetch_portfolio_use_case.dart';
import 'package:baraka_mobile_assignment/features/portfolio/domain/usecases/start_live_prices_use_case.dart';
import 'package:baraka_mobile_assignment/features/portfolio/domain/usecases/stop_live_prices_use_case.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'portfolio_state.dart';

class PortfolioCubit extends Cubit<PortfolioState> {
  final FetchPortfolioUseCase fetchPortfolioUseCase;
  final StartLivePricesUseCase livePricesUseCase;
  final StopLivePricesUseCase stopLivePricesUseCase;

  StreamSubscription<List<Position>>? _livePricesSub;

  PortfolioCubit(
    this.fetchPortfolioUseCase,
    this.livePricesUseCase,
    this.stopLivePricesUseCase,
  ) : super(PortfolioInitial());

  Future<void> loadPortfolio() async {
    emit(PortfolioLoading());

    final result = await fetchPortfolioUseCase.call(const NoParams());
    switch (result) {
      case DataSuccess<PortfolioResponse>(:final data):
        final header = _mapHeader(data);
        emit(PortfolioLoaded(portfolio: data, headerModel: header));
        _startLiveUpdates(data.portfolio.positions);
      case DataFailure<PortfolioResponse>(:final error):
        emit(PortfolioError(error));
    }
  }

  void _startLiveUpdates(List<Position> positions) {
    _livePricesSub?.cancel();

    livePricesUseCase.call(positions).then((stream) {
      _livePricesSub = stream.listen((updatedPositions) {
        if (state is PortfolioLoaded) {
          final current = state as PortfolioLoaded;

          final updatedPortfolio = PortfolioResponse(
            portfolio: Portfolio(
              balance: current.portfolio.portfolio.balance,
              positions: updatedPositions,
            ),
          );

          emit(
            current.copyWith(
              portfolio: updatedPortfolio,
              headerModel: _mapHeader(updatedPortfolio),
            ),
          );
        }
      });
    });
  }

  PortfolioHeaderModel _mapHeader(PortfolioResponse response) {
    final balance = response.portfolio.balance;

    return PortfolioHeaderModel(
      netValueDisplay: balance.netValue.toStringAsFixed(2),
      pnlDisplay: balance.pnl >= 0
          ? '+${balance.pnl.toStringAsFixed(2)}'
          : balance.pnl.toStringAsFixed(2),
      pnlPercentDisplay: balance.pnlPercentage >= 0
          ? '+${balance.pnlPercentage.toStringAsFixed(2)}%'
          : '${balance.pnlPercentage.toStringAsFixed(2)}%',
    );
  }

  void toggleLanguage() {
    if (state is PortfolioLoaded) {
      final current = state as PortfolioLoaded;
      emit(current.copyWith(isArabic: !current.isArabic));
    }
  }

  @override
  Future<void> close() {
    _livePricesSub?.cancel();
    stopLivePricesUseCase.call();
    return super.close();
  }
}
