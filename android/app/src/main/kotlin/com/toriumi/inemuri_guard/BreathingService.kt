package com.toriumi.inemuri_guard

import android.app.Service
import android.content.Intent
import android.content.pm.ServiceInfo
import android.os.IBinder
import android.util.Log

/** Keeps the Flutter microphone stream eligible to record in the background. */
class BreathingService : Service() {
    companion object {
        const val EXTRA_TEXT = "text"
        private const val NOTIFICATION_ID = 4712
        private const val TAG = "BreathingService"
    }

    override fun onBind(intent: Intent?): IBinder? = null

    override fun onStartCommand(intent: Intent?, flags: Int, startId: Int): Int {
        val text = intent?.getStringExtra(EXTRA_TEXT) ?: getString(R.string.monitor_running)
        try {
            WatchNotification.start(
                this, NOTIFICATION_ID, text, ServiceInfo.FOREGROUND_SERVICE_TYPE_MICROPHONE
            )
        } catch (e: SecurityException) {
            Log.w(TAG, "Foreground microphone service could not start", e)
            stopSelf()
        } catch (e: IllegalStateException) {
            Log.w(TAG, "Foreground microphone service could not start", e)
            stopSelf()
        }
        return START_NOT_STICKY
    }
}
