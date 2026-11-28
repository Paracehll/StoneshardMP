function scr_set_lt(arg0 = -1)
{
    var _id = id;
    
    if (!variable_instance_exists(id, "sprite_index_lt"))
        sprite_index_lt = 9502;
    
    if (!variable_instance_exists(id, "event_lt"))
        event_lt = -1;
    
    if (!variable_instance_exists(id, "multiplier_lt"))
        multiplier_lt = 0;
    
    if (!variable_instance_exists(id, "alpha_multiplier_lt"))
        alpha_multiplier_lt = 1;
    
    scr_lightListRemove(_id);
    var _spriteIndexNext = (arg0 == -1) ? sprite_get_index(sprite_get_name(sprite_index) + "_lt", sprite_index) : arg0;
    
    if (sprite_exists(_spriteIndexNext) && _spriteIndexNext != 9502)
    {
        if (_spriteIndexNext != sprite_index_lt)
        {
            sprite_index_lt = _spriteIndexNext;
            sprite_set_offset(sprite_index_lt, sprite_get_xoffset(sprite_index), sprite_get_yoffset(sprite_index));
        }
        
        scr_lightListAdd(_id);
    }
}
