event_inherited();

if (!is_execute)
{
    if (scr_chance_value(5))
        scr_loot(choose(4224, 4232, 4150, 4156, 4133), x, y, 100);
    
    if (scr_chance_value(5))
        scr_loot(choose(4424, 4426, 4421, 4425, 4423, 4422), x, y, 100);
    
    if (scr_chance_value(2.5))
        scr_loot(choose(4118, 4122, 4129, 4124), x, y, 100);
    
    if (scr_chance_value(10))
        scr_loot(choose(4486, 4493, 4497, 4494, 4489), x, y, 100);
}
