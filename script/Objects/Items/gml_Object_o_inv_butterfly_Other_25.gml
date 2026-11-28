var _drop_x = o_player.x + choose(26, -26);
var _drop_y = o_player.y + choose(26, -26);

with (instance_create_depth(_drop_x, _drop_y, 0, o_butterfly))
{
    var _spr = other.butterfly_array[other.i_index];
    isDissapered = true;
    alarm[0] = -1;
    
    if (!__is_undefined(_spr))
    {
        sprite_index = _spr;
        scr_set_hl();
    }
}

event_inherited();
