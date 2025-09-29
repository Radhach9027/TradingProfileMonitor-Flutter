import 'package:baraka_mobile_assignment/core/base_repository.dart';
import 'package:baraka_mobile_assignment/core/data_state.dart';
import 'package:baraka_mobile_assignment/features/portfolio/data/endpoint/portfolio_endpoint.dart';
import 'package:baraka_mobile_assignment/features/portfolio/data/models/portfolio_response.dart';
import 'package:baraka_mobile_assignment/features/portfolio/domain/repository/portfolio_repository.dart';
import 'package:dio/dio.dart';

class PortfolioRepositoryImpl extends BaseRepository
    implements PortfolioRepository {
  final PortfolioEndPoint _api;

  PortfolioRepositoryImpl(Dio dio) : _api = PortfolioEndPoint(dio);

  @override
  Future<DataState<PortfolioResponse>> fetchPortfolio() {
    return makeApiCall<PortfolioResponse>(
      apiCall: () => _api.fetchPortfolio(),
      parse: (json) => PortfolioResponse.fromJson(json as Map<String, dynamic>),
    );
  }
}
