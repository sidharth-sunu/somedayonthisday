package com.example.someday_on_this_day

import android.app.PendingIntent
import android.appwidget.AppWidgetManager
import android.appwidget.AppWidgetProvider
import android.content.Context
import android.content.Intent
import android.content.SharedPreferences
import android.util.Log
import android.widget.RemoteViews
import org.json.JSONArray
import org.json.JSONObject

class FactWidgetProvider : AppWidgetProvider() {
    override fun onUpdate(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetIds: IntArray
    ) {
        for (appWidgetId in appWidgetIds) {
            updateAppWidget(context, appWidgetManager, appWidgetId)
        }
    }

    companion object {
        fun updateAppWidget(
            context: Context,
            appWidgetManager: AppWidgetManager,
            appWidgetId: Int
        ) {
            val views = RemoteViews(context.packageName, R.layout.fact_widget)

            val options = appWidgetManager.getAppWidgetOptions(appWidgetId)
            val minWidth = options.getInt(AppWidgetManager.OPTION_APPWIDGET_MIN_WIDTH, 0)
            val visibleFacts = when {
                minWidth >= 280 -> 3
                minWidth >= 210 -> 2
                else -> 1
            }

            val factsJson = try {
                context.openFileInput("widget_facts.json").bufferedReader().use { it.readText() }
            } catch (e: Exception) {
                null
            }

            val finalFactsJson = factsJson ?: readFallbackFacts(context)

            if (finalFactsJson != null) {
                try {
                    val factsArray = JSONArray(finalFactsJson)
                    if (factsArray.length() > 0) {
                        val factObj = factsArray.getJSONObject(0)
                        val year = factObj.optInt("year", 0)
                        val description = factObj.optString("description", "No fact available")
                        views.setTextViewText(R.id.fact_text, "$year - $description")
                    } else {
                        views.setTextViewText(R.id.fact_text, "No facts available")
                    }
                } catch (e: Exception) {
                    Log.e("FactWidgetProvider", "Failed to parse facts JSON", e)
                    views.setTextViewText(R.id.fact_text, "Unable to load facts")
                }
            } else {
                views.setTextViewText(R.id.fact_text, "Open app to load facts")
            }

            val intent = Intent(context, MainActivity::class.java)
            val pendingIntent = PendingIntent.getActivity(
                context,
                0,
                intent,
                PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
            )
            views.setOnClickPendingIntent(R.id.widget_root, pendingIntent)

            appWidgetManager.updateAppWidget(appWidgetId, views)
        }

        private fun setEmptyState(views: RemoteViews) {
            views.setTextViewText(R.id.fact_text, "Open app to load facts")
            views.setTextViewText(R.id.fact_footer, "Tap to open app")
        }

        private fun readFallbackFacts(context: Context): String? {
            return try {
                val prefs = context.getSharedPreferences("FlutterSharedPreferences", Context.MODE_PRIVATE)
                prefs.getString("facts_today", null)
            } catch (e: Exception) {
                null
            }
        }
    }
}
