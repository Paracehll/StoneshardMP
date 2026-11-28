var _skillBedIsOpen = instance_exists(o_pass_skill_halt) && o_pass_skill_halt.is_open;
var _campfireExists = scr_campfire_is_near(5376);

with (owner)
{
    if (object_index == o_campbed_crafted)
        instance_destroy();
}

var _psychicModifier = 0.5 + (_skillBedIsOpen * 0.25);
var _healthModifier = 0.5 + (_skillBedIsOpen * 0.25);
var _fatigueModifier = 1 + (_skillBedIsOpen * 0.25);
scr_lifeParamsUpdate(sleepHours, 1, 1, 1, 0, 1, _psychicModifier, _psychicModifier, _healthModifier, _healthModifier, _fatigueModifier, 1);

if (_skillBedIsOpen)
{
    var _fresh = 60 * sleepHours;
    
    if (!scr_globaltile_situation_exists("nightmares"))
        scr_modifier_change(5376, 6057, _fresh, 1200);
}

scr_characterStatsUpdateAdd("usedBedrolls", 1);
