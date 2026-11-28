event_inherited();

if (attack_result != "miss")
{
    if (can_lose_stage)
    {
        stage -= 1;
        can_lose_stage = false;
    }
    
    duration++;
    event_user(5);
}
