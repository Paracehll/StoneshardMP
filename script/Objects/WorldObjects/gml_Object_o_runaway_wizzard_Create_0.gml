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
        scr_atr_set_simple("Head", "s_JonnaHead");
        scr_atr_set_simple("BodySprite", sprite_get_name(s_human_female));
        scr_atr_set_simple("CorpseSprite", sprite_get_name(s_Jonna_dead));
        scr_playerSpriteInit();
        
        if (!global.is_load_game)
        {
            with (scr_equip("Worn Cloak", UnknownEnum.Value_1))
                scr_inv_atr_set("Duration", 100);
            
            with (scr_equip("Apprentice Cowl", UnknownEnum.Value_1))
                scr_inv_atr_set("Duration", 100);
            
            with (scr_equip("Jonna Mantle", UnknownEnum.Value_6))
                scr_inv_atr_set("Duration", 100);
            
            with (scr_equip("Jonna Gloves", UnknownEnum.Value_6))
                scr_inv_atr_set("Duration", 100);
            
            with (scr_equip("Peasant Shoes", UnknownEnum.Value_1))
                scr_inv_atr_set("Duration", 100);
            
            with (scr_inventory_add_item(4774))
                scr_container_add_gold(250);
            
            with (scr_equip("Travelling Staff", UnknownEnum.Value_1))
                scr_inv_atr_set("Duration", 100);
            
            scr_inventory_add_item(4995);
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
