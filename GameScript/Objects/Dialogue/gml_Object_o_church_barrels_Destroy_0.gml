event_inherited();

repeat (1)
{
    var result = scr_linear_chance(85, 10, 5);
    
    if (result == 1)
    {
        repeat (irandom_range(1, 2))
            scr_loot(choose(4162, 4167, 4174, 4188, 4190, 4172), x, y, 100);
    }
    
    if (result == 2)
        scr_loot(choose(4118, 4122, 4124, 4129), x, y, 100);
}
