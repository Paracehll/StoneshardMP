event_inherited();
var _target_array = [];
var _owner_id = owner;

if (instance_exists(owner) && instance_exists(target))
{
    Shock_Damage = math_round(3 * ((100 + owner.Electromantic_Power) / 100));
    
    with (owner)
        other.Armor_Piercing = -15 + (1.5 * PRC);
    
    if (is_player(owner))
        _owner_id = owner.id;
    
    with (o_unit)
    {
        if (scr_tile_distance(id, other.target) <= 1 && id != _owner_id)
            array_push(_target_array, id);
    }
}

with (target)
{
    if (audio_is_playing(snd_skill_staticfield_hit))
        audio_stop_sound(snd_skill_staticfield_hit);
    
    scr_audio_play_at(6);
}

var _size = array_length(_target_array);

if (_size)
    scr_onUnitEffectSpritePlayOnce(field_effect_id, 9066);

for (var i = 0; i < _size; i++)
{
    var _target = _target_array[i];
    var _immob_exist = scr_instance_exists_in_list(5922, _target.buffs);
    
    if (_immob_exist)
        Shock_Damage *= 2;
    
    var _dmg = scr_damage_with_calc(_target, true, 0, id, true);
    
    if (_immob_exist)
        Shock_Damage /= 2;
    
    if (_dmg)
    {
        scr_temp_effect_update(object_index, _target, "Shock_Resistance", -4, 10, 5);
        scr_skill_call_passive(9578, owner, _target, false, "", _dmg);
    }
    
    if (instance_exists(_target))
    {
        if (scr_chance_value(math_round(7 * ((owner.Magic_Power + owner.Electromantic_Power) / 100)) - _target.Knockback_Resistance))
            scr_effect_create(5922, 2, _target, owner);
    }
    
    repeat (4 + random(4))
    {
        with (instance_create_depth(target.x + random_range(-3, 3), target.y, 0, o_lighting_particle))
        {
            speed = 4 + random(4);
            direction = random_range(20, 160);
        }
    }
}

if (owner != target)
{
    if (!instance_exists(target) || target.HP < 1)
        scr_skill_call_passive(2204, owner, target);
}
