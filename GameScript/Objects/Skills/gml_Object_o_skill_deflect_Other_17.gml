ds_map_replace(data, "Block_Power", math_round(owner.STR));
ds_map_replace(data, "PRR", math_round(0.4 * (owner.Mainhand_Efficiency + owner.Offhand_Efficiency)));
event_inherited();
var kd_reduct;

with (owner)
    kd_reduct = scr_percent_hp(0.25);

maxKD -= math_round(kd_reduct);

if (maxKD < 0)
    maxKD = 0;
