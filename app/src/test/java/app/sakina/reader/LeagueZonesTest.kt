package app.sakina.reader

import app.sakina.reader.cloud.Leagues
import org.junit.Assert.*
import org.junit.Test

class LeagueZonesTest {
    @Test fun zonesShrinkWithTier() {
        val up = (0..6).map { Leagues.promoteCount(it, 30) }
        assertEquals(up.sorted().reversed(), up)
        assertEquals(15, up[0]); assertEquals(3, up[6])
        assertEquals(0, Leagues.promoteCount(Leagues.TOP, 30))
        assertEquals(0, Leagues.demoteCount(0, 30)); assertEquals(6, Leagues.demoteCount(3, 30))
        assertEquals(0, Leagues.promoteCount(2, 2)); assertEquals(0, Leagues.demoteCount(2, 4))
        for (t in 0..7) for (n in 0..50) assertTrue(Leagues.promoteCount(t, n) + Leagues.demoteCount(t, n) <= n)
    }
}
