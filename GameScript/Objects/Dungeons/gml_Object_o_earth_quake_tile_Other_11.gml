if (!instance_exists(owner))
    exit;

if (!instance_exists(target))
    exit;

if (target.object_index == o_stone_spikes_instance)
    exit;

if (target.object_index == o_runic_boulder)
    exit;

if (is_execute)
    exit;

Blunt_Damage = (4 * (owner.Magic_Power + owner.Geomantic_Power)) / 100;
Bodypart_Target = choose("rlegs", "legs");
var _is_crit = is_crit;
is_crit = false;
event_inherited();
is_crit = _is_crit;
scr_audio_play_at(choose(2037, 2038, 2039));
var _mp = max(math_round((((3 * (owner.Magic_Power + owner.Geomantic_Power)) / 100) * owner.max_mp) / 100));
var _mp_limit = owner.WIL;
var _daze_chance = (5 * (owner.Magic_Power + owner.Geomantic_Power)) / 100;

with (target)
{
    scr_restore_mp(id, -min((_mp / 100) * max_mp, _mp_limit));
    scr_temp_incr_atr("Stun_Resistance", -5, other.duration, id, id);
    scr_temp_incr_atr("Knockback_Resistance", -10, other.duration, id, id);
    
    if (scr_chance_value(_daze_chance - Stun_Resistance))
        scr_effect_create(5920, 3 * other.is_crit, id, other.owner);
}

first_move = false;
