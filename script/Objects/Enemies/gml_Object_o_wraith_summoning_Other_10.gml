if (!is_execute && instance_exists(owner))
{
    scr_skill_summon_get_tile();
    xx = point_x;
    yy = point_y;
    is_execute = true;
    var _unit = spawn_unit;
    var _spr = 13394;
    
    with (owner)
    {
        with (scr_instance_exists_in_list(8820))
        {
            switch (stage)
            {
                case 1:
                    _unit = choose(938, 1646);
                    break;
                
                case 2:
                    _unit = choose(4000, 3999);
                    break;
                
                case 3:
                    _unit = choose(2318);
                    break;
            }
        }
    }
    
    scr_guiAnimation_ext(xx + 13, yy + 13, 13394, 1, image_speed, 0, 16777215, 0);
    
    with (scr_enemy_create(xx + 13, yy + 13, _unit, false))
    {
        scr_audio_play_at(2347);
        sprite_index = _spr;
        image_speed = 1;
        is_check = false;
        owner = other.owner;
        gain_xp *= 0.1;
        can_drop_loot = false;
        
        if (instance_exists(owner))
            callerId = owner.callerId;
        
        isSummoning = true;
    }
}
