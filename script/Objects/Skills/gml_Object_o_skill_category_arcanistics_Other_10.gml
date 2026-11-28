event_inherited();

if (!instance_exists(o_b_arcanistics))
{
    scr_effect_create(9622, 0);
}
else
{
    with (o_b_arcanistics)
    {
        stage++;
        event_user(5);
    }
}
