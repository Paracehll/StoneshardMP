if (scr_globaltile_get("runicKnowledge") == true)
{
    if (!is_execute)
    {
        if (instance_exists(o_RunicStoneRune.targetGem) && o_RunicStoneRune.image_alpha > 0)
        {
            with (o_RunicStoneRune)
            {
                image_speed = 1;
                scr_audio_play_at(452, 520);
            }
            
            with (o_RunicStoneRune.targetGem)
            {
                scr_item_destroy();
                break;
            }
            
            scr_actionsLog(o_RunicStoneRune.Log, [scr_actionsLogGetName(5376)]);
            scr_atr_set_simple("AP", scr_atr("AP") + 1);
            instance_destroy();
            
            with (o_RunicStoneRune)
                event_user(0);
            
            with (o_player)
            {
                with (instance_create_depth(x, y, depth - 1, o_lvlup))
                {
                    sprite_index = s_raisethebanner_impact;
                    image_speed = 1;
                }
            }
            
            scr_globaltile_set("isRunicComplete", true);
        }
        else
        {
            scr_random_speech("runicStonesAltar", 100);
        }
    }
}
else
{
    scr_random_speech("runicStonesAltar", 100);
}
