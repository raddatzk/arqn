package arqn.persistence

import arqn.persistence.ArqnMerge.Resolution
import org.junit.jupiter.api.Assertions.assertEquals
import org.junit.jupiter.api.Test

class MergeDecisionTest {
    private fun decide(base: String?, disk: String?, memory: String?, diskCanon: String? = disk, baseCanon: String? = base) =
        ArqnMerge.decide(base, disk, baseCanon, diskCanon, memory)

    @Test
    fun `unchanged on disk keeps the MPS version`() {
        assertEquals(Resolution.KEEP_MEMORY, decide("a", "a", "b"))
        assertEquals(Resolution.KEEP_MEMORY, decide(null, null, "new in MPS"))
    }

    @Test
    fun `changed only on disk takes the disk version`() {
        assertEquals(Resolution.TAKE_DISK, decide("a", "b", "a"))
        assertEquals(Resolution.TAKE_DISK, decide("a", null, "a"))        // deleted on disk
        assertEquals(Resolution.TAKE_DISK, decide(null, "b", null))       // added on disk
    }

    @Test
    fun `formatting-only differences are not changes in MPS`() {
        // The base file was not canonical; MPS's text equals the base's canonical form.
        assertEquals(Resolution.TAKE_DISK, ArqnMerge.decide("a  ", "b", "a", "b", "a"))
    }

    @Test
    fun `same change on both sides needs no decision`() {
        assertEquals(Resolution.AGREED, decide("a", "b", "b"))
        assertEquals(Resolution.AGREED, decide("a", null, null))
    }

    @Test
    fun `different changes on both sides are a conflict`() {
        assertEquals(Resolution.CONFLICT, decide("a", "b", "c"))
        assertEquals(Resolution.CONFLICT, decide("a", null, "c"))         // deleted on disk, edited in MPS
        assertEquals(Resolution.CONFLICT, decide("a", "b", null))         // edited on disk, deleted in MPS
        assertEquals(Resolution.CONFLICT, decide(null, "b", "c"))         // added on both sides
        assertEquals(Resolution.CONFLICT, decide("a", "broken", "c", diskCanon = null))
    }

    @Test
    fun `an unreadable file changed only on disk is taken over as unreadable`() {
        assertEquals(Resolution.TAKE_DISK, decide("a", "broken", "a", diskCanon = null))
    }
}
