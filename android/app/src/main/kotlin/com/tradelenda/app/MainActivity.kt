package com.tradelenda.app

import android.os.Build
import android.os.Bundle
import android.util.Log
import io.flutter.embedding.android.FlutterFragmentActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.embedding.engine.FlutterEngineCache

class MainActivity: FlutterFragmentActivity() {
    companion object {
        private const val TAG = "MainActivity"
        private const val ENGINE_ID = "main_engine"
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        // Cache the engine only if you need to reuse it from other entry points.
        FlutterEngineCache.getInstance().put(ENGINE_ID, flutterEngine)
    }

    override fun onCreate(savedInstanceState: Bundle?) {
        // Set the enable-software-rendering intent extra early, before super.onCreate
        if (Build.VERSION.SDK_INT <= Build.VERSION_CODES.Q) {
            intent.putExtra("enable-software-rendering", true)
            Log.i(TAG, "Enabling software rendering (SDK ${Build.VERSION.SDK_INT})")
        } else {
            Log.i(TAG, "Using hardware rendering (SDK ${Build.VERSION.SDK_INT})")
        }

        super.onCreate(savedInstanceState)
    }
}
