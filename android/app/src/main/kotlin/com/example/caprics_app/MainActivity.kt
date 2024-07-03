package com.example.caprics_app

import io.flutter.embedding.android.FlutterActivity

class MainActivity : FlutterActivity() {

    private val CHANNEL = "com.example.dataChannel"

//    override fun configureFlutterEngine(@NonNull flutterEngine: FlutterEngine) {
//        super.configureFlutterEngine(flutterEngine)
//
//        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL).setMethodCallHandler { call, result ->
//            if (call.method == "sendData") {
//                // Handle incoming method call, e.g., send data back to Flutter
//                val key = call.argument<String>("key")
//                val value = "Data received from Kotlin" // Process your data here
//                result.success(value) // Return data to Flutter
//            } else {
//                result.notImplemented()
//            }
//        }
//    }
}
