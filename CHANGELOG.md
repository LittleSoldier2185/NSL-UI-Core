# Changelog — nsl_ui (UI Core)

กติกาเวอร์ชัน: `schema` ของไฟล์ `.nslt` เป็นจำนวนเต็ม เปลี่ยนเฉพาะเมื่อโครงสร้างแตกหัก ; เวอร์ชัน core (`major.minor`) เพิ่มได้เฉพาะ token ใหม่
**ห้ามลบหรือเปลี่ยนความหมายของคีย์เดิม** (แอป/editor รุ่นเก่าต้องอ่านไฟล์จากรุ่นใหม่ได้ โดยข้ามคีย์ที่ไม่รู้จักและเก็บกลับตอนบันทึก)

## Fixed — 2026-12-08

- `NslThemeStore`: การบันทึกที่เรียกซ้อนกัน (เช่นลากเลือกสี) แย่งไฟล์ `.tmp` เดียวกันจนเกิด `PathAccessException` → เขียนทีละงานตามลำดับ, ชื่อ `.tmp` แยกตามโปรเซส, ลอง rename ใหม่สูงสุด 5 ครั้ง ; เทสต์ `theme_store_concurrent_test.dart`

## Unreleased — 2026-11-17 (ยังพัฒนา ยังไม่กำหนดเลขเวอร์ชัน)

> **อัปเดต 2026-11-18:** ชุดนี้มี token ใหม่ใน `nebular` ด้วย (ด้านล่าง) จึง **ต้องกำหนดเป็น core 1.2 ตอนปล่อย** (ยังไม่ขยับ `kNslCoreVersion`) — ประโยคถัดไปที่บอกว่า "ไม่แตะ token/schema" ใช้กับรายการเดิมเท่านั้น

- **สีประจำชนิดเอกสารของ NSL Nebular** (ส่วนขยาย `nebular`, เพิ่มอย่างเดียว): `docEr`, `docDfd`, `docFlow`, `docWire`, `docScreen`, `docApi` × 3 (หลัก / `…Ink` ตัวอักษรบนพื้นอ่อน / `…Tint` พื้นอ่อน) = 18 คีย์ ; ธีมที่ไม่ระบุได้ค่า derive ครบ (โหมดสว่างตรงกับดีไซน์ ; โหมดมืดคำนวณจากสีหลัก) ; ตั้งใจ **ไม่ตาม accent** เพื่อให้จำชนิดเอกสารจากสีได้ ; ทุกคู่ Ink/Tint ผ่าน 4.5:1 ทั้งสองโหมด (`test/doc_colors_test.dart`) ; อัปเดต schema + fixture เว็บ + พอร์ต TS (`web/src/core/extensions.ts`) + แท็บชนิดเอกสารในพรีวิว Nebular ของเว็บ ; ป้ายแอปของ `nebular` ใน schema เปลี่ยนเป็น "Nebular (NSL Nebular)"

เพิ่มอย่างเดียว — **ชุด component กลาง** (Dart เท่านั้น) ; **ไม่แตะ token / schema / รูปแบบไฟล์ `.nslt`** จึง **`kNslCoreVersion` ยังเป็น `1.1`** และ `pubspec.yaml` ยังเป็น 1.1.0 (เว็บ NSL Palette, fixture, ตราในไฟล์ธีม และแอปที่ใช้ core 1.1 ไม่ต้องเปลี่ยนอะไร) — จะกำหนดเลขตอนปล่อย

