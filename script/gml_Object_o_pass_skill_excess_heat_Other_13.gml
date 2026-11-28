if (is_open)
{
    if (is_next_turn)
    {
        save_counter = 0;
        is_next_turn = false;
    }
    
    var _predicat = false;
    
    with (target)
    {
        if (object_is_ancestor(object_index, o_enemy) && HP < 1)
            _predicat = true;
    }
    
    if (_predicat)
    {
        save_counter++;
        save_counter = min(save_counter, 3);
    }
    
    ds_map_replace(data, "Pyromantic_Power", save_counter * 20);
    target = -4;
}
