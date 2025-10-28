import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:practica_10/app/app.dart';
import 'package:practica_10/bootstrap.dart';

void main() async {
  await bootstrap(() => const ProviderScope(child: App()));
}
