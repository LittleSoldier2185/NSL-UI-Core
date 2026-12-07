// เลือกธีมในตัว (เช่น nsl.default) ผ่านตัวควบคุมได้โดยไม่ต้องมีไฟล์ธีมของผู้ใช้
import 'package:flutter_test/flutter_test.dart';
import 'package:nsl_ui/nsl_ui.dart';

void main() {
  test('select(ไอดีธีมในตัว) → activeSpec เป็นธีมนั้น ; ธีมผู้ใช้ id เดียวกันไม่ได้ (nsl. สงวน)', () async {
    final c = NslThemeController(NslMemoryThemeStorage());
    await c.reload();
    await c.select(kBuiltinDefaultId);
    expect(c.activeSpec?.id, kBuiltinDefaultId);
    expect(c.effective(kBuiltinLyraPaper).id, kBuiltinDefaultId);
    await c.select('nsl.ghost');
    expect(c.activeSpec, isNull);
    expect(c.problems.join(), contains('not found'));
    await c.select(null);
    expect(c.effective(kBuiltinLyraPaper).id, kBuiltinLyraPaperId);
    c.dispose();
  });
}
