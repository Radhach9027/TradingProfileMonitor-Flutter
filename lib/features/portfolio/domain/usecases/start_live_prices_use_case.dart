import 'package:baraka_mobile_assignment/core/use_case.dart';
import 'package:baraka_mobile_assignment/features/portfolio/data/models/portfolio_response.dart';
import 'package:baraka_mobile_assignment/features/portfolio/domain/repository/live_prices_repository.dart';

class StartLivePricesUseCase
    implements UseCase<Stream<List<Position>>, List<Position>> {
  final LivePricesRepository _repository;

  StartLivePricesUseCase(this._repository);

  @override
  Future<Stream<List<Position>>> call(List<Position> positions) async {
    return _repository.startLiveUpdates(positions);
  }
}
