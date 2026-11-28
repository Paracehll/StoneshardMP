event_inherited();

with (o_inventory)
{
    if (!is_start_equipment)
    {
        scr_atr_set_simple("Head", "s_DirwinHead");
        scr_atr_set_simple("BodySprite", sprite_get_name(s_human_male));
        scr_atr_set_simple("CorpseSprite", sprite_get_name(s_Dirwin_dead));
        scr_playerSpriteInit();
        
        if (!global.is_load_game)
        {
            scr_atr_set_simple("Head", "s_DirwinHead");
            scr_atr_set_simple("BodySprite", sprite_get_name(s_human_male));
            scr_atr_set_simple("CorpseSprite", sprite_get_name(s_Dirwin_dead));
            
            with (scr_equip("Worn Cloak", UnknownEnum.Value_1))
                scr_inv_atr_set("Duration", 100);
            
            with (scr_equip("Apprentice Cowl", UnknownEnum.Value_1))
                scr_inv_atr_set("Duration", 100);
            
            with (scr_equip("Dirwin Cloak", UnknownEnum.Value_6))
                scr_inv_atr_set("Duration", 100);
            
            with (scr_equip("Peasant Shoes", UnknownEnum.Value_1))
                scr_inv_atr_set("Duration", 100);
            
            with (scr_equip("Dirwin Shortbow", UnknownEnum.Value_6))
                scr_inv_atr_set("Duration", 100);
            
            repeat (2)
                scr_inventory_add_item(5277);
            
            with (scr_inventory_add_item(4774))
                scr_container_add_gold(250);
            
            with (scr_inventory_add_weapon("Commoner Dagger", UnknownEnum.Value_1))
                scr_inv_atr_set("Duration", 100);
            
            scr_inventory_add_item(4993);
            scr_inventory_add_item(5207);
            scr_inventory_add_item(5178);
            scr_inventory_add_item(5182);
            scr_inventory_add_item(5186);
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
