function scr_enemy_stop_animation()
{
    if (flying_sprite == -1 && set_default_sprite)
    {
        var _spr = sprite_index;
        spr = default_sprite;
        sprite_index = spr;
        
        if (sprite_index != _spr)
        {
            scr_set_hl();
            
            if (!isIdleAnimation)
                is_life = true;
        }
    }
    
    image_speed = isIdleAnimation;
    scr_animation_blocker_delete();
}
