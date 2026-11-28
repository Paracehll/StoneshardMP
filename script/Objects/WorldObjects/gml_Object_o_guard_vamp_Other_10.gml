event_inherited();

if (is_walkout)
{
    turns--;
    scr_turn_npc(x + 26, y);
    alarm[8] = 10;
}

if (turns <= 0)
    instance_destroy();
