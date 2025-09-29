import 'package:baraka_mobile_assignment/di/cubit_module.dart' as cubit;
import 'package:baraka_mobile_assignment/di/endpoint_module.dart' as endpoint;
import 'package:baraka_mobile_assignment/di/repository_module.dart'
    as repository;
import 'package:baraka_mobile_assignment/di/network_module.dart' as network;
import 'package:get_it/get_it.dart';

GetIt locator = GetIt.instance;

Future<void> configurePreLoginRequisites({
  required Function() completion,
}) async {
  network.setup();
  endpoint.setup();
  repository.setup();
  cubit.setup();
  completion();
}
