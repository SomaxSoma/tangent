import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app.dart';
import 'data/seeds/content_loader.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final ProviderContainer container = ProviderContainer();
  // Seed bundled content into Drift on first launch (idempotent).
  await container.read(contentLoaderProvider).seed();
  runApp(
    UncontrolledProviderScope(
      container: container,
      child: const TangentApp(),
    ),
  );
}
