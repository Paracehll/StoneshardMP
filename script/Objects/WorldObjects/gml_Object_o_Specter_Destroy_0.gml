event_inherited();

with (o_enemy_pass_restless_souls)
{
    if (instance_exists(owner))
    {
        if (owner.callerId == other.callerId)
            save_counter = max(0, save_counter - 1);
    }
}
