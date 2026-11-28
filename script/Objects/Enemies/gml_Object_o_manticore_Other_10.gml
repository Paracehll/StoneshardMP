jumpCoordsArray = -4;

if (scr_tile_distance(id, 5376) <= 7 && visible && scr_quest_get_progress("questManticore", "questManticore_KillManticore") < 0)
    scr_npc_manticore_start_dialogue();
else if (scr_quest_get_progress("questManticore", "questManticore_KillManticore") == 0)
    event_inherited();

if (scr_instance_exists_item(37))
{
    if (textCount == 0)
    {
        if (HP <= (max_hp * 0.2))
        {
            with (o_player)
                scr_random_speech("essenceAlert", 100, 5376, true);
            
            textCount = 8;
        }
    }
    else
    {
        textCount--;
    }
}
