var index = irandom(image_number - 1);
event_inherited();
heal = 10;

if (instance_exists(o_player))
    heal = irandom_range(0.25 * o_player.max_hp, 0.75 * o_player.max_hp);

drop_gui_sound = 1086;
pickup_sound = 1085;
i_index = index;
max_charge = 1;
can_merge = false;
Weight = "Light";
Material = "glass";
scr_consum_atr(1);
base_price = 200;
identified = false;
is_bottle_slot = true;
ds_map_set(attributes_data, "Duration", 60);
scr_consum_set_attribute("Intoxication", 20);
scr_consum_set_attribute("Toxicity_Change", 0.25);
scr_consum_set_attribute("Toxicity_Resistance", -1);
