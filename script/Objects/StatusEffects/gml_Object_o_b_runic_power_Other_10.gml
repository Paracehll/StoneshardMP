var _count = 0;
var _nearest_count = 0;

with (o_runic_boulder)
{
    if (owner == other.owner)
    {
        var _distance = scr_tile_distance(id, owner);
        
        if (is_player(owner))
        {
            if (is_visible())
                _count++;
        }
        else if (_distance <= owner.VSN)
        {
            _count++;
        }
        
        if (_distance == 1)
            _nearest_count++;
    }
}

stage = _count;
duration = stage;
nearest_boulder_count = _nearest_count;

if (_count == 0)
{
    instance_destroy();
    exit;
}
else
{
    event_user(5);
}
