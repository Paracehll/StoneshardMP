scr_everyPlayerTurnQuestTriggers();
audio_listener_position(x, y, 0);

if (room != r_p_tutorial)
    scr_trap_find(true);

if (path != -1)
    next_step = 1;

global.light_player_speech_cd = max(global.light_player_speech_cd - 1, 0);
scr_player_pattern_update();

if (!(room != r_p_tutorial && global.__psy_is_active))
    exit;

if (first_turn)
    exit;

scr_psy_cd("SecondWindCD");
scr_psy_cd("HeroismCD");
scr_psy_cd("DeathWishCD");
scr_psy_cd("FrenzyCD");
scr_psy_cd("MegalomaniaCD");
scr_psy_cd("PanicCD");
scr_psy_cd("AnxietyCD");
scr_psy_cd("PessimismCD");
scr_psy_cd("CatharsisCD");
scr_psy_cd("IrrationalityCD");
scr_psy_cd("ParanoiaCD");
scr_psy_cd("SecondWindRandomCD");
ds_map_set(psyData, "CritTime", max(0, ds_map_find_value(psyData, "CritTime") - 1));
ds_map_set(psyData, "MiracleTime", max(0, ds_map_find_value(psyData, "MiracleTime") - 1));

if (scr_psy_get("DietDishTime") == -1)
    scr_psy_set("DietDishTime", scr_timeGetTimestamp(), "diet_dish_time");

if ((HP / max_hp) > 0.9)
    scr_psy_change("MoraleSituational", 0.01, "hp>90%");

if ((HP / max_hp) < 0.6)
    scr_psy_change("MoraleSituational", -0.02, "hp<60%");

if ((HP / max_hp) < 0.4)
    scr_psy_change("MoraleSituational", -0.04, "hp<40%");

if ((HP / max_hp) < 0.2)
    scr_psy_change("MoraleSituational", -0.06, "hp<20%");

if (ds_map_find_value(psyData, "MoraleSituational") < 25)
    scr_psy_change("MoraleSituational", 0.01, "morale_situational<25");

if (instance_exists(o_db_shackles))
    scr_psy_change("MoraleSituational", -0.1, "db_shackles");

if (ds_map_find_value(psyData, "SanitySituational") < 25)
    scr_psy_change("SanitySituational", 0.01, "sanity_situational<25");

if (ds_map_find_value(psyData, "Morale") > 75)
    scr_psy_change("SanitySituational", 0.01, "morale>75");

if (Backfire_Damage > 60)
    scr_psy_change("SanitySituational", -0.03, "backfire_damage>60");

if (scr_is_in_dungeon())
{
    var _type = scr_globaltile_dungeon_get("dungeon_type");
    var _tier = scr_globaltile_dungeon_get("dungeon_tier");
    
    if (_type == "Catacombs" || _type == "Crypt")
        scr_psy_change("SanitySituational", -0.005 * _tier, "crypt_or_catacombs");
}

scr_psy_data_clamp();
var _moralePrev = ds_map_find_value(psyData, "Morale");
ds_map_set(psyData, "Morale", math_round(ds_map_find_value(psyData, "MoraleSituational") + ds_map_find_value(psyData, "MoraleTemporary") + ds_map_find_value(psyData, "MoraleDiet") + ds_map_find_value(psyData, "MoraleRest")));
ds_map_set(psyData, "Morale", clamp(ds_map_find_value(psyData, "Morale"), 0, 100));

if (_moralePrev != ds_map_find_value(psyData, "Morale"))
{
    var _delta = ds_map_find_value(psyData, "Morale") - _moralePrev;
    
    if (_delta >= 5)
        scr_actionsLog("psyIncrease", [scr_colorTextStringColorTagApply(scr_actionsLogGetWord("morale"), "~w~")]);
    else if (_delta <= -5)
        scr_actionsLog("psyDecrease", [scr_colorTextStringColorTagApply(scr_actionsLogGetWord("morale"), "~w~")]);
}

