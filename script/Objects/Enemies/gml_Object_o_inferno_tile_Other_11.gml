if (is_execute)
    exit;

if (!instance_exists(owner))
    exit;

var _sec_damage = 1 + (0.15 * last_enemy_count);
var _count = 0;
var _owner = owner;
Fire_Damage = damage * _sec_damage;
last_enemy_count = 0;

with (o_inferno_tile)
{
    if (owner == _owner)
    {
        var _inst = scr_tile_get_instance(x, y, 0, 0);
        
        if (_inst && instance_exists(_inst) && object_is_ancestor(_inst.object_index, o_unit))
            _count++;
    }
}

with (o_inferno_tile)
{
    if (owner == _owner)
        last_enemy_count = _count;
}

Bodypart_Target = choose("rlegs", "legs");
event_inherited();

if (damage_done > 0)
{
    scr_audio_play_at(choose(1783, 1784, 1785, 1786));
    
    with (o_pass_skill_excess_heat)
    {
        target = other.target;
        event_user(3);
    }
}

first_move = false;
