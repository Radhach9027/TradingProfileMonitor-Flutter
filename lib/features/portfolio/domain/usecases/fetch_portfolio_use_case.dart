import 'package:baraka_mobile_assignment/core/data_state.dart';
import 'package:baraka_mobile_assignment/core/use_case.dart';
import 'package:baraka_mobile_assignment/features/portfolio/data/models/portfolio_response.dart';
import 'package:baraka_mobile_assignment/features/portfolio/domain/repository/portfolio_repository.dart';

class FetchPortfolioUseCase
    implements UseCase<DataState<PortfolioResponse>, NoParams> {
  final PortfolioRepository _repository;

  FetchPortfolioUseCase(this._repository);

  @override
  Future<DataState<PortfolioResponse>> call(NoParams params) {
    return _repository.fetchPortfolio();
  }
}
