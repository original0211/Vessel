package com.follow.clash

import com.follow.clash.plugins.SingBoxStopGate
import com.kfusion.singbox.SingBoxStatus
import com.kfusion.singbox.SingBoxVpnService
import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertTrue
import org.junit.Test

class SingBoxStopGateTest {
    // The field failure: the user stop only called stopService, which
    // cannot destroy a system-bound VpnService, so the ledger stayed
    // RUNNING and every disconnect read unconfirmed. The dispatch must
    // send the ACTION_STOP intent on the user path.
    @Test
    fun userStopDispatchesActionStop() {
        var sentAction: String? = null
        var stopServiceCalls = 0
        val dispatched = SingBoxStopGate.dispatch(
            sendStopAction = { sentAction = SingBoxVpnService.ACTION_STOP },
            stopService = { stopServiceCalls++ },
        )
        assertTrue(dispatched)
        assertEquals(SingBoxVpnService.ACTION_STOP, sentAction)
        assertEquals(0, stopServiceCalls)
    }

    @Test
    fun stopServiceIsOnlyTheFallbackWhenDispatchFails() {
        var stopServiceCalls = 0
        val dispatched = SingBoxStopGate.dispatch(
            sendStopAction = { throw IllegalStateException("background start") },
            stopService = { stopServiceCalls++ },
        )
        assertFalse(dispatched)
        assertEquals(1, stopServiceCalls)
    }

    @Test
    fun onlyAStoppedLedgerConfirmsTheStop() {
        fun snapshot(state: SingBoxStatus.State) =
            SingBoxStatus.Snapshot(state, "", 4242, 1_000L)
        assertTrue(SingBoxStopGate.confirmed(snapshot(SingBoxStatus.State.STOPPED)))
        assertFalse(SingBoxStopGate.confirmed(snapshot(SingBoxStatus.State.RUNNING)))
        assertFalse(SingBoxStopGate.confirmed(snapshot(SingBoxStatus.State.STARTING)))
        assertFalse(SingBoxStopGate.confirmed(snapshot(SingBoxStatus.State.FAILED)))
        assertFalse(SingBoxStopGate.confirmed(null))
    }

    @Test
    fun ledgerDetailNamesStateAndPid() {
        val snapshot = SingBoxStatus.Snapshot(
            SingBoxStatus.State.RUNNING,
            "",
            4242,
            1_000L,
        )
        assertEquals("state=RUNNING pid=4242", SingBoxStopGate.ledgerDetail(snapshot))
        assertEquals("state=none pid=-1", SingBoxStopGate.ledgerDetail(null))
    }
}