var _sanityPrev = ds_map_find_value(psyData, "Sanity");
ds_map_set(psyData, "Sanity", math_round(ds_map_find_value(psyData, "SanitySituational") + ds_map_find_value(psyData, "SanityLifestyle") + ds_map_find_value(psyData, "SanityRest")));
ds_map_set(psyData, "Sanity", clamp(ds_map_find_value(psyData, "Sanity"), 0, 100));
ds_map_set(psyData, "LifestyleSanityCoef", max(1, 2 - (0.05714285714285714 * ds_map_find_value(psyData, "SanityLifestyle"))));
ds_map_set(psyData, "RestSanityCoef", max(1, 2 - (0.13333333333333333 * ds_map_find_value(psyData, "SanityRest"))));
ds_map_set(psyData, "RestMoraleCoef", max(1, 2 - (0.13333333333333333 * ds_map_find_value(psyData, "MoraleRest"))));

if (_sanityPrev != ds_map_find_value(psyData, "Sanity"))
{
    var _delta = ds_map_find_value(psyData, "Sanity") - _sanityPrev;
    
    if (_delta >= 5)
        scr_actionsLog("psyIncrease", [scr_colorTextStringColorTagApply(scr_actionsLogGetWord("sanity"), "~w~")]);
    else if (_delta <= -5)
        scr_actionsLog("psyDecrease", [scr_colorTextStringColorTagApply(scr_actionsLogGetWord("sanity"), "~w~")]);
}

scr_atr_set("Morale", ds_map_find_value(psyData, "Morale"));
scr_atr_set("Sanity", ds_map_find_value(psyData, "Sanity"));
var _mod_current = ds_map_find_value(psyData, "ModCurrent");

if (_mod_current != "ModNoState")
{
    var _delay_key = scr_psy_delay_get_key(_mod_current);
    var _delay = scr_psy_get(_delay_key);
    
    if (_delay > 0)
    {
        if (!scr_psy_effect_possible(_mod_current))
        {
            _delay = 0;
            scr_psy_set(_delay_key, _delay, "delay_fix");
            ds_map_set(psyData, _mod_current, 0);
            ds_map_set(psyData, "ModCurrent", "ModNoState");
        }
    }
    
    if (_delay < 0)
    {
        _delay = 0;
        scr_psy_set(_delay_key, _delay, "negative_fix");
        ds_map_set(psyData, _mod_current, 0);
        ds_map_set(psyData, "ModCurrent", "ModNoState");
    }
    else if (_delay == 0)
    {
        if (!instance_exists(c_state))
        {
            ds_map_set(psyData, _mod_current, 0);
        }
        else
        {
            with (c_state)
                ds_map_set(other.psyData, _mod_current, max(duration, 0));
        }
    }
    else
    {
        with (c_state)
        {
            ds_map_set(other.psyData, _mod_current, max(duration, 0));
            instance_destroy();
        }
        
        scr_psy_set(_delay_key, _delay - 1);
        
        if (_delay == 1)
        {
            var _is_possible = scr_psy_effect_possible(_mod_current);
            
            if (_is_possible)
            {
                var _object = scr_psy_state_get_object(_mod_current);
                scr_effect_create(_object, ds_map_find_value(psyData, _mod_current));
            }
            else
            {
                ds_map_set(psyData, _mod_current, 0);
                ds_map_set(psyData, "ModCurrent", "ModNoState");
            }
        }
    }
}

var _enemy_count = 0;
var _enemy_count_stronger = 0;
var _player_level = LVL;
var _player_low_HP = HP < (max_hp * 0.5);
var _player_high_HP = HP >= (max_hp * 0.5);

with (o_enemy)
{
    if (visible)
    {
        if (scr_isMobAgred(id))
        {
            _enemy_count++;
            
            if (Tier >= ((_player_level / 6) - 1))
                _enemy_count_stronger++;
        }
    }
}

var _accum_factor = 1;

if (ds_map_find_value(psyData, "Morale") > 50 && ds_map_find_value(psyData, "Sanity") > 50)
{
    var _accum_factor_ref = scr_ref(_accum_factor);
    scr_perkTriggerCall(UnknownEnum.Value_18, _enemy_count, _accum_factor_ref);
    _accum_factor = _accum_factor_ref.unwrap();
    
    with (o_inv_benor_crown)
        _accum_factor += 0.25;
}

