event_inherited();
c_index = 4;

with (o_inventory)
{
    if (!is_start_equipment)
    {
        scr_atr_set_simple("Head", "s_MahirHead");
        scr_atr_set_simple("CorpseSprite", sprite_get_name(s_Mahir_dead));
        scr_atr_set_simple("BodySprite", sprite_get_name(s_elf_male));
        scr_playerSpriteInit();
        
        if (!global.is_load_game)
        {
            with (scr_equip("Worn Cloak", UnknownEnum.Value_1))
                scr_inv_atr_set("Duration", 100);
            
            with (scr_equip("Travelling Staff", UnknownEnum.Value_1))
                scr_inv_atr_set("Duration", 75);
            
            with (scr_equip("Apprentice Cowl", UnknownEnum.Value_1))
                scr_inv_atr_set("Duration", 100);
            
            with (scr_equip("Mahir Robe", UnknownEnum.Value_6))
                scr_inv_atr_set("Duration", 75);
            
            with (scr_equip("Mahir Boots", UnknownEnum.Value_6))
                scr_inv_atr_set("Duration", 75);
            
            with (scr_inventory_add_item(4774))
                scr_container_add_gold(300);
            
            repeat (3)
                scr_inventory_add_item(4969);
            
            with (scr_inventory_add_item(5208))
                charge = 2;
            
            scr_inventory_add_item(5207);
            
            repeat (2)
                scr_inventory_add_item(5186);
            
            scr_inventory_add_item(5178);
            scr_inventory_add_item(5182);
            scr_inventory_add_item(5236);
            scr_inventory_add_item(1711);
            scr_inventory_add_item(1349);
            scr_inventory_add_item(1403);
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
