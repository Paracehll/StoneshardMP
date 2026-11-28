event_inherited();
locate = 1;
var _hit = 0;
var _is_break = false;
var _snake;

for (var i = -1; i <= 1; i++)
{
    if (_is_break)
        break;
    
    for (var j = -1; j <= 1; j++)
    {
        var _x = scr_round_cell(x + (i * 26)) + 13;
        var _y = scr_round_cell(y + (j * 26)) + 13;
        _snake = scr_enemy_create(_x, _y, 3954);
        
        if (_snake)
        {
            if (instance_exists(target))
            {
                if (target.object_index != o_snake)
                {
                    with (_snake)
                        _hit = scr_attack(other.target);
                }
            }
            
            _is_break = true;
            
            with (target)
                path = -1;
            
            break;
        }
    }
}

with (o_floor_target)
    can_move = true;

if (instance_exists(target))
{
    if (_hit && scr_chance_value(100 - target.Poison_Resistance))
        scr_effect_create(5911, irandom_range(12, 16), target, _snake);
}

instance_destroy();
