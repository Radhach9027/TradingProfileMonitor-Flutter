import 'package:baraka_mobile_assignment/di/service_locator.dart';
import 'package:baraka_mobile_assignment/features/portfolio/data/endpoint/portfolio_endpoint.dart';

void setup() {
  _setupPortfolioEndPoint();
}

void _setupPortfolioEndPoint() {
  locator.registerFactory<PortfolioEndPoint>(
    () => PortfolioEndPoint(locator.get()),
  );
}
