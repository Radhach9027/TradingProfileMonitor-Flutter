import 'package:baraka_mobile_assignment/core/data_state.dart';
import 'package:baraka_mobile_assignment/features/portfolio/data/models/portfolio_response.dart';

abstract class PortfolioRepository {
  Future<DataState<PortfolioResponse>> fetchPortfolio();
}
