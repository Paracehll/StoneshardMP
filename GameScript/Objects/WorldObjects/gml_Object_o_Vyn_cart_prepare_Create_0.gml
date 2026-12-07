sprite_index = s_npc_Vyn;
event_inherited();
depth_add = -10;
idle_spr = sprite_index;
name = ds_list_find_value(global.npc_constant_name, 49);
id_name = "brew_vyn_cart";
occupation = "worker";
avatar = 14455;
idle_state = false;

with (npc_target)
    npc_sprite = 15209;
