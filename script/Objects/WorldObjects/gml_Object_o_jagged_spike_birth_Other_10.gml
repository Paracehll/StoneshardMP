if (instance_exists(point) && instance_exists(owner) && !is_execute)
{
    point = scr_shoot_target_miss(point, owner, owner.Hit_Chance - 20, false);
    
    with (owner)
    {
        var _spr = __asset_get_index(sprite_get_name(default_sprite) + "_jaggedspike");
        var _snd = 2506;
        
        if (_spr == -1)
            _spr = 1491;
        
        scr_audio_play_at(_snd);
        scr_skill_set_animation(_spr, "jaggedspike_cast", 0, 0);
    }
}

event_inherited();
