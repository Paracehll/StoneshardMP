event_inherited();
attack_count++;

if (attack_count == 6)
{
    attack_count = 0;
    
    with (owner)
    {
        CRT += 99;
        Bleeding_Chance += 66;
    }
}