var _trig_key = "TrigNo";
var _koeff = 0.25 + (0.75 * (abs((ds_map_find_value(psyData, "Morale") / 100) - 0.5) + abs((ds_map_find_value(psyData, "Sanity") / 100) - 0.5)));

if (_player_high_HP && _enemy_count_stronger >= 2)
{
    var _accum = true;
    _trig_key = "TrigHighHP";
    
    with (c_state)
    {
        if (triggerMacro == _trig_key)
            _accum = false;
    }
    
    if (_mod_current != "ModNoState" && scr_psy_state_get_trigger(_mod_current) == _trig_key)
    {
        var _delay_key = scr_psy_delay_get_key(_mod_current);
        
        if (scr_psy_get(_delay_key) > 0)
            _accum = false;
    }
    
    if (_accum)
    {
        var _value = 100 / ((HP / max_hp) * 100);
        _value = 2 * _value * (_enemy_count * 0.5);
        scr_psy_trigger("TrigHighHP", _value * _accum_factor * _koeff);
        ds_map_set(psyData, "TrigAccumCurrent", _trig_key);
    }
    else
    {
        ds_map_set(psyData, "TrigAccumCurrent", "TrigNo");
    }
}
else if (_player_low_HP && _enemy_count >= 1)
{
    var _accum = true;
    _trig_key = "TrigLowHP";
    
    with (c_state)
    {
        if (triggerMacro == _trig_key)
            _accum = false;
    }
    
    if (_mod_current != "ModNoState" && scr_psy_state_get_trigger(_mod_current) == _trig_key)
    {
        var _delay_key = scr_psy_delay_get_key(_mod_current);
        
        if (scr_psy_get(_delay_key) > 0)
            _accum = false;
    }
    
    if (_accum)
    {
        var _value = 50 / ((HP / max_hp) * 100);
        _value = 2 * _value * _enemy_count;
        scr_psy_trigger("TrigLowHP", _value * _accum_factor * _koeff);
        ds_map_set(psyData, "TrigAccumCurrent", _trig_key);
    }
    else
    {
        ds_map_set(psyData, "TrigAccumCurrent", "TrigNo");
    }
}
else if (_enemy_count == 0)
{
    var _accum = true;
    _trig_key = "TrigNoEnemies";
    
    with (c_state)
    {
        if (triggerMacro == _trig_key)
            _accum = false;
    }
    
    if (_mod_current != "ModNoState" && scr_psy_state_get_trigger(_mod_current) == _trig_key)
    {
        var _delay_key = scr_psy_delay_get_key(_mod_current);
        
        if (scr_psy_get(_delay_key) > 0)
            _accum = false;
    }
    
    if (_accum)
    {
        scr_psy_trigger("TrigNoEnemies", random_range(0.5, 1) * _accum_factor * _koeff);
        ds_map_set(psyData, "TrigAccumCurrent", _trig_key);
    }
    else
    {
        ds_map_set(psyData, "TrigAccumCurrent", "TrigNo");
    }
}

var _morale_val = ds_map_find_value(psyData, "Morale");
var _sanity_val = ds_map_find_value(psyData, "Sanity");
var _morale_prevails = _morale_val >= 50;
var _sanity_prevails = _sanity_val >= 50;

if (_morale_prevails && _sanity_prevails)
    ds_map_set(psyData, "MoraleSanityState", "HighMoraleHighSanity");

if (_morale_prevails && !_sanity_prevails)
    ds_map_set(psyData, "MoraleSanityState", "HighMoraleLowSanity");

if (!_morale_prevails && _sanity_prevails)
    ds_map_set(psyData, "MoraleSanityState", "LowMoraleHighSanity");

if (!_morale_prevails && !_sanity_prevails)
    ds_map_set(psyData, "MoraleSanityState", "LowMoraleLowSanity");

