event_inherited();

if (!can_skill_use)
    exit;

var _is_debuf = false;

with (o_player)
{
    var _size = ds_list_size(buffs);
    var i = _size - 1;
    
    while (i >= 0)
    {
        with (ds_list_find_value(buffs, i))
        {
            if (instance_is(id, 5903) || instance_is(id, 5907) || instance_is(id, 6089) || instance_is(id, 347))
            {
                _is_debuf = true;
                break;
            }
        }
        
        i--;
    }
}

if (instance_exists(o_player))
{
    if (!_is_debuf && o_player.HP == o_player.max_hp)
        can_skill_use = false;
}
