function scr_hearing_source_in_radius()
{
    var _source = id;
    var _inRadius = false;
    
    if (argument_count >= 1)
        _source = argument[0];
    
    if (instance_exists(o_player) && instance_exists(_source))
    {
        var _playerDistance = math_round(10 + (o_player.PRC * 0.2));
        var _sourceDistance = scr_tile_distance(_source, 5376);
        _inRadius = _sourceDistance <= _playerDistance;
    }
    
    return _inRadius;
}
