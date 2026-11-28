function scr_dungeonSmoothReroll(arg0 = true)
{
    o_dungeon_controller.isSmoothRestart = true;
    o_dungeon_controller.isPlayerCreate = false;
    global.position_tag = "dungeonExit";
    global.floor_counter = 0;
    
    if (arg0)
        scr_globaltile_dungeon_set("dungeon_is_open", false);
    
    scr_globaltile_dungeon_set("boss_alive", false);
    
    if (arg0)
    {
        scr_globaltile_dungeon_set("generatorVersion", "5<5<5<5<5");
        scr_guiCreateContainer(global.guiBaseContainerVisible, 1868);
    }
    
    instance_create_depth(0, 0, 0, o_contract_delete_player_observer);
    
    with (o_dungeon_controller)
        instance_destroy();
    
    scr_smoothRoomChange(scr_globaltile_get_room());
}
