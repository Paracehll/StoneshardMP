function scr_skill_explosion()
{
    if (!instance_exists(o_player))
        return -4;
    
    var _name = argument[0];
    var _damage = argument[1];
    var _x = x;
    var _y = y;
    var _owner = o_player.id;
    
    if (argument_count > 2)
    {
        _x = argument[2];
        _y = argument[3];
    }
    
    if (argument_count > 4)
        _owner = argument[4];
    
    with (instance_create_depth(_x, _y, 0, o_explosion_impact))
    {
        owner = _owner;
        name = _name;
        damage = _damage;
    }
}
