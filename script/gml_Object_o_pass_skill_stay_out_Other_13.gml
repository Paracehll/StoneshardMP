event_inherited();

if (is_open && instance_exists(owner))
{
    if (is_enemy_skill || scr_is_weapon_type_any_hand("spear"))
    {
        if (owner != target)
        {
            with (target)
            {
                if (scr_tile_distance_xy(xx, yy, other.owner.x, other.owner.y) == 1)
                    scr_effect_update(7978, id, 4, 2);
            }
        }
    }
    
    target = -4;
}
