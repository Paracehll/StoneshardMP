if (target == 398 && !scr_dialogue_complete("admirationVigmar00"))
{
    var _exit = true;
    
    with (o_npc_enforcer02d)
    {
        if (scr_tile_distance(target_array[0], 5376) <= 2)
        {
            if (state != "KO" && state != "transition")
            {
                scr_dialogue_start();
            }
            else if (state == "transition")
            {
                with (o_player)
                    scr_random_speech("door_barred", 100, id);
            }
        }
    }
    
    if (_exit)
        exit;
}

if (is_quest)
{
    with (o_player)
        scr_random_speech("exitGuinnelHouse", 100, id);
    
    exit;
}

event_inherited();
