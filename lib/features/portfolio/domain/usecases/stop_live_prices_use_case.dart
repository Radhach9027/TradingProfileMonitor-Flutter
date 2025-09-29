import 'package:baraka_mobile_assignment/core/use_case.dart';
import 'package:baraka_mobile_assignment/features/portfolio/domain/repository/live_prices_repository.dart';

class StopLivePricesUseCase implements UseCase<void, void> {
  final LivePricesRepository _repository;

  StopLivePricesUseCase(this._repository);

  @override
  Future<void> call([void _]) async {
    _repository.stopLiveUpdates();
  }
}