- **`NslThemeController.select(id)` เลือกธีมในตัวได้** (เช่น `nsl.default`) — เดิมรับเฉพาะธีมที่เป็นไฟล์ของผู้ใช้ ; ธีมผู้ใช้ id เดียวกันยังชนะ (id `nsl.` สงวนอยู่แล้ว) ; เพิ่มอย่างเดียว
- **`buildNslThemeData(tokens, {platform})`** : สร้าง `ThemeData` ของ Material จาก token ทั้งชุด (ColorScheme ครบ + component themes ของปุ่ม/ช่องกรอก/dialog/เมนู/snackbar/tooltip/switch/checkbox/radio/chip/segmented/slider/listTile/tab/navigationBar ฯลฯ) พร้อมแนบ `NslTheme` — ตัวควบคุมของ Material ตรงกับ component ของ nsl_ui ; เพิ่มอย่างเดียว แอปที่มี `buildTheme` เองใช้ต่อได้
- การเข้าถึง token : `NslTheme` (ThemeExtension), `NslThemeScope`, `context.nsl` (ไม่มี extension = ใช้ `nsl.default` ตามโหมดของ Theme), `context.nslTouch`
- **คีย์ระดับบน `apps` ของไฟล์ `.nslt`** (ไม่บังคับ, เพิ่มอย่างเดียว — schema ยังเป็น 1) : รายชื่อ id แอปที่ธีมออกแบบมาให้ ใช้จัดหมวด/กรองรายการ ไม่จำกัดการใช้งาน ; ธีมในตัวระบุแอปของตัวเอง (`nsl.default` ว่าง) ; Dart: `NslThemeSpec.apps`, `targets(appId)` ; เว็บ NSL Palette นำเข้าแล้วเลือกแอปให้อัตโนมัติ (ไม่ระบุ = เดาจากส่วนขยาย) และส่งออกเขียน `apps` ตามแอปที่เลือก (เลือกครบทุกแอป/เดา = ไม่เขียน)
- **ฟอนต์สองสคริปต์ (ละติน + ไทย)** (เพิ่มอย่างเดียว, schema ยังเป็น 1) : คีย์ `type.familyThai` / `contentThai` / `monoThai` — `family/content/mono` เดิมคือฟอนต์หลัก/ละติน, ช่องไทยไม่ระบุ = พฤติกรรมเดิมทุกอย่าง ; `NslType` มี `familyThai…`, `thaiFirst` (ผลจากการตรวจตอนรัน ไม่เขียนลงไฟล์) และ `contentFallback` ; ลำดับฟอนต์ = หลัก → อีกช่อง → ฟอนต์สำรองเดิม (Noto Sans Thai ปิดท้ายเสมอ) · `inspectFontBytes(bytes)` ตรวจไฟล์ `.ttf/.otf` ที่ผู้ใช้เลือก (โครงสร้างตาราง, ชื่อ family, ความครอบคลุมไทย/ละติน จาก `cmap` format 4/12 ; ไม่รับ `.ttc`/`.woff`/ไฟล์เกิน 16MB/ตารางที่ชี้เกินไฟล์ ; ไม่โยน exception) · `planFontOrder(latin:, thai:)` จัดลำดับและรายงานปัญหา (`thaiFontLacksThai`, `latinFontLacksLatin`, `bothCoverBoth`) · เว็บ NSL Palette : ช่องกรอกฟอนต์ไทยสามช่อง, อ่าน/เขียน/สืบทอด/draft ครบ — **ยังไม่มีตัวโหลดไฟล์ฟอนต์ของผู้ใช้ในแอป** (เฟส 27 ขั้นถัดไป)
- **`NslFontStore`** (ที่เก็บฟอนต์ที่ผู้ใช้นำเข้า ; Dart เท่านั้น) : `importFont(bytes)` ตรวจด้วย `inspectFontBytes` → เขียนแบบ atomic เป็นชื่อไฟล์ที่สร้างจากชื่อ family (ไม่ใช้ชื่อจากผู้ใช้) → ลงทะเบียนด้วย `FontLoader` ; `loadAll()` ตอนเปิดแอป (ข้ามไฟล์เสีย/ซ้ำ/ใหญ่เกิน/symlink แล้วบอกเหตุผล), `list()`, `remove(family)`, `reportFor(type)`/`adapt(type)` ตั้ง `NslType.thaiFirst` ตามผลตรวจฟอนต์ที่โหลดแล้ว ; ตำแหน่งมาตรฐาน `Documents\NSL\Fonts` (`NslFontStore.standard`) ; จำกัด 64 ไฟล์/รวม 128MB ; ห้ามชื่อ family ที่ชนฟอนต์สำรองของ nsl_ui (Tahoma, Segoe UI, Noto Sans Thai ฯลฯ) — core ไม่พึ่ง `file_picker` แอปเป็นผู้เลือกไฟล์แล้วส่ง bytes เข้ามา
- **แก้ลำดับฟอนต์:** ตั้งเฉพาะช่องไทย (ช่องละตินว่าง) ฟอนต์ไทยต้องเป็นฟอนต์หลัก ไม่ใช่ตามหลัง Noto (Noto มีอักษรไทยอยู่แล้วจึงบังฟอนต์ไทยที่เลือก) — เป็นบั๊กของรอบก่อนหน้าในรุ่น Unreleased นี้เอง ยังไม่เคยปล่อย
- **แก้การเขียนกลับไฟล์ธีม:** คีย์ที่ไม่รู้จักภายใน `type` (เช่น ฟอนต์บทบาทใหม่ของ core รุ่นหลัง) ไม่ถูกทิ้งอีก — เก็บใต้ `unknown['type']` แล้วผสานกลับตอนเขียน (Dart + เว็บตรงกัน, fixture รีเจนเนอเรต) ; ก่อนหน้านี้แอปที่ build ด้วย core เก่าบันทึกทับธีมที่มี `familyThai` แล้วฟอนต์ไทยหาย
- **เว็บ NSL Palette — เลือกไฟล์ฟอนต์จากเครื่องเพื่อพรีวิว** : `src/core/fontInfo.ts` (พอร์ต `inspectFontBytes`/`planFontOrder` จาก Dart ผลเท่ากันทั้งฟอนต์จำลองและไฟล์จริง), `src/fontLibrary.ts` (`FontFace` ในหน้า ไม่อัปโหลด/ไม่บันทึก), ปุ่มเลือกไฟล์ + รายการ + คำเตือนเมื่อฟอนต์ซ้อนสคริปต์ในขั้น "รูปทรง", ลำดับฟอนต์ของพรีวิวตามแผนเดียวกับแอป
- component ใหม่ : `NslAlert` (กล่องแจ้งเตือนในหน้า 4 โทน, ไอคอนตามโทน, ปิดได้, live region), `NslSpinner` (วงหมุน ป้ายจำเป็น), `NslCloseButton`
- `NslBadge` : `background`/`foreground` สีเฉพาะแอป (ตัวอักษรถูกปรับให้ผ่าน 4.5:1 เสมอ) — แก้ข้อจำกัดที่พบจากสำเนา Lyra (คู่สีสถานะ)
- `NslButton` : `size` (sm/md/lg), ชนิดใหม่ `success/warning/info/link`, `outline`, `loading` — ค่าเริ่มต้นเท่าเดิม
- ธีมในตัวใหม่ **`nsl.orbit`** (พาเลตต์ของ NSL Utility : พื้น/การ์ด/เส้น/ตัวอักษร/accent เขียวน้ำทะเล, มุมโค้ง md 12 / lg 20 / xl 24, surfaceRaised โหมดมืด = segSel) — เพิ่ม id ใน `kBuiltinThemeIds`, schema/fixture ของเว็บสร้างใหม่ ; `kNslCoreVersion` ยังเป็น 1.1
- snackbar ของ `buildNslThemeData` โหมดมืดใช้พื้น `surfaceRaised` (ไม่กลับเป็นแถบสว่าง) ; `NslListRow` เพิ่ม `onLongPress` และ `trailing` อยู่นอกพื้นที่กดของแถว ; แถว `active` ชื่อหนา w700
- ตัวช่วยกลาง : `NslTokens.controlHeight({touch})`, `gap`, `textStyle(...)`, `legibleOn(fg, bg)` (ปรับสีตัวอักษรให้ผ่าน 4.5:1 เฉพาะเมื่อไม่ผ่าน)
- component : `NslButton` (primary/secondary/danger/ghost), `NslIconButton`, `NslPanel` (surface/raised/sunken), `NslBadge` (6 โทน), `NslProgressBar`, `NslEmptyState`, `NslListRow` (ภาพนำ + ชื่อ + รอง + ท้ายแถว, สถานะ selected/active), `NslNavItem` (ไอคอน + ป้ายชื่อ + ป้ายเลข, แบบเต็ม/ย่อ)
- **`NslColorPicker`** : ตัวเลือกสีอิสระ (พื้นที่ความสด/ความสว่าง + แถบเฉดสี + HEX + สีสำเร็จรูป) เป็นส่วนเนื้อหา ไม่มีปุ่มตกลง/ยกเลิก — ครอบด้วย dialog/sheet ของแอปเอง ; `NslColorPickerStrings` (th/en)
  - ค่าทั้งหมดมาจาก token (สี, มุมโค้ง `shape`, ระยะ/ความสูงตาม `density`, ฟอนต์/ขนาดตาม `type`, เงาตาม `elevation`) — มีเทสต์ guard ห้ามฮาร์ดโค้ดสี/มุมโค้ง/ขนาดตัวอักษรในไฟล์ component
  - จอสัมผัสพื้นที่แตะ ≥ 44 · Semantics ครบ (ปุ่มมี action แตะ) · โฟกัสคีย์บอร์ดเห็นวงชัด · contrast ≥ 4.5 ทุกธีมในตัว × 2 โหมด (ตรวจจากสีที่เรนเดอร์จริง)
