package app.sakina.reader

import android.content.Context
import android.content.Intent
import android.net.Uri
import android.os.Build
import android.widget.Toast

/** Письмо в поддержку: открывается почтовое приложение с готовой темой и сведениями об устройстве. Ничего не отправляется само. */
object Support {
    const val EMAIL = "amirmamedgasanov5@gmail.com"

    fun write(ctx: Context) {
        val ver = try { ctx.packageManager.getPackageInfo(ctx.packageName, 0).versionName } catch (_: Exception) { "?" }
        val body = "\n\n\n— Напишите вопрос или проблему выше —\nСакина $ver, Android ${Build.VERSION.RELEASE}, ${Build.MANUFACTURER} ${Build.MODEL}"
        val i = Intent(Intent.ACTION_SENDTO).apply {
            data = Uri.parse("mailto:")
            putExtra(Intent.EXTRA_EMAIL, arrayOf(EMAIL))
            putExtra(Intent.EXTRA_SUBJECT, "Сакина: обращение в поддержку")
            putExtra(Intent.EXTRA_TEXT, body)
            addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
        }
        try { ctx.startActivity(i) } catch (_: Exception) {
            Toast.makeText(ctx, "Нет почтового приложения. Напишите на $EMAIL", Toast.LENGTH_LONG).show()
        }
    }
}
