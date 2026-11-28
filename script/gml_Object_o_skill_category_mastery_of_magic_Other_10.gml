event_inherited();

if (!instance_exists(o_b_magic_mastery))
{
    scr_effect_create(3199, 0);
}
else
{
    with (o_b_magic_mastery)
    {
        stage++;
        event_user(5);
    }
}
