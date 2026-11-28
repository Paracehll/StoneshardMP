function scr_loot_mask_update()
{
    if (sprite_get_bbox_mode(sprite_index) != 2)
    {
        var _spriteCenterX = floor(sprite_get_width(sprite_index) / 2);
        var _spriteCenterY = floor(sprite_get_height(sprite_index) / 2);
        sprite_set_bbox_mode(sprite_index, 2);
        sprite_set_bbox(sprite_index, _spriteCenterX - 6, _spriteCenterY - 6, _spriteCenterX + 6, _spriteCenterY + 6);
        
        if (sprite_get_xoffset(sprite_index) == 0 && sprite_get_yoffset(sprite_index) == 0)
            sprite_set_offset(sprite_index, _spriteCenterX, _spriteCenterY);
    }
}
