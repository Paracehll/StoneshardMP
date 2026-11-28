event_inherited();
size = "large";
is_execute = false;
in_grid = false;
name = ds_list_find_value(global.inv_text, 7);
can_broke = false;
loot_script_key = "catacombsMedishelf";

if (0 || global.playerGridX == -4)
    loot_script = scr_loot_cabinetCatacombs;
