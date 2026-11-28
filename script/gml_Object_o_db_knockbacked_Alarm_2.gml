event_inherited();

with (o_enemy_pass_unsteady_gait)
{
    if (owner == other.target)
        event_user(3);
}
