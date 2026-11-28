event_inherited();

with (owner)
{
    var _percent_hp = scr_percent_hp(0.01);
    scr_temp_incr_atr("Weapon_Damage", -_percent_hp, 1, id, id);
    scr_temp_incr_atr("Magic_Power", -_percent_hp, 1, id, id);
}
