if (action == "Move_Dummy")
{
    with (scr_guiCreateInteractive(global.guiBaseContainerVisible, 2951, depth, -15000, -15000))
    {
        parent = other.id;
        indicator = __asset_get_index(sprite_get_name(other.sprite_index) + "_indicator");
    }
}
else
{
    var _room_entity_type = roomEntityType;
    var _room_entity_tag = roomEntityTag;
    var _room_entity_preset_tag = roomEntityPresetTag;
    var _object = 3958;
    
    if (object_index == o_dummy)
        _object = 755;
    else if (object_index == o_dummymedium)
        _object = 1252;
    
    with (scr_enemy_create(x, y, _object, false))
    {
        depth = other.depth;
        scr_collision_add(o_controller.newgrid, x div 26, y div 26);
        scr_locationRoomEntityGenerateType(id, _room_entity_type);
        scr_locationRoomEntityGenerateTag(id, _room_entity_tag);
        scr_locationRoomEntityGeneratePresetTag(id, _room_entity_preset_tag);
    }
    
    instance_destroy_enemy_not_execute();
}
