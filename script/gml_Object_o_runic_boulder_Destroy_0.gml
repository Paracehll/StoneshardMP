event_inherited();

with (light)
    instance_destroy();

if (play_death)
{
    death_sound = choose(2034);
    
    if (!audio_is_playing(snd_runic_boulder_destoy_2))
        scr_audio_play_at(2034);
}

scr_destroy_aura();

with (o_controller)
    wallgrid_remove(other.x div 26, other.y div 26, 1);

with (o_fogrender)
    event_user(2);

if (instance_exists(owner) && instance_exists(last_attacker))
{
    if (last_attacker.id != owner.id && instance_is(last_attacker, 3804))
    {
        if (!scr_passive_skill_is_open(6540, owner) || scr_tile_distance(id, owner) > 2)
        {
            scr_damage_init();
            Arcane_Damage += (0.05 * owner.max_mp);
            scr_damage_with_calc(owner, true, 100, id, true);
            scr_effect_create(5930, irandom_range(4, 6), owner, owner);
        }
    }
}
