event_inherited();

if (instance_exists(target))
{
    if (can_lose_stage && !target.is_offhand_attack)
    {
        can_lose_stage = false;
        stage--;
        event_user(5);
    }
}
