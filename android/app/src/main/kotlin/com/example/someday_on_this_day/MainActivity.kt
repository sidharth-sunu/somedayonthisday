package com.example.someday_on_this_day

import android.appwidget.AppWidgetManager
import android.content.ComponentName
import android.content.Context
import android.util.Log
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
  private val CHANNEL = "com.example.someday_on_this_day/widget"

  override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
    super.configureFlutterEngine(flutterEngine)
    MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL).setMethodCallHandler { call, result ->
      when (call.method) {
        "saveWidgetData" -> {
          val factsJson = call.argument<String>("factsToday")
          try {
            Log.d("MainActivity", "saveWidgetData called, json length=${factsJson?.length ?: 0}")
            if (factsJson != null) {
              applicationContext.openFileOutput("widget_facts.json", Context.MODE_PRIVATE).use {
                it.write(factsJson.toByteArray())
              }
              Log.d("MainActivity", "widget_facts.json written successfully")
            } else {
              Log.w("MainActivity", "saveWidgetData received null factsJson")
            }
            refreshWidgets()
            result.success(true)
          } catch (e: Exception) {
            Log.e("MainActivity", "Error writing widget_facts.json", e)
            result.error("io_error", "Failed to write widget_facts.json: ${e.message}", null)
          }
        }
        else -> result.notImplemented()
      }
    }
  }

  private fun refreshWidgets() {
    val appWidgetManager = AppWidgetManager.getInstance(applicationContext)
    val thisWidget = ComponentName(applicationContext, FactWidgetProvider::class.java)
    val appWidgetIds = appWidgetManager.getAppWidgetIds(thisWidget)
    for (appWidgetId in appWidgetIds) {
      FactWidgetProvider.updateAppWidget(applicationContext, appWidgetManager, appWidgetId)
    }
  }
}
