import 'package:flutter/material.dart';
import 'package:valutakg/app/valuta_kg_app.dart';
import 'package:valutakg/core/di/service_locator.dart';

void main() {
  configureDependencies();
  runApp(const ValutaKgApp());
}
