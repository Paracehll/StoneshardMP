event_user(1);
var _stagger_chance = 0;
var _resonance_chance = 0;

if (live_call())
    return global.live_result;

if (instance_exists(owner))
{
    Shock_Damage = math_round(10 * ((100 + owner.Electromantic_Power) / 100));
    _stagger_chance = math_round(50 * ((owner.Magic_Power + owner.Electromantic_Power) / 100));
    _resonance_chance = math_round(80 * ((owner.Magic_Power + owner.Electromantic_Power) / 100));
    
    if (is_crit)
        _stagger_chance *= max(1, owner.Miracle_Power / 100);
}

event_inherited();

with (target)
{
    scr_noise_produce(scr_noise_spell_cast(16), x div 26, y div 26);
    scr_audio_play_at(710);
}

if (!is_shield_block)
{
    scr_skill_call_passive(9578, owner, target, false, "", damage_done);
    
    if (is_player(owner))
    {
        with (o_pass_skill_chain_reaction)
        {
            target = other.target;
            event_user(3);
        }
    }
    
    if (!instance_exists(target) || target.HP < 1)
        scr_skill_call_passive(2204, owner, target);
    
    if (instance_exists(target))
    {
        if (object_is_ancestor(target.object_index, o_unit))
        {
            if (scr_chance_value(_stagger_chance - target.Stun_Resistance))
                scr_effect_create(5917, 2, target, owner);
            
            if (scr_chance_value(_resonance_chance - target.Shock_Resistance))
            {
                var _impulse = scr_instance_exists_in_list(9587, target.buffs);
                
                if (!_impulse)
                {
                    scr_effect_create(4934, 4, target, owner);
                }
                else
                {
                    with (_impulse)
                        scr_modifer_duration_change(6);
                }
            }
            
            scr_effect_create(1943, 1, target, target);
            scr_skill_category_change_KD(5843, 2);
        }
        
        scr_skill_electromancy_water(target, Shock_Damage / 2);
    }
}

var _target_array = array_create(0);

with (o_unit)
{
    if (!scr_instance_exists_in_list(1943) && id != other.owner && id != other.target)
    {
        var _distance = scr_tile_distance(id, other.target);
        
        if (_distance <= 8)
        {
            var _resonance = scr_instance_exists_in_list(4934);
            var _impulse = scr_instance_exists_in_list(9587);
            
            if (_impulse || _resonance)
                array_push(_target_array, id, _distance);
        }
    }
}

var _min_distance = 100;
var _target = -4;
var _size = array_length(_target_array);
var _boogaloCounter = 0;

for (var i = 0; i < _size; i += 2)
{
    var _distance = _target_array[i + 1];
    
    if (_distance < _min_distance)
    {
        _target = _target_array[i];
        _min_distance = _distance;
    }
    
    with (_target_array[i])
    {
        var _ballighting = instance_nearest(x, y, o_ball_lightning);
        
        if (_ballighting)
        {
            var _shift = 26 * _ballighting.tile_region_size;
            
            if (collision_rectangle(_ballighting.x - _shift, _ballighting.y - _shift, _ballighting.x + _shift, _ballighting.y + _shift, id, false, false))
                _boogaloCounter++;
        }
    }
}

if (_boogaloCounter >= 2)
    scr_steam_achivment("Electric_Boogalo");

repeat (8 + random(4))
{
    with (instance_create_depth(x + random_range(-3, 3), y, 0, o_lighting_particle))
    {
        speed = 4 + random(4);
        direction = random_range(20, 160);
    }
}

if (_target)
{
    with (instance_create_depth(target.x, target.y, 0, object_index))
    {
        damage = other.damage;
        name = other.name;
        owner = other.owner;
        is_crit = other.is_crit;
        target_x = x;
        target_y = y;
        target = _target;
        is_flying = false;
        var _pointCenter = scr_findMaskCenter(target);
        direction = point_direction(x, y, _pointCenter[0], _pointCenter[1]);
    }
}
else if (is_player(owner))
{
    scr_allturn();
}
