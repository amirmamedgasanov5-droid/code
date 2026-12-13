package app.sakina.reader

import android.content.Context
import android.graphics.*
import kotlin.math.PI
import kotlin.math.abs
import kotlin.math.cos
import kotlin.math.sin

/** Рисует Сакина с предметом в руках и готовит кадры анимации (для виджета и для приложения). */
object SakinArt {
    private val props = mapOf(
        "quran" to R.drawable.p_quran, "moon" to R.drawable.p_moon, "sunrise" to R.drawable.p_sunrise, "sun" to R.drawable.p_sun,
        "star" to R.drawable.p_star, "mosque" to R.drawable.p_mosque, "kaaba" to R.drawable.p_kaaba, "beads" to R.drawable.p_beads,
        "hands" to R.drawable.p_hands, "rain" to R.drawable.p_rain, "fire" to R.drawable.p_fire, "gift" to R.drawable.p_gift,
        "trophy" to R.drawable.p_trophy, "party" to R.drawable.p_party, "tulip" to R.drawable.p_tulip, "leaves" to R.drawable.p_leaves,
        "drop" to R.drawable.p_drop, "tea" to R.drawable.p_tea, "candle" to R.drawable.p_candle, "books" to R.drawable.p_books,
        "pen" to R.drawable.p_pen, "headphones" to R.drawable.p_headphones, "bulb" to R.drawable.p_bulb, "rose" to R.drawable.p_rose,
        "cloud" to R.drawable.p_cloud, "rainbow" to R.drawable.p_rainbow, "blossom" to R.drawable.p_blossom, "medal" to R.drawable.p_medal,
        "heart" to R.drawable.p_heart, "alarm" to R.drawable.p_alarm, "galaxy" to R.drawable.p_galaxy, "lantern" to R.drawable.p_lantern,
        "calendar" to R.drawable.p_calendar, "compass" to R.drawable.p_compass, "pray" to R.drawable.p_pray, "gem" to R.drawable.p_gem,
        "target" to R.drawable.p_target, "herb" to R.drawable.p_herb, "bed" to R.drawable.p_bed,
    )

    fun propRes(m: Moment): Int = props[m.prop] ?: R.drawable.p_heart
    fun faceRes(m: Moment): Int = if (m.sad) R.drawable.sakin_sad else R.drawable.sakin_happy

    private fun decode(ctx: Context, id: Int, target: Int): Bitmap {
        val o = BitmapFactory.Options().apply { inJustDecodeBounds = true }
        BitmapFactory.decodeResource(ctx.resources, id, o)
        var s = 1; while (o.outWidth / (s * 2) >= target) s *= 2
        val b = BitmapFactory.decodeResource(ctx.resources, id, BitmapFactory.Options().apply { inSampleSize = s })
        return Bitmap.createScaledBitmap(b, target, target, true)
    }

    /** [n] кадров зацикленной анимации размером [size]×[size]. */
    fun frames(ctx: Context, m: Moment, size: Int = 300, n: Int = 6): List<Bitmap> {
        val face = decode(ctx, faceRes(m), (size * 0.66f).toInt())
        val prop = decode(ctx, propRes(m), (size * 0.34f).toInt())
        val paint = Paint(Paint.ANTI_ALIAS_FLAG or Paint.FILTER_BITMAP_FLAG)
        return List(n) { i ->
            val t = i.toFloat() / n * 2f * PI.toFloat()
            var dy = 0f; var rot = 0f; var sc = 1f; var sy = 1f; var pdy = sin(t + 1f) * 6f; var prot = sin(t) * 8f
            when (m.anim) {
                'B' -> { val a = abs(sin(t / 2)); dy = -a * size * 0.10f; sy = 1f - (1f - a) * 0.05f }
                'W' -> { rot = sin(t) * 9f; prot = -rot }
                'P' -> { sc = 1f + sin(t) * 0.06f; pdy = -sin(t) * 6f }
                'H' -> { val a = sin(t / 2); dy = -a * a * size * 0.14f; rot = sin(t) * 5f }
                else -> { dy = sin(t) * size * 0.03f; pdy = cos(t) * size * 0.04f; prot = sin(t) * 12f }
            }
            val bmp = Bitmap.createBitmap(size, size, Bitmap.Config.ARGB_8888)
            val c = Canvas(bmp)
            val floorY = size * 0.93f
            // тень
            val shScale = 1f + dy / (size * 0.4f)
            c.drawOval(RectF(size * 0.5f - size * 0.26f * shScale, floorY - size * 0.025f, size * 0.5f + size * 0.26f * shScale, floorY + size * 0.025f), Paint(Paint.ANTI_ALIAS_FLAG).apply { color = 0x33000000 })
            // Сакин
            c.save()
            c.translate(size * 0.42f, floorY + dy)
            c.rotate(rot); c.scale(sc, sc * sy)
            c.drawBitmap(face, -face.width / 2f, -face.height.toFloat(), paint)
            c.restore()
            // предмет
            c.save()
            c.translate(size * 0.78f, size * 0.26f + pdy)
            c.rotate(prot)
            c.drawBitmap(prop, -prop.width / 2f, -prop.height / 2f, paint)
            c.restore()
            bmp
        }
    }
}
