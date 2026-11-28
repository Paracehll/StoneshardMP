event_inherited();

with (owner)
    is_cast_spell = 1;

with (owner)
    scr_temp_incr_atr("Knockback_Resistance", 200, 1, id, id);

with (o_rock_toss)
{
    if (instance_exists(target))
    {
        point_x = target.x;
        point_y = target.y;
    }
}
