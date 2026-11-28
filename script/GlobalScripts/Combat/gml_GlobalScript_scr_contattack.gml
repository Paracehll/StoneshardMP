function scr_contattack(arg0, arg1)
{
    if (instance_exists(arg0) && instance_exists(arg1))
    {
        with (arg0)
        {
            if (HP > 0)
            {
                last_skill = -4;
                counterattack_target = arg1;
                var _count = global.TurnDelay;
                
                if (!visible)
                    _count = max(scr_unitTurnGetTime() - 1, 1);
                
                alarm[6] = _count;
                global.contrattack = true;
                
                with (scr_instance_exists_in_list(6074))
                    scr_temp_effect_update(object_index, arg0, "CRT", 2, 5, 4);
            }
        }
    }
}
