package com.tija.tijapp

import android.content.pm.PackageManager
import android.os.Build
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.security.MessageDigest

class MainActivity : FlutterActivity() {
    private val CHANNEL = "com.tija.tijapp/sha_key"

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL)
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "getSha1" -> {
                        val sha1 = getSignatureHash("SHA1")
                        result.success(sha1)
                    }
                    "getSha256" -> {
                        val sha256 = getSignatureHash("SHA256")
                        result.success(sha256)
                    }
                    else -> result.notImplemented()
                }
            }
    }

    private fun getSignatureHash(algorithm: String): String {
        try {
            val packageInfo = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
                packageManager.getPackageInfo(
                    packageName,
                    PackageManager.PackageInfoFlags.of(PackageManager.GET_SIGNATURES.toLong())
                )
            } else {
                @Suppress("DEPRECATION")
                packageManager.getPackageInfo(packageName, PackageManager.GET_SIGNATURES)
            }

            val signatures = packageInfo.signatures
            if (signatures != null && signatures.isNotEmpty()) {
                val cert = signatures[0].toByteArray()
                val md = MessageDigest.getInstance(algorithm)
                val publicKey = md.digest(cert)
                val hexString = StringBuilder()
                for (b in publicKey) {
                    val hex = Integer.toHexString(0xff and b.toInt())
                    if (hex.length == 1) hexString.append('0')
                    hexString.append(hex)
                }
                return hexString.toString().uppercase()
            }
        } catch (e: Exception) {
            e.printStackTrace()
        }
        return ""
    }
}
