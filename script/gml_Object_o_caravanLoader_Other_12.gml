if (global.caravanUpgradeKeyLast == "N/A")
{
    with (instance_create_depth(caravanX, caravanY, 0, o_area_marker))
    {
        openLocation = false;
        image_xscale = scr_round_cell(other.caravanWidth);
        image_yscale = scr_round_cell(other.caravanHeight);
        text = ds_map_find_value_ext(global.location_titles, "CaravanCamp", "N/A");
    }
}
else
{
    var _title = ds_list_find_value(global.other_hover, 75);
    var _subtitle = ds_map_find_value_ext(global.caravan_upgrade_names, global.caravanUpgradeKeyLast, "N/A");
    
    with (scr_notificationCreate(8006, _title, _subtitle, room_speed * 2))
        scr_guiLayoutOffsetUpdate(id, (global.cameraWidth - sprite_width) / 2, (global.cameraHeight / 2) - 140);
}

var _x = upgradeAreaX + (upgradeAreaWidth / 2);
var _y = upgradeAreaY + (upgradeAreaHeight / 2);

if (_x != -1 && _y != -1)
{
    with (instance_create_depth(_x, _y, 0, o_cutscene_controller))
    {
        event_user(0);
        alarm[1] = room_speed * 2;
        
        delayedScript = function()
        {
            cameraFocus = false;
            scr_camera_reset();
        };
        
        cameraFocus = true;
    }
    
    scr_fogRegionOpen(_x, _y, 5, false, false);
}
