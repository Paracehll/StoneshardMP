function is_player(arg0 = id)
{
    var _player = false;
    
    with (arg0)
        _player = object_is_ancestor(object_index, o_player);
    
    return _player;
}
