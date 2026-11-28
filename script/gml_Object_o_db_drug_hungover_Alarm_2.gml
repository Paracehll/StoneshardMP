event_inherited();

with (target)
{
    ds_map_replace(other.data, "Sanity_Change", -0.5);
    ds_map_replace(other.data, "Morale_Change", -0.5);
    ds_map_replace(other.data, "VSN_Bonus", -10);
    ds_map_replace(other.data, "Toxicity_Resistance", -30);
}
