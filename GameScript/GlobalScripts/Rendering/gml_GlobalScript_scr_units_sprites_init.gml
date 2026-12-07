function scr_units_sprites_init()
{
    default_sprite = sprite_index;
    spr = sprite_index;
    var _spriteName = sprite_get_name(sprite_index);
    spr_swim = __asset_get_index(_spriteName + "_swim");
    waterwave = __asset_get_index(_spriteName + "_swim_waves");
    water_shadow = __asset_get_index(_spriteName + "_swim_shadow");
    
    if (spr_swim == -1)
        spr_swim = sprite_index;
    
    if (waterwave == -1)
        waterwave = 2042;
    
    if (water_shadow == -1)
        water_shadow = 17123;
    
    if (object_is_ancestor(object_index, o_enemy) && !object_is_ancestor(object_index, o_bird_parent))
    {
        flying_sprite = __asset_get_index(_spriteName + "_fly");
        flying_sprite_start = __asset_get_index(_spriteName + "_fly_start");
        flying_sprite_end = __asset_get_index(_spriteName + "_fly_end");
        is_can_fly_after_threat = sprite_exists(flying_sprite_start);
        threat_sprite_start = __asset_get_index(_spriteName + "_aggro_start");
        threat_sprite_loop = __asset_get_index(_spriteName + "_aggro_loop");
        threat_sprite_end = __asset_get_index(_spriteName + "_aggro_end");
        threat_sprite_cancel = __asset_get_index(_spriteName + "_aggro_cancel");
        var _head = __asset_get_index(_spriteName + "_head");
        head_sprite = _head;
    }
}
