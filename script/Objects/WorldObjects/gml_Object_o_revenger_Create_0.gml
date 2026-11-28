event_inherited();
c_index = 4;

with (o_inventory)
{
    if (!is_start_equipment)
    {
        scr_atr_set_simple("Head", "s_VelmirHead");
        scr_atr_set_simple("CorpseSprite", sprite_get_name(s_Velmir_dead));
        scr_atr_set_simple("BodySprite", sprite_get_name(s_human_male));
        scr_playerSpriteInit();
        
        if (!global.is_load_game)
        {
            with (scr_equip("Worn Cloak", UnknownEnum.Value_1))
                scr_inv_atr_set("Duration", 100);
            
            with (scr_equip("Velmir Ring", UnknownEnum.Value_6))
                scr_inv_atr_set("Duration", 100);
            
            with (scr_equip("Peasant Spear", UnknownEnum.Value_1))
                scr_inv_atr_set("Duration", 100);
            
            with (scr_inventory_add_weapon("Training Crossbow", UnknownEnum.Value_1))
                scr_inv_atr_set("Duration", 100);
            
            with (scr_inventory_add_weapon("Skadian Helmet", UnknownEnum.Value_1))
                scr_inv_atr_set("Duration", 45);
            
            with (scr_equip("Apprentice Cowl", UnknownEnum.Value_1))
                scr_inv_atr_set("Duration", 100);
            
            with (scr_equip("Velmir Caftan", UnknownEnum.Value_6))
                scr_inv_atr_set("Duration", 100);
            
            with (scr_equip("Peasant Shoes", UnknownEnum.Value_1))
                scr_inv_atr_set("Duration", 100);
            
            with (scr_inventory_add_item(4774))
                scr_container_add_gold(250);
            
            scr_inventory_add_item(4999);
            scr_inventory_add_item(5207);
            scr_inventory_add_item(5178);
            scr_inventory_add_item(5178);
            scr_inventory_add_item(5183);
            scr_inventory_add_item(5186);
            scr_inventory_add_item(5186);
            scr_inventory_add_item(5234);
            scr_inventory_add_item(1711);
            scr_inventory_add_item(1349);
            scr_inventory_add_item(5282);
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
