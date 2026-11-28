event_inherited();

if (Rage_Scale < 100)
{
    Rage_Scale += (0.5 * damage);
    event_user(3);
}
