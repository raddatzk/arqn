package arqn.editor

import org.junit.jupiter.api.Assertions.assertFalse
import org.junit.jupiter.api.Assertions.assertTrue
import org.junit.jupiter.api.Test

class DescriptionViewTest {
    @Test
    fun `markdown is rendered and known links point to the element`() {
        val html = DescriptionView.html("Fails if **the key** leaks, see [[TS.Known]] and [[TS.Missing]].\n\n- one\n- two") { it == "TS.Known" }
        assertTrue("<strong>the key</strong>" in html, html)
        assertTrue("href=\"arqn:TS.Known\"" in html, html)
        assertTrue("<li>" in html, html)
        assertTrue("[[TS.Missing]]" in html, html)
        assertFalse("arqn:TS.Missing" in html, html)
    }
}
