if (scr_chance_value(33, 1))
{
    with (target)
    {
        if (!lock_movement && other.turns == 0)
        {
            scr_teleport(choose(3, 4), irandom(3));
            lock_movement = true;
            shine = 200;
            other.turns = 2;
        }
    }
}

if (turns > 0)
    turns--;

event_inherited();
