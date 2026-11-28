function scr_restore_mp(arg0, arg1, arg2 = "N/A")
{
    with (arg0)
    {
        if (object_is(object_index, 3804))
        {
            arg1 = math_round(arg1);
            var _maxMP = math_round((max_mp * Max_Energy_Threshold) / 100);
            var _mpGain = arg1 - (_maxMP - MP);
            var _newMP = min(_maxMP, max(0, MP + arg1));
            
            if (_newMP > MP && scr_actionsLogVisible())
            {
                var _differenceMP = floor(_newMP - MP);
                
                if (arg2 == "N/A")
                    arg2 = "~w~" + scr_actionsLogGetWord("regeneration") + "~/~";
                
                scr_damage_info(arg0, "+" + string(_differenceMP), 0, make_colour_rgb(23, 98, 171));
                scr_actionsLog("energyRestore", [scr_actionsLogGetName(arg0), _differenceMP, arg2]);
            }
            else if (_newMP < MP)
            {
                scr_skill_call_buff(5204, id, MP - _newMP);
            }
            
            MP = _newMP;
        }
    }
}
