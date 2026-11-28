if (interact_id == -4)
    interact_id = scr_findNearestInstanceDepthExt(global.guiMouseX, global.guiMouseY, 4018, 8074);

var _success = false;

with (interact_id)
{
    if (image_alpha == 1 && o_player.all_money >= repair_cost)
    {
        var _max_dur = ds_map_find_value(data, "MaxDuration");
        ds_map_replace(data, "MaxDuration", math_round(_max_dur + (_max_dur * 0.25)));
        var _mat = ds_map_find_value(data, "Material");
        var _snd = 487;
        
        if (_mat == "cloth")
            _snd = 681;
        else if (_mat == "wood")
            _snd = 697;
        
        audio_play_sound(_snd, 4, 0);
        scr_gold_add_npc(repair_cost);
        scr_characterGoldSpend("spentRepair", repair_cost);
        image_alpha = 0.25;
        sh_diss = 200;
        
        if (inmouse)
        {
            scr_guiInteractiveEventPerform(id, 1);
            scr_guiInteractiveEventPerform(id, 0);
        }
        
        _success = true;
    }
}

if (_success)
{
    with (o_player)
        scr_atr_calc(id);
    
    event_user(0);
    event_user(10);
    scr_characterStatsUpdateAdd("ingenuityDarrel", 1);
}

interact_id = -4;
