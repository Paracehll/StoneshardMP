event_user(5);
var dmg = ds_map_find_value(data, "Pure_Damage_Self");
dmg = scr_pure_damage(id, target, dmg, false);

with (target)
{
    if (other.owner != id)
        last_attacker = other.owner;
    
    if (HP >= 1)
    {
        scr_injuryChange(id, other.id_name, -1);
        scr_blood_emit(2 + random(3), 4 + random(6), image_xscale * 180, 0);
        scr_audio_play_at(choose(1467, 1468, 1469, 1471, 1472, 1473, 1474, 1475));
        bleedingDamage += dmg;
    }
}

shine = 200;
event_inherited();
