// สถานะของกรมธรรม์
enum PolicyStatus { active, lapsed, pending }

/// โมเดลกรมธรรม์ (ชั้น Domain)
///
/// วันที่ 1 เขียนแบบมือก่อนเพื่อให้เข้าใจโครงสร้างชัด ๆ
/// วันที่ 2 จะอัปเกรดเป็น freezed + JSON (immutable + serialization)
class Policy {
  final String id;
  final String planName; // ชื่อแผนประกัน
  final String policyNumber; // เลขที่กรมธรรม์
  final double premium; // เบี้ยประกัน (บาท/ปี)
  final PolicyStatus status;

  const Policy({
    required this.id,
    required this.planName,
    required this.policyNumber,
    required this.premium,
    required this.status,
  });
}

// ส่วนขยายเพื่อแปลงสถานะเป็นข้อความภาษาไทย (กฎทางธุรกิจอยู่ในชั้น Domain)
extension PolicyStatusLabel on PolicyStatus {
  String get label {
    switch (this) {
      case PolicyStatus.active:
        return 'มีผลบังคับ';
      case PolicyStatus.lapsed:
        return 'ขาดอายุ';
      case PolicyStatus.pending:
        return 'รอดำเนินการ';
    }
  }
}
