import 'package:baraka_mobile_assignment/di/service_locator.dart';
import 'package:baraka_mobile_assignment/features/portfolio/data/repository/live_price_repository_impl.dart';
import 'package:baraka_mobile_assignment/features/portfolio/data/repository/portfolio_repository_impl.dart';
import 'package:baraka_mobile_assignment/features/portfolio/domain/repository/live_prices_repository.dart';
import 'package:baraka_mobile_assignment/features/portfolio/domain/repository/portfolio_repository.dart';

void setup() {
  _setupPortfolioRepository();
  _setupLivePricesRepository();
}

void _setupPortfolioRepository() {
  locator.registerFactory<PortfolioRepository>(
    () => PortfolioRepositoryImpl(locator.get()),
  );
}

void _setupLivePricesRepository() {
  locator.registerFactory<LivePricesRepository>(
    () => LivePricesRepositoryImpl(),
  );
}
