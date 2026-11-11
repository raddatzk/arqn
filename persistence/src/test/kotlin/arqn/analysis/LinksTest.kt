package arqn.analysis

import org.junit.jupiter.api.Assertions.assertEquals
import org.junit.jupiter.api.Assertions.assertNull
import org.junit.jupiter.api.Test

class LinksTest {
    @Test
    fun `links are the names in double brackets, each once`() {
        val text = "Fails if the key is extracted, see [[TS.Lock.KeyExtraction]].\nAlso [[ AS.BLE.Sniff ]] and [[TS.Lock.KeyExtraction]]."
        assertEquals(listOf("TS.Lock.KeyExtraction", "AS.BLE.Sniff"), Links.names(text))
        assertEquals(emptyList<String>(), Links.names("[single] [[]] [[broken\nline]] and no links"))
        assertEquals(emptyList<String>(), Links.names(null))
    }

    @Test
    fun `an open link before the caret gives what has been typed`() {
        assertEquals("TS.Lo", Links.openPrefix("see [[TS.Lo", 11))
        assertEquals("", Links.openPrefix("see [[", 6))
        assertEquals("TS", Links.openPrefix("see [[TS]] and", 8))
        assertNull(Links.openPrefix("see [[TS]] and", 14))
        assertNull(Links.openPrefix("see [[a\nb", 9))
        assertNull(Links.openPrefix("[", 1))
    }

    @Test
    fun `the link under the caret, brackets included`() {
        val text = "see [[TS.A]] and [[AS.B]]"
        assertEquals("TS.A", Links.at(text, 4))
        assertEquals("TS.A", Links.at(text, 8))
        assertEquals("TS.A", Links.at(text, 12))
        assertNull(Links.at(text, 14))
        assertEquals("AS.B", Links.at(text, 20))
    }
}
