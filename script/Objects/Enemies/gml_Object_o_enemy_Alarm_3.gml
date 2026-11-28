event_inherited();

if (buffs_loading_list != -4)
{
    loadSelfBuffs(buffs_loading_list);
    buffs_loading_list = __dsDebuggerListDestroy(buffs_loading_list);
}

if (global.floor_counter == 0 && has_torch && !scr_instance_exists_in_list(3234))
    scr_enemy_toggle_torch(false);
