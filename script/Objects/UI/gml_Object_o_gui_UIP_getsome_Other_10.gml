if (!is_activate)
    exit;

var is_turn = 1;

with (o_inv_slot)
{
    if (owner == other.owner)
    {
        if (!object_is_ancestor(object_index, o_inv_note))
        {
            if (can_stack)
            {
                if (!select)
                {
                    if (scr_inventory_stack(o_inventory.id))
                    {
                        if (!audio_is_playing(drop_gui_sound))
                            audio_play_sound(drop_gui_sound, 4, false);
                    }
                }
            }
            else if (object_is_ancestor(object_index, o_inv_consum))
            {
                scr_consum_get_number();
                var cat = scr_consum_array_get("Cat", 0, 0);
                var pri = scr_consum_array_get("Price", 0, 1);
                
                if (cat == "treasure" || cat == "book" || cat == "scroll" || cat == "tool" || cat == "medicine" || cat == "bag" || (cat == "valuable" && pri > 50) || pri >= 300)
                {
                    if (scr_inventory_add(o_inventory.id))
                    {
                        if (is_turn)
                        {
                            scr_allturn();
                            is_turn = 0;
                        }
                        
                        if (!audio_is_playing(drop_gui_sound))
                            audio_play_sound(drop_gui_sound, 4, false);
                        
                        scr_steal();
                    }
                }
            }
            else if (ds_map_find_value(data, "rarity") == "Unique" || ds_map_find_value(data, "rarity") == "Legendary" || slot == "Amulet" || slot == "Ring")
            {
                if (scr_inventory_add(o_inventory.id))
                {
                    if (is_turn)
                    {
                        scr_allturn();
                        is_turn = 0;
                    }
                    
                    if (!audio_is_playing(drop_gui_sound))
                        audio_play_sound(drop_gui_sound, 4, false);
                    
                    scr_steal();
                }
            }
        }
    }
}

with (o_inv_gold)
    scr_characterGoldIncome();

scr_gold_count();
var opend = false;

with (o_inv_slot)
{
    if (owner == other.owner)
        opend = true;
}

if (!opend)
    alarm[2] = 1;
