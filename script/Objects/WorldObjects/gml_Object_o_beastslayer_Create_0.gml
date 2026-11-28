event_inherited();
special_death_sound = 885;
__dsDebuggerListClear(emo_sound);
__dsDebuggerListClear(hey_sound);
ds_list_add(emo_sound, 1583, 1584, 1585, 1586);
ds_list_add(hey_sound, 1587, 1588, 1590, 1591);
__dsDebuggerListClear(cought_list);
ds_list_add(cought_list, 1261, 1262, 1263, 1264);

with (o_inventory)
{
    if (!is_start_equipment)
    {
        scr_atr_set_simple("Head", "s_HildaHead");
        scr_atr_set_simple("CorpseSprite", sprite_get_name(s_Hilda_dead));
        scr_atr_set_simple("BodySprite", sprite_get_name(s_dwarf_female));
        scr_playerSpriteInit();
        
        if (!global.is_load_game)
        {
            with (scr_equip("Worn Cloak", UnknownEnum.Value_1))
                scr_inv_atr_set("Duration", 100);
            
            with (scr_inventory_add_weapon("Savage Sling", UnknownEnum.Value_1))
                scr_inv_atr_set("Duration", 75);
            
            with (scr_equip("Hilda Spear", UnknownEnum.Value_6))
                scr_inv_atr_set("Duration", 100);
            
            with (scr_inventory_add_weapon("Commoner Dagger", UnknownEnum.Value_1))
                scr_inv_atr_set("Duration", 51);
            
            with (scr_equip("Apprentice Cowl", UnknownEnum.Value_1))
                scr_inv_atr_set("Duration", 80);
            
            with (scr_equip("Old Shirt", UnknownEnum.Value_1))
                scr_inv_atr_set("Duration", 80);
            
            with (scr_equip("Sharp Shoes", UnknownEnum.Value_1))
                scr_inv_atr_set("Duration", 60);
            
            with (scr_equip("Hilda Amulet", UnknownEnum.Value_6))
                scr_inv_atr_set("Duration", 100);
            
            with (scr_equip("Norse Belt", UnknownEnum.Value_1))
                scr_inv_atr_set("Duration", 80);
            
            with (scr_equip("Leather Bracers", UnknownEnum.Value_1))
                scr_inv_atr_set("Duration", 75);
            
            scr_inventory_add_item(3451);
            
            with (scr_inventory_add_item(4774))
                scr_container_add_gold(180);
            
            scr_inventory_add_item(4907);
            scr_inventory_add_item(5226);
            scr_inventory_add_item(5207);
            
            repeat (2)
                scr_inventory_add_item(5184);
            
            scr_inventory_add_item(5080);
            scr_inventory_add_item(5178);
            scr_inventory_add_item(1349);
            scr_inventory_add_item(1711);
            scr_inventory_add_item(5182);
            scr_inventory_add_item(622);
            var _list = scr_atr("recipesConsumsOpened");
            ds_list_add(_list, "hilda_trinket");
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
