package com.pyro.spam_provider_bridge

import android.content.ContentProvider
import android.content.ContentValues
import android.content.Context
import android.database.Cursor
import android.database.MatrixCursor
import android.net.Uri
import org.json.JSONObject

/**
 * Standard `omnisim.spam.v1` exported Android ContentProvider.
 *
 * - Query:  `content://<authority>/v1/check?number=<num>&sim=<slot>`
 *   Returns a 1-row cursor with columns: `verdict`, `label`, `score`, `source`.
 * - Insert: `content://<authority>/v1/label`
 *   Accepts `ContentValues`: `number`, `verdict`, `label`, `note`, `sim_slot`, `reporter`.
 *   Persists locally in SharedPreferences so cold-start lookups work even before
 *   the Flutter engine finishes attaching, and forwards to the live delegate when ready.
 *
 * Fails open (`unknown`) on missing data, timeout, or errors so real calls never drop.
 */
class OmniSimSpamContentProvider : ContentProvider() {

    interface Delegate {
        fun queryNumber(number: String, simSlot: Int?): Result?
        fun submitLabel(
            number: String,
            verdict: String,
            label: String?,
            note: String?,
            simSlot: Int?,
            reporter: String,
        ): Boolean
    }

    data class Result(
        val verdict: String,
        val label: String?,
        val score: Int,
        val source: String,
    )

    companion object {
        const val PREFS_NAME = "omnisim_spam_labels"
        const val PATH_CHECK = "/v1/check"
        const val PATH_LABEL = "/v1/label"
        const val MIME_ITEM = "vnd.android.cursor.item/vnd.omnisim.spam"

        val COLUMNS = arrayOf("verdict", "label", "score", "source")

        @Volatile
        private var delegate: Delegate? = null

        fun setDelegate(value: Delegate?) {
            delegate = value
        }

        fun normalizeNumber(raw: String?): String {
            if (raw.isNullOrEmpty()) return ""
            val sb = StringBuilder(raw.length)
            for (ch in raw) {
                if (ch in '0'..'9' || ch == '+') {
                    sb.append(ch)
                }
            }
            return sb.toString()
        }

        private fun prefsKey(number: String, simSlot: Int?): String {
            return if (simSlot != null) "sim:$simSlot:$number" else "all:$number"
        }
    }

    override fun onCreate(): Boolean = true

    override fun query(
        uri: Uri,
        projection: Array<out String>?,
        selection: String?,
        selectionArgs: Array<out String>?,
        sortOrder: String?,
    ): Cursor {
        val cursor = MatrixCursor(COLUMNS, 1)
        val path = uri.path ?: ""
        if (path != PATH_CHECK && !path.endsWith(PATH_CHECK)) {
            cursor.addRow(arrayOf<Any?>("unknown", null, 0, "yourcallyourrule"))
            return cursor
        }

        val number = normalizeNumber(uri.getQueryParameter("number"))
        val simSlot = uri.getQueryParameter("sim")?.toIntOrNull()
        if (number.isEmpty()) {
            cursor.addRow(arrayOf<Any?>("unknown", null, 0, "yourcallyourrule"))
            return cursor
        }

        // 1. Live Flutter delegate (if engine is attached and responds within timeout).
        val live = try {
            delegate?.queryNumber(number, simSlot)
        } catch (_: Throwable) {
            null
        }
        if (live != null && live.verdict != "unknown") {
            cursor.addRow(arrayOf<Any?>(live.verdict, live.label, live.score, live.source))
            return cursor
        }

        // 2. Cold-start / persisted local label fallback (SharedPreferences).
        val stored = readStoredLabel(number, simSlot)
        if (stored != null) {
            cursor.addRow(arrayOf<Any?>(stored.verdict, stored.label, stored.score, stored.source))
            return cursor
        }

        // 3. Fail open.
        cursor.addRow(arrayOf<Any?>("unknown", null, 0, live?.source ?: "yourcallyourrule"))
        return cursor
    }

    override fun insert(uri: Uri, values: ContentValues?): Uri? {
        val path = uri.path ?: ""
        if ((path != PATH_LABEL && !path.endsWith(PATH_LABEL)) || values == null) {
            return null
        }

        val number = normalizeNumber(values.getAsString("number"))
        if (number.isEmpty()) return null

        val verdict = (values.getAsString("verdict") ?: "unknown").trim().lowercase()
        val label = values.getAsString("label")
        val note = values.getAsString("note")
        val simSlot = values.getAsInteger("sim_slot")
            ?: values.getAsString("sim_slot")?.toIntOrNull()
        val reporter = values.getAsString("reporter") ?: "external"

        writeStoredLabel(number, simSlot, verdict, label, note, reporter)
        try {
            delegate?.submitLabel(number, verdict, label, note, simSlot, reporter)
        } catch (_: Throwable) {
            // Persisted locally already; do not break caller IPC.
        }

        return Uri.withAppendedPath(uri, Uri.encode(number))
    }

    override fun update(
        uri: Uri,
        values: ContentValues?,
        selection: String?,
        selectionArgs: Array<out String>?,
    ): Int {
        return if (insert(uri, values) != null) 1 else 0
    }

    override fun delete(
        uri: Uri,
        selection: String?,
        selectionArgs: Array<out String>?,
    ): Int = 0

    override fun getType(uri: Uri): String = MIME_ITEM

    private fun readStoredLabel(number: String, simSlot: Int?): Result? {
        val ctx = context ?: return null
        val prefs = ctx.getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE)
        val raw = (if (simSlot != null) prefs.getString(prefsKey(number, simSlot), null) else null)
            ?: prefs.getString(prefsKey(number, null), null)
            ?: return null
        return try {
            val json = JSONObject(raw)
            val verdict = json.optString("verdict", "unknown")
            val score = if (verdict == "block") 95 else if (verdict == "silence") 70 else 0
            Result(
                verdict = verdict,
                label = if (json.has("label") && !json.isNull("label")) json.getString("label") else null,
                score = score,
                source = json.optString("source", "yourcallyourrule_local"),
            )
        } catch (_: Throwable) {
            null
        }
    }

    private fun writeStoredLabel(
        number: String,
        simSlot: Int?,
        verdict: String,
        label: String?,
        note: String?,
        reporter: String,
    ) {
        val ctx = context ?: return
        val prefs = ctx.getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE)
        val json = JSONObject().apply {
            put("number", number)
            put("verdict", verdict)
            if (label != null) put("label", label)
            if (note != null) put("note", note)
            if (simSlot != null) put("sim_slot", simSlot)
            put("reporter", reporter)
            put("source", "yourcallyourrule_local")
        }
        prefs.edit().putString(prefsKey(number, simSlot), json.toString()).apply()
    }
}
