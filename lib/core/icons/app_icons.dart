/// จุดรวมไอคอนของแอป — ใช้ Hugeicons (สไตล์ stroke rounded) ทั้งแอป
///
/// - ใช้ผ่าน widget `HugeIcon(icon: HugeIcons.strokeRoundedHome03, ...)`
/// - ชนิดข้อมูลไอคอนของ Hugeicons คือ `List<List<dynamic>>` (ข้อมูล SVG path)
///   จึงนิยามเป็น typedef [AppIconData] เพื่อใช้เป็น type ใน widget ต่าง ๆ
///
/// หมายเหตุเรื่องขนาด: ตัว `HugeIcon` ของแพ็กเกจวาด SVG เต็มกรอบ `size` พอดี
/// (ไม่มี padding ในตัว) ต่างจาก Material `Icon` ที่ glyph กินพื้นที่จริงราว 83%
/// ของกรอบ ทำให้ที่ขนาด px เท่ากัน hugeicon จะดู "ใหญ่/หนา" กว่า
/// เราจึงห่อด้วย [HugeIcon] ของเราเองที่คูณค่าชดเชย [kIconOpticalScale]
/// เพื่อให้สมดุลกับงานดีไซน์เดิม โดยโค้ดเรียกใช้ยังเขียน `HugeIcon(...)` เหมือนเดิม
library;

import 'package:flutter/widgets.dart';
import 'package:hugeicons/hugeicons.dart' as hi;

// ส่งออกรายชื่อไอคอน (HugeIcons.strokeRounded*) ให้ทั้งแอปใช้ได้
// แต่ซ่อน HugeIcon ตัวจริงของแพ็กเกจ เพื่อใช้ wrapper ของเราแทน
export 'package:hugeicons/hugeicons.dart' hide HugeIcon;

/// ชนิดข้อมูลไอคอน Hugeicons (ใช้แทน IconData เดิม)
typedef AppIconData = List<List<dynamic>>;

/// ค่าชดเชยเชิงทัศนภาพ ให้ hugeicon ดูสมดุลเทียบเท่า Material icon ขนาดเดียวกัน
/// (Material glyph กินพื้นที่ราว 0.83 ของกรอบ — ปรับค่านี้เพื่อจูนความใหญ่ทั้งแอป)
const double kIconOpticalScale = 0.84;

/// ไอคอนของแอป — ห่อ `HugeIcon` ของแพ็กเกจ พร้อมชดเชยขนาดให้สมดุล
///
/// ใช้ชื่อ `HugeIcon` เพื่อให้โค้ดเดิมที่เขียน `HugeIcon(icon: ..., size: ...)`
/// ทำงานได้ทันทีโดยไม่ต้องแก้ไข
class HugeIcon extends StatelessWidget {
  final AppIconData icon;
  final Color? color;
  final Color? secondaryColor;
  final double? size;
  final double? strokeWidth;

  const HugeIcon({
    super.key,
    required this.icon,
    this.color,
    this.secondaryColor,
    this.size,
    this.strokeWidth,
  });

  @override
  Widget build(BuildContext context) {
    final base = size ?? IconTheme.of(context).size ?? 24.0;
    // ห่อด้วย Center(widthFactor/heightFactor: 1) เพื่อให้:
    //  - constraints หลวม → shrink-wrap ตามขนาดไอคอนจริง
    //  - constraints ตายตัว (อยู่ในกล่อง width/height คงที่) → จัดกึ่งกลางที่ขนาดจริง
    //    แทนการถูก SvgPicture ยืดเต็มกล่อง
    return Center(
      widthFactor: 1,
      heightFactor: 1,
      child: hi.HugeIcon(
        icon: icon,
        color: color,
        secondaryColor: secondaryColor,
        size: base * kIconOpticalScale,
        strokeWidth: strokeWidth,
      ),
    );
  }
}
