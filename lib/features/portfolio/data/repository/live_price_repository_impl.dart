import 'dart:async';
import 'dart:math';
import 'package:baraka_mobile_assignment/features/portfolio/data/models/portfolio_response.dart';
import 'package:baraka_mobile_assignment/features/portfolio/domain/repository/live_prices_repository.dart';

class LivePricesRepositoryImpl implements LivePricesRepository {
  Timer? _timer;
  final _controller = StreamController<List<Position>>.broadcast();
  List<Position> _originalPositions = [];

  @override
  Stream<List<Position>> startLiveUpdates(List<Position> positions) {
    _originalPositions = positions;
    _startTimer();
    return _controller.stream;
  }

  @override
  void stopLiveUpdates() {
    _timer?.cancel();
    _timer = null;
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      _simulatePriceChanges();
    });
  }

  void _simulatePriceChanges() {
    final updated = _originalPositions.map((position) {
      final oldPrice = position.instrument.lastTradedPrice;
      final fluctuation = Random().nextDouble() * 0.2 - 0.1; // ±10%
      final newPrice = _roundToPlaces(oldPrice * (1 + fluctuation), 2);

      final marketValue = position.quantity * newPrice;
      final pnl = marketValue - position.cost;
      final pnlPercentage = _roundToPlaces(pnl * 100 / position.cost, 2);

      return Position(
        instrument: position.instrument.copyWith(lastTradedPrice: newPrice),
        quantity: position.quantity,
        averagePrice: position.averagePrice,
        cost: position.cost,
        marketValue: marketValue,
        pnl: pnl,
        pnlPercentage: pnlPercentage,
      );
    }).toList();

    _controller.add(updated);
  }

  double _roundToPlaces(double value, int places) {
    final factor = pow(10, places);
    return (value * factor).round() / factor;
  }
}