- `NslGallery` : เพิ่มส่วน "Components" (พรีวิวด้วย `tokens` ที่ส่งเข้ามา) — ข้อความเดิมของ Gallery ไม่เปลี่ยน

## 1.1.0 — 2026-11-16

เพิ่มอย่างเดียว (ไฟล์/แอปจาก 1.0 ใช้ต่อได้ทั้งหมด):

- ส่วนขยาย `lyra` (22 คีย์: body, accentDark, summary, snippet, chipText, border, dash, edge, navIndicator, สีประเภท 7, ป้ายสถานะ 3 คู่) + ธีมในตัว `nsl.lyra.paper` (กระดาษอุ่นของ Lyra)
- `NslExtensionDef.accentDependents` : คีย์ของส่วนขยายที่คำนวณจาก accent จะถูกคำนวณใหม่เมื่อธีมลูกหรือค่า lite เปลี่ยน accent (`lyra.accentDark`, `nebular.fkChip`) — ผลข้างเคียง: ธีมลูกของ `nsl.nebular` ที่เปลี่ยน accent จะได้ `fkChip` ตาม accent ใหม่ (เดิมค้างเป็นสีเขียวน้ำเงินของฐาน)
- `kBuiltinThemeIds` เพิ่ม `nsl.lyra.paper`
- API ของ Dart: `NslThemeStore.standard(documents:, settingsRoot:)` — ไฟล์ธีมที่ `Documents/NSL/Themes` แยกจากค่าตั้ง (`%APPDATA%\NSL`) ; ตัวสร้างเดิมใช้ได้ ; **รูปแบบไฟล์ธีมและ schema ไม่เปลี่ยน**
- แก้: `checkContrast`/`isUnusable` คิดความโปร่งใสของสี `#RRGGBBAA` (ผสมบนพื้นก่อนวัด) — สีทึบผลเท่าเดิม
- แก้: watcher ข้ามเหตุการณ์ "ย้าย" ของการเขียนแบบ atomic (ตัวกรอง `.tmp` ดูต้นทางแทนปลายทาง)
- `schema/tokens.schema.json`: เพิ่มค่า preset (hex) และ `accentDependents` ของส่วนขยาย (เว็บ NSL Palette อ่านไปใช้) — เพิ่มอย่างเดียว

