package com.toriumi.inemuri_guard

import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.app.Service
import android.content.Intent
import android.os.Build
import androidx.core.app.NotificationCompat
import androidx.core.app.ServiceCompat

internal object WatchNotification {
    private const val CHANNEL_ID = "eye_watch"

    fun start(service: Service, id: Int, text: String, type: Int) {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            val manager = service.getSystemService(NotificationManager::class.java)
            if (manager.getNotificationChannel(CHANNEL_ID) == null) {
                val channel = NotificationChannel(
                    CHANNEL_ID,
                    service.getString(R.string.monitor_channel),
                    NotificationManager.IMPORTANCE_LOW
                ).apply {
                    description = service.getString(R.string.monitor_description)
                    setShowBadge(false)
                    enableVibration(false)
                    setSound(null, null)
                }
                manager.createNotificationChannel(channel)
            }
        }
        ServiceCompat.startForeground(service, id, notification(service, text), type)
    }

    fun update(service: Service, id: Int, text: String) {
        service.getSystemService(NotificationManager::class.java)
            .notify(id, notification(service, text))
    }

    private fun notification(service: Service, text: String): android.app.Notification {
        val open = PendingIntent.getActivity(
            service, 0,
            Intent(service, MainActivity::class.java)
                .addFlags(Intent.FLAG_ACTIVITY_SINGLE_TOP),
            PendingIntent.FLAG_IMMUTABLE
        )
        return NotificationCompat.Builder(service, CHANNEL_ID)
            .setContentTitle(service.getString(R.string.app_name))
            .setContentText(text)
            .setSmallIcon(android.R.drawable.ic_menu_view)
            .setOngoing(true)
            .setSilent(true)
            .setPriority(NotificationCompat.PRIORITY_LOW)
            .setVisibility(NotificationCompat.VISIBILITY_SECRET)
            .setContentIntent(open)
            .build()
    }
}
