event_inherited();
var _count = array_length(skill);

for (var _i = 0; _i < _count; _i++)
{
    if (!is_string(skill[_i]))
        new ctr_SkillPoint(connectionsRender, skill[_i], 31 + (50 * (_i % 3)), 55 + (73 * (_i div 3)));
}
