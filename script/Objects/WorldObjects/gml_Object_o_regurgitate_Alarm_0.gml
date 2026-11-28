if (instance_exists(owner) && instance_exists(target))
{
    with (target)
    {
        if (!is_player())
        {
            scr_restore_hp(id, 0.05 * max_hp, scr_actionsLogGetNameSkill(other.id));
            scr_effect_create(6118, 5, id, id);
            scr_skill_category_change_KD_enemy(id, -2);
            
            with (scr_guiAnimation(10952, 1, 1, 0))
                scr_set_lt();
            
            scr_audio_play_at(311);
        }
    }
    
    with (owner)
        scr_skill_category_change_KD_enemy(id, -2);
}

event_inherited();
