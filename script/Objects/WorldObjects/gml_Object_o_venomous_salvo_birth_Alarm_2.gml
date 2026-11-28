if (instance_exists(point) && instance_exists(owner) && !is_execute)
{
    point = scr_shoot_target_miss(point, owner, owner.Hit_Chance + 15, false);
    
    with (owner)
    {
        var _spr = __asset_get_index(sprite_get_name(default_sprite) + "_salvo_cast2");
        var _snd = 490;
        
        if (object_index == o_rockeater_worker)
            _snd = 528;
        else if (object_index == o_rockeater_soldier)
            _snd = 2162;
        
        scr_audio_play_at(_snd);
        
        if (_spr == -1)
            _spr = 5058;
        
        scr_skill_set_animation(_spr, "salvo_cast", 0, 0);
    }
    
    depth = owner.depth - 1;
}
