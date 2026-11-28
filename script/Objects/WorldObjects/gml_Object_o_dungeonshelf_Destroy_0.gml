event_inherited();

if (!is_execute)
{
    var category1 = choose(4365, 4362, 4377, 4373, 4388, 4388, 4384, 4380, 4412, 4406);
    
    if (scr_chance_value(10))
        scr_loot(choose(4501, 4509, 4493, 4497, 4494, 4489, 4313, 4492), x, y, 100);
    
    if (scr_chance_value(5))
        scr_loot(choose(4328, 4326, 4323, 4310, 4310, 4277, 4279, 4278, 4274, 4268), x, y, 100);
    
    if (scr_chance_value(5))
        scr_loot(choose(4445, 4458, 4452, 4459, 4460, 4472, 4473, 4467, 4468, 4439, 4130, category1), x, y, 100);
}
