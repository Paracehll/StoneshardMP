with (o_skill_killing_swing_ico)
    scr_cast_aoe_spell(5348, other.owner, other.owner, 1, other.owner.x, other.owner.y, 5351, name, 0);

var _i_max = array_length(angle_array);
var _i = 0;

with (o_skill_aoe_zone)
{
    if (main_owner == other.owner)
    {
        iteration++;
        
        if (_i < _i_max)
        {
            x = other.angle_array[_i];
            y = other.angle_array[_i + 1];
            _i += 2;
        }
        
        is_activate = true;
        grid_x = x div 26;
        grid_y = y div 26;
    }
}

skip_turn = false;
