if (!is_execute && instance_exists(owner))
{
    with (o_skill_aoe_zone)
    {
        if (main_owner == other.owner)
            instance_destroy();
    }
    
    is_execute = true;
    var _range = owner.VSN;
    var _id = id;
    var _owner = owner.id;
    var _is_player_owner = is_player(_owner);
    
    with (o_unit)
    {
        if (id != _owner)
        {
            if ((visible && _is_player_owner) || (!_is_player_owner && scr_enemy_vision_check(id, _owner)))
            {
                with (instance_create_depth(x, y, 0, o_static_field_impact))
                {
                    damage = _id.damage;
                    owner = _owner;
                    target = other.id;
                    is_crit = _id.is_crit;
                    scr_set_lt();
                }
            }
        }
    }
}
