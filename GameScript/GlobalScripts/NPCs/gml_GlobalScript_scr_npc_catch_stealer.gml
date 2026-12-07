function scr_npc_catch_stealer()
{
    var _is_visible = false;
    var _npc = scr_instance_nearest_npc_smart_all();
    
    if (_npc)
    {
        if (instance_exists(o_player))
        {
            if (scr_enemy_line_of_sight(_npc, o_player.x div 26, o_player.y div 26, _npc.los_flags))
            {
                var _owner = scr_glmap_getOwnerLocation();
                var _fraction = scr_globaltile_get("Fraction", _owner.x, _owner.y);
                scr_globalFractionSetCrime(_fraction, scr_globalFraction(_fraction, "Crime Status") + max(math_round(base_price / 100), 1), math_round(-100 - (base_price * 5)), math_round((base_price * 2) + 100), "thievery");
                
                with (_npc)
                    scr_random_speech(voice_tag_crimeTheft, 100, _npc, true);
                
                with (o_npc_guard)
                {
                    if (is_neutral && state != "transition")
                    {
                        state = "idle";
                        scr_update_FSM_NPC();
                        scr_setside(5376);
                        scr_stateMoveToPlayer();
                    }
                }
            }
        }
    }
}
