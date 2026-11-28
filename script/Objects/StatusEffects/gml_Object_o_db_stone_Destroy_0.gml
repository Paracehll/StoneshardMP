event_inherited();

with (target)
{
    if (!object_is_ancestor(object_index, o_Hive))
        is_life = !isIdleAnimation;
    
    image_blend = c_white;
    ds_list_delete(lock_turn, 0);
    ds_list_delete(lock_attack, 0);
    ds_list_delete(lock_skills, 0);
    ds_list_delete(lock_items, 0);
    ds_list_delete(lock_spells, 0);
    
    if (!is_player())
        image_speed = isIdleAnimation;
}

effectID = scr_onUnitEffectDestroy(effectID);
