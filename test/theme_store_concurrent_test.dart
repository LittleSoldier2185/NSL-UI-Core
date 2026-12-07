import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:nsl_ui/src/store/store_models.dart';
import 'package:nsl_ui/src/store/theme_store.dart';

void main() {
  test('many saves at once (dragging a colour) all succeed and the last one wins', () async {
    final dir = await Directory.systemTemp.createTemp('nsl_store');
    addTearDown(() => dir.delete(recursive: true));
    final store = NslThemeStore(dir);
    final base = const NslUiSettings();

    await Future.wait([
      for (var i = 0; i < 60; i++) store.saveSettings(base.copyWith(activeThemeId: 'theme$i')),
    ]);

    expect((await store.loadSettings()).activeThemeId, 'theme59');
    expect(dir.listSync().where((f) => f.path.endsWith('.tmp')), isEmpty);
  });
}
