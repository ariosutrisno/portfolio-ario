package com.example.portofolio

import android.content.ActivityNotFoundException
import android.content.Intent
import android.net.Uri
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        val prefs = getPreferences(MODE_PRIVATE)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "portofolio/links")
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "readDark" -> result.success(prefs.getBoolean("dark", false))
                    "writeDark" -> {
                        prefs.edit().putBoolean("dark", call.arguments == true).apply()
                        result.success(null)
                    }
                    "openLink" -> {
                        val uri = Uri.parse(call.arguments as? String ?: "")
                        if (uri.scheme !in listOf("https", "mailto")) {
                            result.success(false)
                        } else try {
                            startActivity(Intent(Intent.ACTION_VIEW, uri))
                            result.success(true)
                        } catch (_: ActivityNotFoundException) {
                            result.success(false)
                        }
                    }
                    else -> result.notImplemented()
                }
            }
    }
}
