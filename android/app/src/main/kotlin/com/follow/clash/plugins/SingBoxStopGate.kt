package com.follow.clash.plugins

import com.kfusion.singbox.SingBoxStatus

// stopService cannot destroy a system-bound VpnService; only ACTION_STOP
// makes the service write STOPPED to the ledger.
object SingBoxStopGate {
    fun dispatch(sendStopAction: () -> Unit, stopService: () -> Unit): Boolean {
        if (runCatching(sendStopAction).isSuccess) return true
        runCatching(stopService)
        return false
    }

    fun confirmed(snapshot: SingBoxStatus.Snapshot?): Boolean =
        snapshot?.state == SingBoxStatus.State.STOPPED

    fun ledgerDetail(snapshot: SingBoxStatus.Snapshot?): String =
        "state=${snapshot?.state?.name ?: "none"} pid=${snapshot?.pid ?: -1}"
}
