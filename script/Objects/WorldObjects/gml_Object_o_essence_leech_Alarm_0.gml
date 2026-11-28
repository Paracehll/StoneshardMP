if (instance_exists(owner) && instance_exists(target))
{
    var _id = id;
    var _name = scr_actionsLogGetNameSkill(id);
    var _hp = 0;
    var _mp = 0;
    
    with (target)
    {
        _hp = 0.06 * max_hp;
        _mp = 0.06 * max_mp;
        scr_pure_damage(_id, id, _hp);
        scr_restore_mp(id, -_mp, _name);
        
        with (scr_guiAnimation(3350, 1, 1, 0))
            scr_set_lt();
        
        scr_audio_play_at(192);
    }
    
    with (owner)
    {
        scr_restore_hp(id, _hp, _name);
        scr_restore_mp(id, _mp, _name);
        var _essence = scr_instance_exists_in_list(8820);
        
        if (!_essence)
        {
            scr_effect_create(8820, 30, id, id);
        }
        else
        {
            with (_essence)
            {
                alarm[4] = 27;
                duration = 30;
                stage++;
                event_user(5);
            }
        }
    }
    
    event_inherited();
}
else
{
    instance_destroy();
}
