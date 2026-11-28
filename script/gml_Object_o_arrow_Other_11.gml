image_xscale = 1;

if (is_player(owner))
{
    scr_noise_produce(4, x div 26, y div 26);
    scr_duration_decrese_simple(0.1, scr_get_weapon_id_equipped());
}

if (!scr_pat_prototype(x, y, 0, 0))
{
    if (used_object_index != -4)
    {
        with (scr_loot_drop(target_x + irandom_range(-3, 3), target_y + irandom_range(-3, 3), used_object_index))
        {
            stack = 1;
            var _hdirection = sign(other.hspeed);
            var _sprite = 2045;
            var _snd = choose(585, 323, 2389, 364);
            var _surfaceType = scr_choose_step_sound(false);
            
            if (_surfaceType != "mud_step" && _surfaceType != "grass_step")
            {
                _sprite = 12955;
                
                if (other.isSlingAmmo)
                {
                    if (_surfaceType == "stone_step")
                        _snd = choose(2201, 553, 645, 167);
                    else
                        _snd = choose(2309, 110, 2208, 324);
                }
            }
            
            alarm[2] = -1;
            var _is_ground = scr_is_ground(x, y);
            
            if (!_is_ground)
                scr_audio_play_at(choose(124, 708, 230));
            
            if (other.isSlingAmmo)
            {
                if (_is_ground > 0)
                {
                    with (scr_animationCreate(x, y, _sprite))
                        image_xscale = -_hdirection;
                    
                    scr_audio_play_at(_snd);
                    var _targX = targ_x;
                    var _targY = targ_y;
                    targ_x = xstart + lengthdir_x(26, other.direction) + irandom_range(-6, 6);
                    targ_y = ystart + lengthdir_y(26, other.direction) + irandom_range(-6, 6);
                    
                    if (astar_get_cell(o_controller.newgrid, targ_x div 26, targ_y div 26) == -1)
                    {
                        targ_x = _targX;
                        targ_y = _targY;
                    }
                    
                    speed = 6;
                }
                else
                {
                    speed = 0;
                }
            }
            else
            {
                image_angle = (other.hspeed >= 0) ? -45 : -135;
                
                if (abs(other.vspeed) > abs(other.hspeed))
                    image_angle = -90;
                
                image_angle += angle_range;
                var _spr = __asset_get_index(sprite_get_name(other.sprite_index) + "_used");
                
                if (_spr != -1)
                    sprite_index = _spr;
                
                event_user(2);
                shader_diss = 200;
            }
        }
    }
}
else
{
    instance_create_depth(x, y, depth - 30, o_hit_blunt);
    scr_audio_play_at(choose(1461, 1462, 1463, 1464));
    
    with (scr_loot_drop(x, y, loot_object))
    {
        stack = 1;
        shader_diss = 300;
    }
}

if (instance_exists(owner) && owner.attack_result == "miss")
    scr_skill_call_passive(6501, owner, 5287, false, "miss");

with (o_pierce_through_missile)
{
    if (scr_array_get_index(arrow_id_array, other.id) != -1)
    {
        attack_result = "miss";
        target = other.target;
        event_user(0);
    }
}

scr_enemy_missile_agro();
__show_debug_message("ev1_end");
event_user(3);
