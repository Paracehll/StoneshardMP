if (is_activate && instance_exists(o_BlackTablet_ritual_controller) && instance_exists(c_ghoul) && instance_exists(o_player))
{
    if (turns > 0 || place_meeting(x, y, c_ghoul))
    {
        var _side = side;
        var _success = false;
        
        with (o_npc_undertaker_RC)
        {
            if (state == "KO")
                continue;
            
            if (is_visible(id))
            {
                if (!other.turns)
                    other.turns = 10;
                
                scr_dialogue_start("crossroad_gravedigger_wave", 
                {
                    SpawnSide: _side
                });
                scr_setside(other.id);
                _success = true;
            }
        }
        
        if (_success)
        {
            with (o_BlackTablet_ghoul_grimms_bark_zone)
            {
                is_activate = false;
                turns = 0;
            }
            
            scr_dialogue_complete("__grimms_bark", true);
            is_activate = false;
        }
    }
}
