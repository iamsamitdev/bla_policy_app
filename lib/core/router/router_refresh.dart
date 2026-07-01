import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../features/auth/presentation/controllers/auth_controller.dart';

part 'router_refresh.g.dart';

/// แปลงการเปลี่ยนแปลงของ [AuthController] ให้เป็น [Listenable] ที่ GoRouter ฟังได้
///
/// GoRouter จะคำนวณ redirect ใหม่ก็ต่อเมื่อมี navigation event หรือ listenable แจ้งเตือน
/// ตัวนี้คือ "สะพาน" ที่ทำให้ auth state ของ Riverpod กระตุ้น router ให้ guard ทำงาน
@riverpod
Listenable routerRefresh(RouterRefreshRef ref) {
  final notifier = ValueNotifier<int>(0);
  ref.onDispose(notifier.dispose);
  // ทุกครั้งที่ auth state เปลี่ยน → กระตุ้น notifier ให้ router คำนวณ redirect ใหม่
  ref.listen(authControllerProvider, (_, __) => notifier.value++);
  return notifier;
}
