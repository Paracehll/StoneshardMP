if (instance_exists(owner) && arrow_target != -4)
{
    var _mp = owner.Vitality;
    var _evs = owner.PRC;
    
    with (owner)
    {
        if (is_player())
            scr_skill_category_change_KD(5808, 1, -4, "skill");
        else
            scr_skill_category_change_KD_enemy(id, -1, undefined, -4, "", "skill");
        
        scr_temp_effect_update(other.object_index, id, "MP_Restoration", _mp, 5, 2);
        scr_temp_effect_update(other.object_index, id, "EVS", _evs, 5, 2);
    }
}

if (!turn_count)
    alarm[1] = 3;
