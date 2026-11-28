sprite_index = s_npc_stableman;
event_inherited();
depth_add = -10;
idle_spr = sprite_index;
name = ds_list_find_value(global.npc_constant_name, 5);
id_name = "osbrook_stableman_cart";
occupation = "stableman";
avatar = 7607;
idle_state = false;

with (npc_target)
    npc_sprite = 7156;
