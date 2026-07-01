package com.example.bla_policy_companion

import android.os.Build
import androidx.biometric.BiometricManager
import androidx.biometric.BiometricPrompt
import androidx.core.content.ContextCompat
import io.flutter.embedding.android.FlutterFragmentActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.util.concurrent.Executor

/**
 * ฝั่ง Native Android (Kotlin) ของ Platform Channel
 *
 * รับ method call จากฝั่ง Dart (DeviceInfoService) ผ่าน channel ชื่อเดียวกัน
 * "com.bla.policy/device"
 */
class MainActivity : FlutterFragmentActivity() {
    private val channelName = "com.bla.policy/device"

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, channelName)
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "getDeviceId" -> {
                        result.success("ANDROID-${Build.MODEL}-${Build.ID}")
                    }
                    "authenticateBiometric" -> {
                        // ==== โค้ดเก่า (Mock) ====
                        // result.success(true)
                        // ==========================

                        // ==== โค้ดจริง: ใช้ BiometricPrompt ====
                        authenticateWithBiometric(result)
                    }
                    else -> result.notImplemented()
                }
            }
    }

    /**
     * แสดง BiometricPrompt ให้ผู้ใช้ยืนยันตัวตนด้วยลายนิ้วมือหรือใบหน้า
     */
    private fun authenticateWithBiometric(result: MethodChannel.Result) {
        // ตรวจสอบว่าอุปกรณ์รองรับ biometric หรือไม่
        val biometricManager = BiometricManager.from(this)
        when (biometricManager.canAuthenticate(BiometricManager.Authenticators.BIOMETRIC_STRONG)) {
            BiometricManager.BIOMETRIC_SUCCESS -> {
                // รองรับ → แสดง prompt
                showBiometricPrompt(result)
            }
            BiometricManager.BIOMETRIC_ERROR_NO_HARDWARE -> {
                result.error("NO_HARDWARE", "อุปกรณ์ไม่มีเซ็นเซอร์ biometric", null)
            }
            BiometricManager.BIOMETRIC_ERROR_HW_UNAVAILABLE -> {
                result.error("HW_UNAVAILABLE", "เซ็นเซอร์ biometric ไม่พร้อมใช้งาน", null)
            }
            BiometricManager.BIOMETRIC_ERROR_NONE_ENROLLED -> {
                result.error("NONE_ENROLLED", "ยังไม่ได้ลงทะเบียนลายนิ้วมือหรือใบหน้า", null)
            }
            else -> {
                result.error("UNKNOWN", "ไม่สามารถใช้งาน biometric ได้", null)
            }
        }
    }

    /**
     * แสดง BiometricPrompt dialog
     */
    private fun showBiometricPrompt(result: MethodChannel.Result) {
        val executor: Executor = ContextCompat.getMainExecutor(this)

        val biometricPrompt = BiometricPrompt(this, executor,
            object : BiometricPrompt.AuthenticationCallback() {
                override fun onAuthenticationError(errorCode: Int, errString: CharSequence) {
                    super.onAuthenticationError(errorCode, errString)
                    // ผู้ใช้กดยกเลิก หรือเกิด error
                    result.success(false)
                }

                override fun onAuthenticationSucceeded(authResult: BiometricPrompt.AuthenticationResult) {
                    super.onAuthenticationSucceeded(authResult)
                    // ยืนยันตัวตนสำเร็จ
                    result.success(true)
                }

                override fun onAuthenticationFailed() {
                    super.onAuthenticationFailed()
                    // ลายนิ้วมือไม่ตรง แต่ยังให้ลองใหม่ได้ (ไม่ต้อง result ที่นี่)
                }
            })

        val promptInfo = BiometricPrompt.PromptInfo.Builder()
            .setTitle("ยืนยันตัวตนเพื่อเข้าสู่ระบบ")
            .setSubtitle("สแกนลายนิ้วมือหรือใบหน้าของคุณ")
            .setNegativeButtonText("ยกเลิก")
            .build()

        biometricPrompt.authenticate(promptInfo)
    }
}
