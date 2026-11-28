event_inherited();

if (instance_exists(target))
{
    var _block_power = target.Block_PowerMax;
    ds_map_replace(data, "PRR", -10 * stage);
    ds_map_replace(data, "Block_Power", -0.15 * _block_power * stage);
    ds_map_replace(data, "Block_Recovery", -10 * stage);
}
