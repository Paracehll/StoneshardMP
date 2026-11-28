event_inherited();

if (instance_exists(o_player) && is_open)
{
    if (scr_instance_exists_in_list(6057, o_player.buffs))
        scr_modifier_change(5376, 6057, 20, 1500);
}
