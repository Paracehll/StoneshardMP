event_inherited();

with (target)
{
    if (!scr_passive_skill_is_open(268))
    {
        ds_list_delete(lock_skills, 0);
        ds_list_delete(lock_spells, 0);
    }
    
    if (is_player())
    {
        if (is_player())
        {
            with (o_skill_ico)
                event_user(15);
        }
    }
}

effect_id = scr_onUnitEffectDestroy(effect_id);
