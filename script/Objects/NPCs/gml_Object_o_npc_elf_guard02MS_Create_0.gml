event_inherited();
idle_state = false;
__dsDebuggerListClear(myfloor_list);
ds_list_add(myfloor_list, "S1", "S1", "S1", "H1");
name = ds_list_find_value(global.npc_constant_name, 64);
occupation = "elf_guard";
