var _bleed_chance = 30 + owner.STR + owner.AGL;
var _bodypart_damage = 15 + (2.5 * owner.PRC);
var _stagger_chance = 35 + (1.5 * owner.STR);

with (owner)
{
    Bleeding_Chance += _bleed_chance;
    Bodypart_Damage += _bodypart_damage;
    Stagger_Chance += _stagger_chance;
}

with (target)
{
    var key = ds_map_find_first(Body_Parts_map);
    var _min_value = 100;
    var _body_part = key;
    
    repeat (ds_map_size(Body_Parts_map))
    {
        var _condition = ds_map_find_value(Body_Parts_map, key);
        
        if (_condition <= _min_value)
        {
            _min_value = _condition;
            _body_part = key;
        }
        
        key = ds_map_find_next(Body_Parts_map, key);
    }
    
    Body_Part_target = _body_part;
}