var _trigger_current = ds_map_find_value(psyData, "TrigCurrent");
_mod_current = ds_map_find_value(psyData, "ModCurrent");

if (_trigger_current != "TrigNo")
{
    var _is_mod_create = false;
    
    if (_mod_current != "ModNoState")
    {
        if (ds_map_find_value(psyData, _mod_current) == 0 && ds_map_find_value(psyData, scr_psy_cd_get_key(_mod_current)) == 0)
        {
            _is_mod_create = true;
            ds_map_set(psyData, "TrigCurrent", "TrigNo");
        }
    }
    else
    {
        _is_mod_create = true;
        ds_map_set(psyData, "TrigCurrent", "TrigNo");
    }
    
    if (_is_mod_create)
    {
        var _create_state_key = "SecondWind";
        var _create_duration = 30;
        var _create_object = 6158;
        
        if (_morale_prevails && _sanity_prevails)
        {
            switch (_trigger_current)
            {
                case "TrigLowHP":
                    _create_state_key = "SecondWind";
                    _create_duration = 30;
                    _create_object = 6158;
                    break;
                
                case "TrigHighHP":
                    _create_state_key = "Heroism";
                    _create_duration = 120;
                    _create_object = 6157;
                    break;
                
                case "TrigNoEnemies":
                    _create_state_key = "Optimism";
                    _create_duration = -1;
                    _create_object = 6156;
                    break;
            }
        }
        
        if (_morale_prevails && !_sanity_prevails)
        {
            switch (_trigger_current)
            {
                case "TrigLowHP":
                    _create_state_key = "DeathWish";
                    _create_duration = 180;
                    _create_object = 6164;
                    break;
                
                case "TrigHighHP":
                    _create_state_key = "Frenzy";
                    _create_duration = 120;
                    _create_object = 6163;
                    break;
                
                case "TrigNoEnemies":
                    _create_state_key = "Megalomania";
                    _create_duration = -1;
                    _create_object = 6160;
                    break;
            }
        }
        
        if (!_morale_prevails && _sanity_prevails)
        {
            switch (_trigger_current)
            {
                case "TrigLowHP":
                    _create_state_key = "Panic";
                    _create_duration = 30;
                    _create_object = 6168;
                    break;
                
                case "TrigHighHP":
                    _create_state_key = "Anxiety";
                    _create_duration = 120;
                    _create_object = 6166;
                    break;
                
                case "TrigNoEnemies":
                    _create_state_key = "Pessimism";
                    _create_duration = -1;
                    _create_object = 6167;
                    break;
            }
        }
        
        if (!_morale_prevails && !_sanity_prevails)
        {
            switch (_trigger_current)
            {
                case "TrigLowHP":
                    _create_state_key = "Catharsis";
                    _create_duration = 30;
                    _create_object = 6159;
                    break;
                
                case "TrigHighHP":
                    _create_state_key = "Irrationality";
                    _create_duration = 120;
                    _create_object = 6161;
                    break;
                
                case "TrigNoEnemies":
                    _create_state_key = "Paranoia";
                    _create_duration = -1;
                    _create_object = 6165;
                    break;
            }
        }
        
        var _is_create_block = false;
        
        if (instance_exists(o_db_bad_trip) && object_is_ancestor(_create_object, o_state_positive))
            _is_create_block = true;
        
        if (!_is_create_block && scr_psy_state_get_trigger(_create_state_key) != _trig_key)
            _is_create_block = true;
        
        if (!_is_create_block)
        {
            if (ds_map_find_value(psyData, _trigger_current) == 100)
                ds_map_set(psyData, _trigger_current, 0);
            
            var _effect = scr_psy_state_create(_create_state_key, _create_duration, _create_object);
            
            with (_effect)
            {
                if (instance_is(id, 6163))
                    stage = 0;
            }
        }
    }
}

var _stateCurrent = ds_map_find_value(psyData, "MoraleSanityState");

with (c_state)
{
    if (!have_duration && stateMoraleSanity != _stateCurrent)
        instance_destroy();
}

enum UnknownEnum
{
    Value_18 = 18
}
