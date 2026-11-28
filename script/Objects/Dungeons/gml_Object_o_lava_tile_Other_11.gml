if (!instance_exists(owner))
    exit;

if (is_execute)
    exit;

if (previous_target == target)
{
    chance *= 1.05;
}
else
{
    previous_target = target;
    chance = 4 * (1 - (target.Fire_Resistance / 100));
}

with (target)
{
    if (object_is_ancestor(object_index, o_enemy) || object_is_ancestor(object_index, o_player))
    {
        scr_temp_incr_atr("Fire_Resistance", -5, 7, id, id);
        
        if (scr_chance_value(other.chance))
            scr_effect_create(5912, random_range(2, 3), id, other.owner);
    }
}

Fire_Damage = damage;
Bodypart_Target = choose("rlegs", "legs");

with (o_pass_skill_excess_heat)
{
    target = other.target;
    event_user(3);
}

event_inherited();

if (damage_done > 0)
    scr_audio_play_at(choose(1783, 1784, 1785, 1786));
