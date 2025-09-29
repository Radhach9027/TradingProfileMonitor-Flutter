import 'package:baraka_mobile_assignment/app/baraka_root.dart';
import 'package:baraka_mobile_assignment/di/service_locator.dart' as injector;
import 'package:flutter/material.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  injector.configurePreLoginRequisites(
    completion: () async {
      runApp(const BarakaRoot());
    },
  );
}