## 1.0.0 — 2026-11-16 (freeze)

สิ่งที่ freeze ไว้ใน v1.0 (เพิ่มได้ใน 1.x แต่แก้ความหมายไม่ได้):

- สี core 30 token — เพิ่ม `selected`, `accentBorder`, `textFaint` (รายชื่อตัวจริงอยู่ที่ `schema/tokens.schema.json`)
- `tint(base)` : `accentTints` / `tintFor` (พอร์ตสูตร HSL ของ NSL Utility; ขยับให้ผ่าน 4.5:1 เฉพาะกรณีที่ของเดิมต่ำกว่าเกณฑ์) + ชุด `categorical` 8 สี
- ชุดปรับแต่ง lite : `NslAppearance` (โหมด + preset/สีกำหนดเอง), `kAccentPresets` 8 ชุด, `NslAppearancePanel`, เก็บใน `ui-settings.json`
  ลำดับความสำคัญ: ธีมในตัว < ไฟล์ธีม < ค่า lite
- ฟอนต์สามบทบาท `family` / `content` / `mono` + `minSize`
- `NslThemeStorage` (interface) + `NslThemeStore` (ดิสก์) + `NslMemoryThemeStorage` ; นำเข้า/ส่งออก `.nslt` ผ่าน `NslThemeController`
- `NslTokens.toArgbMap()` สำหรับโค้ด native
- `visualDensityFor(touch:)` และ `kMinTapTarget`
- ฟิลด์ `core` ในไฟล์ธีม + `kNslCoreVersion`
- `schema/tokens.schema.json` (สร้างจาก `buildTokensSchema()` ; มีเทสต์ตรวจว่าตรงกัน)
- id ธีมในตัว: `nsl.default`, `nsl.nebular`, `nsl.spectrum` ; คีย์ส่วนขยาย `nebular`, `spectrum`
  (**หลังปล่อยแอปทางการ ห้ามเปลี่ยน id**)

## 0.1.0

- แกนเริ่มต้น: tokens, derive, contrast, `.nslt`, ที่เก็บธีม + watcher + safe mode, adjust, `NslGallery`
