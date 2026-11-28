var _spriteIndexPrevious = sprite_index;

if (sprite_index == spriteStart)
    sprite_index = spriteLoop;
else if (sprite_index == spriteEnd)
    sprite_index = -1;

if (sprite_index != _spriteIndexPrevious)
    __show_debug_message("sprite_index old: " + string(sprite_get_name(_spriteIndexPrevious)) + " sprite_index new: " + string(sprite_get_name(sprite_index)) + " animation end");
