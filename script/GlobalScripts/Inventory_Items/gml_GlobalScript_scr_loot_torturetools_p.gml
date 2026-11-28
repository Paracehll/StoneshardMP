function scr_loot_torturetools_p()
{
    repeat (1)
    {
        var result = scr_linear_chance(60, 15, 5, 3, 10, 7);
        
        if (result == 1)
            scr_inventory_add_item(choose(5190, 5196, 5184, 5178, 5186, 5182, 5183));
        else if (result == 2)
            scr_inventory_add_item(choose(5192, 5179, 5236, 434, 5234));
        else if (result == 3)
            scr_inventory_add_item(choose(5187, 5198, 5203, 5200));
        else if (result == 4)
            scr_inventory_add_weapon(choose("Battle Cleaver", "Inelaborate Falchion", "Homemade Blade", "Hunter Hatchet", "Heavy Club", "Reinforced Club", "Spiked Club", "Shiv", "Commoner Dagger", "Dirk", "Travelling Dagger", "Chain", "Rusted Shackles"));
        else if (result == 5)
            scr_inventory_add_item(choose(5152, 5147, 5156, 5165, 5166, 5161));
    }
}
