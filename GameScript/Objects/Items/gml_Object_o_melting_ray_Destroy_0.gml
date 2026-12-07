event_inherited();

if (is_player(owner))
{
    if (instance_exists(target))
        scr_noise_produce(scr_noise_spell_cast(12), target.x div 26, target.y div 26);
}
