function scr_block_restore(arg0)
{
    var _restore_value = clamp(Block_RecoveryStatus + arg0, 0, 1);
    Block_RecoveryStatus = _restore_value;
    Block_Power = math_round(Block_PowerMax * Block_RecoveryStatus);
}
