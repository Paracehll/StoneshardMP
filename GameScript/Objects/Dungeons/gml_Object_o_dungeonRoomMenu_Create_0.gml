event_inherited();
depth = -12500;
scr_escapeButtonListAdd();
background = scr_guiCreateSimple(global.guiBaseContainerVisible, 4667, depth + 1);
buttonsContainer = scr_guiCreateContainer(id, 85, depth, 0, 0, 2);
scr_guiContainerChildrenSpaceUpdate(buttonsContainer, 0, 1);
var _roomsList = o_time_controller.pressetRoomList;
var _roomsListSize = ds_list_size(_roomsList);

for (var _i = 0; _i < _roomsListSize; _i++)
{
    var _button = scr_guiCreateSimple(buttonsContainer, 2810, depth - 1);
    
    with (_button)
    {
        roomIndex = ds_list_find_value(_roomsList, _i);
        roomName = room_get_name(roomIndex);
        event_user(15);
    }
}

with (buttonsContainer)
{
    scr_guiContainerRebuild(id);
    scr_guiContainerUpdate(id);
    
    for (var _i = 0; _i < guiChildrenCount; _i++)
    {
        with (ds_list_find_value(guiChildrenList, _i))
            scr_guiLayoutOffsetUpdate(id, (other.guiWidth - guiWidth) / 2);
    }
    
    scr_guiLayoutOffsetUpdate(id, (global.cameraWidth - guiWidth) / 2);
}
