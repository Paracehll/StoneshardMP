if (instance_exists(target))
{
    Unholy_Damage = min(target.HP, target.max_hp * 0.2);
    
    for (var i = -1; i <= 1; i++)
    {
        for (var j = -1; j <= 1; j++)
        {
            var _x = target.x + (26 * i);
            var _y = target.y + (26 * j);
            var _target = scr_tile_get_instance(_x, _y, 0, 0);
            
            if (_target)
                scr_skill_damage(_target);
        }
    }
    
    with (target)
    {
        with (scr_guiAnimation(1637, 1, 1, 0))
        {
            scr_audio_play_at(1822);
            scr_set_lt();
        }
        
        instance_create_depth(x, y, 0, o_explosion_hole);
        HP = 0;
    }
}

event_inherited();
