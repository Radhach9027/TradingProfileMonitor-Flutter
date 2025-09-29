import 'dart:async';
import 'package:baraka_mobile_assignment/features/portfolio/data/models/portfolio_response.dart';

abstract class LivePricesRepository {
  Stream<List<Position>> startLiveUpdates(List<Position> positions);
  void stopLiveUpdates();
}
