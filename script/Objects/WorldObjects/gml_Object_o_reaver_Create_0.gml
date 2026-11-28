event_inherited();

with (o_inventory)
{
    if (!is_start_equipment)
    {
        scr_atr_set_simple("Head", "s_JogrimHead");
        scr_atr_set_simple("CorpseSprite", sprite_get_name(s_Jorgrim_dead));
        scr_atr_set_simple("BodySprite", sprite_get_name(s_dwarf_male));
        scr_playerSpriteInit();
        
        if (!global.is_load_game)
        {
            scr_atr_set_simple("Head", "s_JogrimHead");
            scr_atr_set_simple("CorpseSprite", sprite_get_name(s_Jorgrim_dead));
            scr_atr_set_simple("BodySprite", sprite_get_name(s_dwarf_male));
            
            with (scr_equip("Worn Cloak", UnknownEnum.Value_1))
                scr_inv_atr_set("Duration", 100);
            
            with (scr_equip("Jorgrim Pendant", UnknownEnum.Value_6))
                scr_inv_atr_set("Duration", 100);
            
            with (scr_equip("Homemade Blade", UnknownEnum.Value_1))
                scr_inv_atr_set("Duration", 100);
            
            with (scr_equip("Makeshift Axe", UnknownEnum.Value_1))
                scr_inv_atr_set("Duration", 100);
            
            with (scr_equip("Apprentice Cowl", UnknownEnum.Value_1))
                scr_inv_atr_set("Duration", 100);
            
            with (scr_equip("Fur Vest", UnknownEnum.Value_1))
                scr_inv_atr_set("Duration", 100);
            
            with (scr_equip("Jorgrim Belt", UnknownEnum.Value_6))
                scr_inv_atr_set("Duration", 100);
            
            with (scr_equip("Peasant Shoes", UnknownEnum.Value_1))
                scr_inv_atr_set("Duration", 100);
            
            with (scr_inventory_add_item(4774))
                scr_container_add_gold(300);
            
            scr_inventory_add_item(3009);
            scr_inventory_add_item(5207);
            scr_inventory_add_item(5209);
            scr_inventory_add_item(5178);
            scr_inventory_add_item(5182);
            scr_inventory_add_item(5184);
            scr_inventory_add_item(5186);
            scr_inventory_add_item(5186);
            scr_inventory_add_item(5236);
            scr_inventory_add_item(1711);
            scr_inventory_add_item(1349);
        }
        else
        {
            scr_load_player();
        }
        
        with (other.id)
            alarm[11] = 3;
    }
    
    is_start_equipment = true;
}

enum UnknownEnum
{
    Value_1 = 1,
    Value_6 = 6
}
