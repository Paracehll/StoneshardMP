repeat (4 + irandom(4))
{
    with (instance_create_depth(x + irandom_range(-3, 3), y, 0, o_lighting_particle))
    {
        speed = 4 + random(4);
        direction = random_range(20, 160);
    }
}

if (!instance_exists(owner))
{
    instance_destroy();
    exit;
}

Shock_Damage = math_round(4 * ((100 + owner.Electromantic_Power) / 100));
var _target_array = array_create(0);
sprite_index = s_balllighting_loop_explode;
scr_set_lt();

if (!audio_is_playing(snd_skill_balllightning_explode))
    scr_audio_play_at(2409);

var _is_player_owner = is_player(owner);
var _radius = tile_region_size;
var i = -_radius;

while (i <= _radius)
{
    var j = -_radius;
    
    while (j <= _radius)
    {
        if (i == 0 && j == 0)
        {
        }
        else
        {
            var _x = x + (26 * i);
            var _y = y + (26 * j);
            var _target = scr_tile_get_instance(_x, _y, 0, 0);
            
            if (_target && instance_exists(_target) && object_is_ancestor(_target.object_index, o_unit))
            {
                var can_work = true;
                
                for (var k = 0; k < array_length(_target_array); k++)
                {
                    if (_target == _target_array[k])
                    {
                        can_work = false;
                        break;
                    }
                }
                
                if (can_work)
                {
                    array_push(_target_array, _target);
                    var _shock_damage = Shock_Damage;
                    
                    if (scr_tile_distance_min(id, _target) == 1)
                        Shock_Damage *= 1.25;
                    
                    var _dmg = scr_skill_damage(_target);
                    Shock_Damage = _shock_damage;
                    scr_skill_call_passive(9578, owner, _target, false, "", _dmg);
                    
                    if (_is_player_owner)
                    {
                        with (o_pass_skill_chain_reaction)
                        {
                            target = _target;
                            event_user(3);
                        }
                    }
                    
                    if (!instance_exists(_target) || _target.HP < 1)
                        scr_skill_call_passive(2204, owner, _target);
                    
                    if (!_target.Knockback_Immunity && scr_chance_value(math_round(14 * ((owner.Magic_Power + owner.Electromantic_Power) / 100)) - _target.Knockback_Resistance))
                    {
                        scr_selfcell(0, _target);
                        scr_cast_knockback(id, _target, 1, 1);
                    }
                }
            }
        }
        
        j += 1;
    }
    
    i += 1;
}

event_inherited();
scr_noise_produce(scr_noise_AOE(id), grid_x, grid_y);
