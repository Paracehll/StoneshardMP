event_inherited();

if (is_player(owner))
{
    scr_allturn();
    scr_noise_produce(scr_noise_spell_cast(20), x div 26, y div 26);
}
