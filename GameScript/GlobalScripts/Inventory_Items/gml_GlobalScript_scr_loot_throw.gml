function scr_loot_throw(arg0, arg1, arg2)
{
    var _temp = arg0;
    _temp = arg1;
    var _x = other.target.x;
    var _y = other.target.y;
    var i = 100;
    var inst = instance_create_depth(o_player.x, o_player.y, 0, arg2);
    
    with (inst)
    {
        targ_x = _x;
        targ_y = _y;
    }
    
    return inst;
}
