event_inherited();
var _x = scr_round_cell(x) + 13;
var _y = (scr_round_cell(y) + 13) - 4;
var _id = id;

if (instance_exists(target))
    _id = target;

var _array_size = array_length(placelist);
var _name = scr_actionsLogGetName(id);

for (var i = 0; i < _array_size; i += 2)
    scr_skill_explosion(_name, 0, _x + (26 * placelist[i]), _y + (26 * placelist[i + 1]), _id);

with (target)
{
    if (object_is_ancestor(object_index, o_unit))
    {
        if (scr_chance_value(100 - Fire_Resistance - Nature_Resistance))
            scr_effect_create(5912, irandom_range(3, 5), id);
    }
}

is_disarm = true;
