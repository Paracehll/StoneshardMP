event_inherited();

if (instance_exists(owner))
{
    with (o_proselyte)
    {
        if (id != owner && scr_tile_distance(id, other.owner) <= VSN)
        {
            scr_temp_incr_atr("Weapon_Damage", 9, 1, id, id);
            scr_temp_incr_atr("Hit_Chance", 9, 1, id, id);
            scr_temp_incr_atr("Damage_Received", -9, 1, id, id);
        }
    }
}
