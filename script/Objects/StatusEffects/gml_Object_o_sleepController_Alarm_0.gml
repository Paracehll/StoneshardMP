scr_rest_disable(5376);
var _hasAmbush = false;

if (sleepType == 2 && sleepHours > 0)
{
    if (scr_globaltile_dungeon_exists())
    {
        _hasAmbush = scr_globaltile_dungeon_get("dungeon_is_open", global.playerGridX, global.playerGridY, true);
    }
    else
    {
        var _tileType = scr_globaltile_get("Type", global.playerGridX, global.playerGridY, "N/A");
        _hasAmbush = _tileType != "Settlement" && _tileType != "PointOfInterest";
    }
    
    if (_hasAmbush)
    {
        var _skillReflexesIsOpen = instance_exists(o_pass_skill_lightning_reflexes) && o_pass_skill_lightning_reflexes.is_open;
        var _campfireExists = scr_campfire_is_near(5376);
        _hasAmbush = false;
        
        with (o_biome_generation_controller)
        {
            var _isNightTime = ds_map_find_value(global.timeDataMap, "hours") <= 4 || ds_map_find_value(global.timeDataMap, "hours") >= 21;
            var _k = max(0, (1 - (_skillReflexesIsOpen * 0.5) - (_campfireExists * 0.25)) + (_isNightTime * 0.25));
            var _chance = _k * (14 + other.sleepHours) * (Wilderness / 100);
            _hasAmbush = scr_chance_value(_chance);
            
            if (_hasAmbush)
            {
                scr_globaltile_set("sleepAmbushSeed", irandom(999999));
                other.sleepHours = irandom_range(other.sleepHours / 2, other.sleepHours);
            }
        }
    }
}

if (sleepTimeUpdate)
{
    scr_timeUpdate(0, 0, sleepHours);
    scr_characterStatsUpdateAdd("timeSleep", sleepHours * 120);
    scr_globaltile_set("sleepHours", sleepHours);
}

if (sleepSave)
{
    with (o_screenshotSaver)
        screenshotRedraw = true;
}

if (sleepHours > 0)
{
    if (instance_exists(o_biome_controller))
    {
        scr_globaltile_situations_validate(global.playerGridX, global.playerGridY);
    }
    else
    {
        scr_globaltile_situations_validate();
        scr_globaltile_situations_discover(global.playerGridX, global.playerGridY);
    }
}

event_user(sleepType);

if (sleepActionsLog)
    scr_actionsLogSleep(sleepHours, _hasAmbush);

scr_global_turn();

with (o_character_panel)
    event_user(10);

instance_destroy();
__show_debug_message("[SLEEP CONTROLLER] EXECUTED");
