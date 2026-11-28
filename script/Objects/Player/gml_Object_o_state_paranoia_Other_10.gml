if (!instance_exists(o_player))
    exit;

event_user(5);
scr_hearing_indicator_fake();
var _paranoia_bark_chance = 10 - (scr_atr("Sanity") / 5);

if (scr_chance_value(_paranoia_bark_chance))
{
    var _is_speech = false;
    var _xx, _yy;
    
    repeat (10)
    {
        var _radius = random_range(1.1, 1.5) * o_player.VSN;
        var _random_angle = random(360);
        var _delta_x = dcos(_random_angle) * _radius;
        var _delta_y = -dsin(_random_angle) * _radius;
        _xx = o_player.x + (_delta_x * 26);
        _yy = o_player.y + (_delta_y * 26);
        _xx = scr_round_cell(_xx);
        _yy = scr_round_cell(_yy);
        
        if (astar_get_cell(o_controller.newgrid, _xx div 26, _yy div 26) != -1)
        {
            _is_speech = true;
            _xx += 13;
            _yy -= 13;
            break;
        }
    }
    
    if (_is_speech)
    {
        with (instance_create_depth(_xx, _yy, depth, o_speech_emitter))
        {
            name = ds_list_find_value(global.npc_constant_name, 144);
            voice_tag = "paranoia_bark";
            var _name = scr_id_get_name(5376);
            replacement_array = [_name, _name];
        }
    }
}

var _fake_enemy_chance = 5 - (scr_atr("Sanity") / 10);
var _fake_enemy_count = 0;

with (o_enemy)
{
    if (isFakeMob)
        _fake_enemy_count++;
}

if (scr_globaltile_get("Type") == "Settlement")
    _fake_enemy_chance = 0;

with (o_biome_generation_controller)
{
    if (!fillSurfaceMobs)
        _fake_enemy_chance = 0;
}

if (_fake_enemy_count < 3 && scr_chance_value(_fake_enemy_chance))
{
    var _radius = 1.1 * o_player.VSN;
    var _newgrid = o_controller.newgrid;
    var _spawn = false;
    var _xx, _yy;
    
    repeat (10)
    {
        var _angle = random(360);
        _xx = o_player.x + (dcos(_angle) * _radius * 26);
        _yy = o_player.y - (dsin(_angle) * _radius * 26);
        
        if (scr_isInFog(_xx, _yy, false, true) && astar_get_cell(_newgrid, _xx div 26, _yy div 26) != -1)
        {
            _spawn = true;
            break;
        }
    }
    
    if (_spawn)
        scr_fake_enemy_create(_xx, _yy);
}
