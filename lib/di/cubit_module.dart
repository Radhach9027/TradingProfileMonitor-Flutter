import 'package:baraka_mobile_assignment/di/service_locator.dart';
import 'package:baraka_mobile_assignment/features/portfolio/domain/usecases/fetch_portfolio_use_case.dart';
import 'package:baraka_mobile_assignment/features/portfolio/domain/usecases/start_live_prices_use_case.dart';
import 'package:baraka_mobile_assignment/features/portfolio/domain/usecases/stop_live_prices_use_case.dart';
import 'package:baraka_mobile_assignment/features/portfolio/presentation/cubit/portfolio_cubit.dart';

void setup() {
  _setupPortfolioCubit();
}

void _setupPortfolioCubit() {
  locator.registerFactory<FetchPortfolioUseCase>(
    () => FetchPortfolioUseCase(locator.get()),
  );

  locator.registerFactory<StartLivePricesUseCase>(
    () => StartLivePricesUseCase(locator.get()),
  );

  locator.registerFactory<StopLivePricesUseCase>(
    () => StopLivePricesUseCase(locator.get()),
  );

  locator.registerFactory<PortfolioCubit>(
    () => PortfolioCubit(locator.get(), locator.get(), locator.get()),
  );
}
