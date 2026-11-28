event_inherited();

if (attack_result == "block" || attack_result == "fumbleBlock" || attack_result == "critBlock")
{
    if (is_player(target))
    {
        with (o_skill_riposte_ico)
        {
            repeat (2)
            {
                scr_map_kd_decrease();
                
                with (child_skill)
                    scr_map_kd_decrease();
            }
        }
    }
    else
    {
        with (target)
            scr_skill_change_KD_enemy("Riposte", -2);
    }
    
    scr_temp_incr_atr("Block_Recovery", 10, 3, target, target);
    
    with (target)
        scr_guiAnimation_ext(x, y, 363, 1, 1, 1, 16777215, 0);
}
