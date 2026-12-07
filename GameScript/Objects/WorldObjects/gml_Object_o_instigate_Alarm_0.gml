var _name = scr_actionsLogGetNameSkill(id);

with (target)
{
    with (scr_guiAnimation(12912, 1, 1, 0))
        scr_set_lt();
    
    scr_audio_play_at(2178);
    scr_restore_hp(id, 0.05 * max_hp, _name);
    scr_restore_mp(id, 0.2 * max_hp, _name);
    var _size = ds_list_size(buffs);
    
    for (var i = 0; i < _size; i++)
    {
        with (ds_list_find_value(buffs, i))
        {
            if (object_is_ancestor(object_index, o_buff_maneuver) || object_is_ancestor(object_index, o_buff_stance))
            {
                if (object_index != o_b_mighty_swing)
                    duration += 3;
            }
        }
    }
}

with (owner)
    scr_skill_category_change_KD_enemy(id, -3);

event_inherited();
