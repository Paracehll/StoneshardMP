event_inherited();

if (is_player(owner))
    scr_noise_produce(scr_noise_spell_cast(10), x div 26, y div 26);

if (count_of_bolts)
{
    event_user(2);
}
else if (!is_created)
{
    if (is_player(owner))
        scr_allturn();
}
