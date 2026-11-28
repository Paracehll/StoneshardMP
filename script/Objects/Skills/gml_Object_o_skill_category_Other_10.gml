var _size = array_length(skill);
var _skill_count = 0;
var _skill_count_nonstart = 0;

for (var i = 0; i < _size; i++)
{
    if (!is_string(skill[i]))
    {
        with (skill[i])
        {
            if (is_open && !is_enemy_skill)
            {
                _skill_count++;
                
                if (!created_on_start)
                    _skill_count_nonstart++;
            }
        }
    }
}

categorySkillsOpen = _skill_count;
categorySkillsOpenNonStart = _skill_count_nonstart;

if (skill_achievement != "")
{
    if (!steam_get_achievement(skill_achievement))
    {
        if (_skill_count == _size)
            scr_steam_achivment(skill_achievement);
    }
}

scr_perkTriggerCall(UnknownEnum.Value_14, id);

enum UnknownEnum
{
    Value_14 = 14
}
