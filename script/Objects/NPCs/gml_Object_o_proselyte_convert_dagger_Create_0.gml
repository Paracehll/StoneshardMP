event_inherited();
scr_param("Proselyte Convert Dagger");
critDeathAnimationFraction = "Human";

loot_script = function()
{
    if (scr_chance_value(85))
    {
        var range = irandom_range(20, 60);
        
        with (scr_weapon_loot(scr_find_weapon_params(1, 1, "dagger"), x, y, 100, UnknownEnum.Value_1))
            scr_inv_atr_set("Duration", range);
    }
    else
    {
        scr_loot(4442, x, y, 15);
    }
    
    scr_weapon_loot(scr_find_weapon_params(1, 1, choose("Ring", "Amulet")), x, y, 3, UnknownEnum.Value_1);
    scr_loot(choose(4451, 4447, 4450, 4452, 4454, 4446, 4458), x, y, 7);
    scr_loot(choose(2774, 2689, 3034, 4501, 4320, 2268, 3242, 4330), x, y, 7);
    
    if (scr_chance_value(9, 1))
        scr_money_out(1 + irandom(6), x, y);
};

enum UnknownEnum
{
    Value_1 = 1
}
