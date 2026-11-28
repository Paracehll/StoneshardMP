if (instance_exists(o_player))
{
    var param = o_player.Weapon_Damage - 25;
    ds_map_replace(data, "Weapon_Damage", param);
    damage = (scr_inv_param("DMG") * param) / 100;
}

event_inherited();
