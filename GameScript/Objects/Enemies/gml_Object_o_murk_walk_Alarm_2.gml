if (!instance_exists(owner))
{
    instance_destroy();
    exit;
}

var _tile;

with (owner)
{
    skill_murkwalk_turn_used = true;
    
    if (other.teleport_to_target)
    {
        var _distance = scr_tile_distance(target, id);
        
        if (_distance <= 3)
        {
            var _radius = 1;
            
            repeat (_distance)
            {
                _tile = scr_tile_around_target(target, _radius);
                
                if (array_length(_tile))
                {
                    _tile[0] = target.x + _tile[0];
                    _tile[1] = target.y + _tile[1];
                    break;
                }
                
                _radius++;
            }
        }
        else
        {
            _tile = scr_get_back_tiles(id, target, 3, true);
        }
    }
    else if (skill_murkwalk_to_target)
    {
        var _radius = 1;
        
        repeat (2)
        {
            _tile = scr_tile_around_target(target, _radius);
            
            if (array_length(_tile))
            {
                _tile[0] = target.x + _tile[0];
                _tile[1] = target.y + _tile[1];
                break;
            }
            
            _radius++;
        }
    }
    else
    {
        _tile = scr_get_back_tiles(id, target, other.distance);
    }
}

if (!array_length(_tile))
{
    if (is_array(owner.pathTargetTile) && array_length(owner.pathTargetTile) > 0)
    {
        _tile[0] = owner.pathTargetTile[0];
        _tile[1] = owner.pathTargetTile[1];
    }
    else
    {
        _tile[0] = owner.x;
        _tile[1] = owner.y;
    }
}

set_tile[0] = _tile[0];
set_tile[1] = _tile[1];

with (owner)
{
    scr_audio_play_at(136);
    var _sprite = 3594;
    
    if (object_index == o_proselyte_nakkatar)
        _sprite = 10090;
    
    with (scr_animationCreate(x, y, _sprite, depth - 1, true))
    {
        scr_set_lt();
        image_xscale = other.image_xscale;
    }
    
    _sprite = 7456;
    
    if (object_index == o_proselyte_nakkatar)
        _sprite = 17023;
    
    scr_guiAnimation_ext(other.set_tile[0], other.set_tile[1], _sprite);
}

alarm[3] = 12;
