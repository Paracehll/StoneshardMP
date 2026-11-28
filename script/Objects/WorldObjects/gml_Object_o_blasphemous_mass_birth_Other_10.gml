if (!is_execute && instance_exists(owner))
{
    xx = owner.skill_summon_x;
    yy = owner.skill_summon_y;
    is_execute = true;
    var _option = irandom_range(1, 3);
    var _cast_sprite = __asset_get_index("s_blasphemousmass_bell0" + string(_option) + "_start");
    var _sprite = __asset_get_index("s_blasphemousmass_bell0" + string(_option));
    
    with (o_db_summoned_entity)
    {
        if (owner == other.owner)
            instance_destroy();
    }
    
    with (scr_enemy_summon(xx + 13, yy + 13, 65, _cast_sprite, owner))
    {
        isSummoning = true;
        option = _option;
        new_sprite = _sprite;
        image_xscale = 1;
    }
}
