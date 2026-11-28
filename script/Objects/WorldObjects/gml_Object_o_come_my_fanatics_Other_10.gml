if (!is_execute && instance_exists(owner) && instance_exists(target))
{
    xx = owner.skill_summon_x;
    yy = owner.skill_summon_y;
    is_execute = true;
    var _entityID = choose(752, 5174, 7781, 2981);
    var _spr = object_get_sprite(_entityID);
    
    if (_entityID != -4)
    {
        with (scr_enemy_summon(xx, yy, _entityID, sprite_get_index(sprite_get_name(_spr) + "_spawn"), owner))
        {
            new_sprite = _spr;
            create_snd = choose(139, 2525, 150, 2284);
        }
    }
    
    if (owner.skill_summon_x2 != -1)
    {
        xx = owner.skill_summon_x2;
        yy = owner.skill_summon_y2;
        _entityID = choose(4202, 6221, 3815);
        _spr = object_get_sprite(_entityID);
        
        if (_entityID != -4)
        {
            with (scr_enemy_summon(xx, yy, _entityID, sprite_get_index(sprite_get_name(_spr) + "_spawn"), owner))
            {
                new_sprite = _spr;
                create_snd = choose(139, 2525, 150, 2284);
            }
        }
    }
}
