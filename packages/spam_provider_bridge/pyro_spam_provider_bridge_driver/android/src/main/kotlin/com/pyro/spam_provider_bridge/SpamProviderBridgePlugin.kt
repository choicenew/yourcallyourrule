package com.pyro.spam_provider_bridge

import android.os.Handler
import android.os.Looper
import io.flutter.embedding.engine.plugins.FlutterPlugin
import io.flutter.plugin.common.MethodChannel
import java.util.concurrent.CountDownLatch
import java.util.concurrent.TimeUnit
import java.util.concurrent.atomic.AtomicReference

/**
 * Flutter plugin bridging [OmniSimSpamContentProvider] to the Dart
 * `SpamProviderBridgeHub` via `MethodChannel`.
 *
 * Uses a strict 800ms fail-open timeout on synchronous `ContentProvider.query`
 * calls so incoming call screening is never blocked.
 */
class SpamProviderBridgePlugin : FlutterPlugin, OmniSimSpamContentProvider.Delegate {
    private var channel: MethodChannel? = null
    private val mainHandler = Handler(Looper.getMainLooper())

    override fun onAttachedToEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        channel = MethodChannel(binding.binaryMessenger, CHANNEL_NAME)
        OmniSimSpamContentProvider.setDelegate(this)
    }

    override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        OmniSimSpamContentProvider.setDelegate(null)
        channel = null
    }

    override fun queryNumber(
        number: String,
        simSlot: Int?,
    ): OmniSimSpamContentProvider.Result? {
        val ch = channel ?: return null
        // Avoid deadlocking if somehow invoked directly on the main thread.
        if (Looper.myLooper() == Looper.getMainLooper()) return null

        val latch = CountDownLatch(1)
        val resultRef = AtomicReference<OmniSimSpamContentProvider.Result?>(null)
        val args = hashMapOf<String, Any?>(
            "number" to number,
            "sim_slot" to simSlot,
        )

        mainHandler.post {
            ch.invokeMethod("queryNumber", args, object : MethodChannel.Result {
                override fun success(result: Any?) {
                    val map = result as? Map<*, *>
                    if (map != null) {
                        resultRef.set(
                            OmniSimSpamContentProvider.Result(
                                verdict = map["verdict"]?.toString() ?: "unknown",
                                label = map["label"]?.toString(),
                                score = (map["score"] as? Number)?.toInt() ?: 0,
                                source = map["source"]?.toString() ?: "yourcallyourrule",
                            ),
                        )
                    }
                    latch.countDown()
                }

                override fun error(errorCode: String, errorMessage: String?, errorDetails: Any?) {
                    latch.countDown()
                }

                override fun notImplemented() {
                    latch.countDown()
                }
            })
        }

        latch.await(QUERY_TIMEOUT_MS, TimeUnit.MILLISECONDS)
        return resultRef.get()
    }

    override fun submitLabel(
        number: String,
        verdict: String,
        label: String?,
        note: String?,
        simSlot: Int?,
        reporter: String,
    ): Boolean {
        val ch = channel ?: return false
        val args = hashMapOf<String, Any?>(
            "number" to number,
            "verdict" to verdict,
            "label" to label,
            "note" to note,
            "sim_slot" to simSlot,
            "reporter" to reporter,
        )
        mainHandler.post {
            ch.invokeMethod("submitLabel", args)
        }
        return true
    }

    companion object {
        const val CHANNEL_NAME = "com.pyro.spam_provider_bridge/channel"
        private const val QUERY_TIMEOUT_MS = 800L
    }
}
