var _spriteIndex = __asset_get_index(string_replace_all(sprite_get_name(s_index), "_equipped", ""));
var _cellSpriteWidth = sprite_get_width(sprite_index);
var _cellSpriteHeight = sprite_get_height(sprite_index);

if (equipped)
{
    var _equippedSpriteIndex = __asset_get_index(sprite_get_name(_spriteIndex) + "_equipped");
    var _slotSpriteIndex = equipped_id.sprite_index;
    var _slotSpriteWidth = sprite_get_width(_slotSpriteIndex);
    var _slotSpriteHeight = sprite_get_height(_slotSpriteIndex);
    s_index = (_equippedSpriteIndex == -1) ? _spriteIndex : _equippedSpriteIndex;
    cells_x = sprite_get_width(_spriteIndex) div 27;
    cells_y = sprite_get_height(_spriteIndex) div 27;
    cells = 0;
    width = _slotSpriteWidth;
    height = _slotSpriteHeight;
    image_xscale = width / _cellSpriteWidth;
    image_yscale = height / _cellSpriteHeight;
    draw_offset_x = (_slotSpriteWidth - sprite_get_width(s_index)) / 2;
    draw_offset_y = (_slotSpriteHeight - sprite_get_height(s_index)) / 2;
}
else
{
    s_index = _spriteIndex;
    cells_x = sprite_get_width(s_index) div 27;
    cells_y = sprite_get_height(s_index) div 27;
    cells = cells_x * cells_y;
    width = (cells_x * _cellSpriteWidth) + (cells_x - 1);
    height = (cells_y * _cellSpriteHeight) + (cells_y - 1);
    image_xscale = width / _cellSpriteWidth;
    image_yscale = height / _cellSpriteHeight;
    draw_offset_x = 0;
    draw_offset_y = 0;
}

select_offset_x = -sprite_width / 2;
select_offset_y = -sprite_height / 2;
qualityBG = scr_qualityBgGetSprite(width, height);
is_drawning = true;
