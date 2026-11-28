function scr_npc_greeting()
{
    var _greeting = undefined;
    var _special_greeting = false;
    
    with (owner)
    {
        var _pool = [];
        
        if (is_follower)
        {
            if (time_period == 2 || time_period == 3)
                _greeting = dialogue_get_string("rest_pm");
            else
                _greeting = dialogue_get_string("rest_am");
        }
        else if (scr_npc_get_global_info("is_quest"))
        {
            _greeting = dialogue_get_string("greetingRescued");
        }
        
        if (__is_undefined(_greeting))
        {
            if (scr_globaltile_get("Type") == "Settlement")
            {
                _special_greeting = true;
                
                if (scr_globaltile_situation_exists("dangerousRoads"))
                    array_push(_pool, "greeting_ambushes");
                else if (scr_globaltile_situation_exists("pest"))
                    array_push(_pool, "greeting_pest");
                else if (scr_globaltile_situation_exists("nightmares"))
                    array_push(_pool, "greeting_nightmares");
                else if (is_fair_greeting && time_period < 2 && scr_globaltile_situation_exists("fair"))
                    array_push(_pool, "greeting_fair");
                else
                    _special_greeting = false;
            }
            
            var _hostages = scr_dialogue_contract_get_village_hostages();
            
            if (array_length(_hostages) > 0)
            {
                if ((object_index == o_npc_veg_trader_mannshire && scr_array_contains(_hostages, 4651)) || (object_index == o_npc_osbr_peasantfemale_3 && scr_array_contains(_hostages, 4634)))
                {
                    array_push(_pool, "greetingHostagePeasant");
                    _special_greeting = true;
                }
                else if (scr_globaltile_get("room_type") == "r_Osbrook" && !instance_is(self, 1757) && !(occupation == "elder" || occupation == "innkeeper" || occupation == "hostess" || occupation == "seeker" || occupation == "coachman" || occupation == "guard" || occupation == "guard_sergeant" || occupation == "stableman"))
                {
                    if (scr_array_contains(_hostages, 4661))
                        array_push(_pool, "greetingHostageEmissary");
                }
                else if (object_index == o_npc_peasant_wife_denbrie)
                {
                    if (scr_array_contains(_hostages, 9501))
                    {
                        array_push(_pool, "greetingHostageSon");
                        _special_greeting = true;
                    }
                    
                    if (scr_array_contains(_hostages, 1149))
                    {
                        array_push(_pool, "greetingHostagePeasant");
                        _special_greeting = true;
                    }
                }
                else if (object_index == o_npc_worker03_denbrie && scr_array_contains(_hostages, 8996))
                {
                    array_push(_pool, "greetingHostageWorker");
                    _special_greeting = true;
                }
            }
            
            var _pool_size = array_length(_pool);
            
            if (!_special_greeting || _pool_size == 0)
            {
                if (state != "work" || is_rest)
                {
                    if (time_period == 2 || time_period == 3)
                        array_push(_pool, "rest_pm");
                    else
                        array_push(_pool, "rest_am");
                }
                else
                {
                    array_push(_pool, "greeting");
                }
                
                _pool_size++;
            }
            
            if (_pool_size != 0)
            {
                if (_pool_size > 1)
                    _greeting = dialogue_get_string(_pool[irandom(_pool_size - 1)]);
                else
                    _greeting = dialogue_get_string(_pool[0]);
                
                if (__is_undefined(_greeting))
                    _greeting = dialogue_get_string("greeting");
            }
        }
    }
    
    if (is_string(_greeting))
        return scr_dialog_text_choose_gender(_greeting);
    
    return "N/A";
}

function scr_npc_vigmar_choose_greeting()
{
    if (!scr_dialogue_complete("vigmar_welcome"))
    {
        scr_dialogue_complete("vigmar_welcome", true);
        text = scr_dialog_text_choose_gender(ds_map_find_value(owner.questions_map, "vigmar_welcome"));
    }
    else if (scr_globalFraction("GrandMagistrate", "Crime_State") > 0)
    {
        text = scr_dialog_text_choose_gender(ds_map_find_value(owner.questions_map, "vigmar_greeting_lawbreaker"));
    }
    else
    {
        scr_npc_greeting();
    }
}

function scr_npc_inkeeeper_sentinal_choose_greeting()
{
}

function scr_npc_MedicineLecturerUNI_greeting()
{
    var _greating = __dsDebuggerListCreate();
    
    with (owner)
        other.text = scr_choose_contract_dialog(_greating);
    
    _greating = __dsDebuggerListDestroy(_greating);
}
