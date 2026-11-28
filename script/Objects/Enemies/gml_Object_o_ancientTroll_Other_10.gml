if (instance_exists(o_player))
    target = o_player.id;

if (state == "move_to_start" && !place_meeting(x, y, o_trollBehaviourReturnTrigger))
{
    if (is_damage_taken || scr_tile_distance_xy(x, y, xstart, ystart) <= 5)
    {
        state = "attack";
        alarmPercent = 100;
    }
}

scr_hearing_noise_update("troll", id);
event_inherited();

if (instance_exists(o_trollAgroStart))
{
    if (!o_trollAgroStart.throllAltStart && scr_tile_distance_min(id, 5376) <= 5 && !ai_is_on)
        postTakeDamage();
}
