event_inherited();

with (owner)
    is_cast_spell = 1;

with (owner)
    scr_skill_set_animation(8332, "Shockwawe Start", 1, 0);

with (owner)
    scr_temp_incr_atr("Knockback_Resistance", 200, 1, id, id);

with (o_skill_aoe_zone)
{
    if (main_owner == other.owner)
        instance_create_depth(x, y, 0, o_shockwave_tile);
}
