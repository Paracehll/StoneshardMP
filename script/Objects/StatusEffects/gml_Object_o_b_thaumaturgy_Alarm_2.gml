event_inherited();

if (!is_load)
{
    var _will = -math_round(0.5 * owner.WIL);
    
    with (owner)
    {
        if (is_player())
        {
            scr_skill_category_change_KD(6749, 1, -4, "", "Spell");
            scr_skill_category_change_KD(5840, 1, -4, "", "Spell");
        }
        else
        {
            scr_skill_category_change_KD_enemy(id, -1, -4, -4, "Spell");
        }
    }
    
    with (o_enemy)
    {
        if (!is_neutral)
        {
            if (visible)
            {
                scr_temp_effect_update(other.object_index, id, "Nature_Resistance", _will, 4, 2);
                scr_temp_effect_update(other.object_index, id, "Magic_Resistance", _will, 4, 2);
            }
        }
    }
}

event_user(5);
