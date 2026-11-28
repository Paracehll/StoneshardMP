event_inherited();

with (target)
{
    ds_map_replace(other.data, "Nature_Resistance", 10 * other.stage);
    ds_map_replace(other.data, "Magic_Resistance", 10 * other.stage);
    ds_map_replace(other.data, "CTA", 5 * other.stage);
    ds_map_replace(other.data, "PRR", 10 * other.stage);
    ds_map_replace(other.data, "Block_Power", (Block_PowerMax * 10 * other.stage) / 100);
    ds_map_replace(other.data, "Block_Recovery", 15 * other.stage);
}
