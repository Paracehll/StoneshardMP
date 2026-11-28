event_inherited();
var _prr = owner.AGL + owner.PRC;
var _block_power = owner.STR;
var _cta = 10 + owner.PRC;

with (target)
{
    __dsDebuggerMapClear(other.data);
    ds_map_add(other.data, "PRR", _prr);
    ds_map_add(other.data, "Block_Power", (Block_PowerMax * _block_power) / 100);
    ds_map_add(other.data, "CTA", _cta);
    scr_block_restore(1);
}
