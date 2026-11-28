function scr_loot_church_wardrobe_p()
{
    repeat (1 + scr_chance_value(15) + scr_chance_value(10) + scr_chance_value(5))
    {
        var result = scr_linear_chance(60, 10, 10, 10, 10);
        
        if (result == 1)
        {
            with (scr_inventory_add_weapon(scr_find_weapon_params(2, 8, scr_loot_weapon())))
                scr_inv_atr_set("Duration", irandom_range(70, 90));
        }
        else if (result == 2)
        {
            with (scr_inventory_add_weapon(scr_find_weapon_params(2, 8, scr_loot_armor())))
                scr_inv_atr_set("Duration", irandom_range(70, 90));
        }
        
        if (result == 3)
        {
            scr_inventory_add_item(choose(5182, 5183, 5178, 5186));
        }
        else if (result == 4)
        {
            var category1 = choose("Hood", "Peasant Hat", "Arming Cap", "Padded Coif", "Mail Coif", "Cervellier", "Cone Helmet", "Apprentice Mage Cowl", "Wanderer Cowl", "Apprentice Cowl");
            var category2 = choose("Townsman Garment", "Fur Vest", "Leather Vest", "Doublet", "Padded Leather Vest", "Padded Doublet", "Pourpoint", "Gambeson", "Quilted Coat", "Long Gambeson", "Mirror Quilted Coat", "Apprentice Mage Robe", "Wanderer Mantle");
            var category3 = choose("Leather Gloves", "Leather Bracers", "Blacksmith Mittens", "Falconeer Gloves", "Tied Gloves", "Splint Vambraces", "Travelling Shoes", "Town Shoes", "Riding Boots", "Hide Boost", "Tanned Boots", "Leather Belt", "Footman Girdle", "Waistband");
            
            with (scr_inventory_add_weapon(choose(category1, category2, category3)))
                scr_inv_atr_set("Duration", irandom_range(60, 80));
        }
    }
}
