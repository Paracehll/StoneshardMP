event_inherited();

if (instance_exists(o_player))
{
    scr_skill_call_passive(9196, o_player.id);
    scr_skill_call_passive(765, o_player.id);
    scr_skill_electromancy_water(5376);
}
