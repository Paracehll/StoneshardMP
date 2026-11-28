function scr_dungeon_debug_draw()
{
    if (!instance_exists(o_dungeon_controller))
        exit;
    
    var _resolutionDataArray = scr_cameraResolutionGet();
    var _cameraX = global.cameraX div 26;
    var _cameraY = global.cameraY div 26;
    var _width = _resolutionDataArray[0] div 26;
    var _height = _resolutionDataArray[1] div 26;
    var _canvasGrid = o_dungeon_controller.canvasGrid;
    var _floorRoomsList = o_dungeon_controller.floorRoomsList;
    var _size = ds_list_size(_floorRoomsList);
    
    if (o_dungeon_controller.settings.Modification == "fever")
    {
        if (instance_exists(o_db_fever) && instance_exists(o_player))
        {
            draw_text_ext_transformed(o_player.x + 10, o_player.y + 10, "stage:" + string(o_db_fever.stage), 10, 300, 0.5, 0.5, 0);
            draw_text_ext_transformed(o_player.x + 10, o_player.y + 20, "bleedChange:" + string(o_db_fever.bleedChange), 10, 300, 0.5, 0.5, 0);
        }
    }
    
    for (var i = 0; i < _size; i++)
    {
        var _room = ds_list_find_value(_floorRoomsList, i);
        scr_drawText((_room.X * 26) + 5, ((_room.Y * 26) + 5) - 26, _room.Name + " " + string(_room.X) + ":" + string(_room.Y), 16777215, 0, 0, global.f_dmg, 0.6);
        scr_drawText((_room.X * 26) + 5, ((_room.Y * 26) + 15) - 26, _room.Type, 16777215, 0, 0, global.f_dmg, 0.6);
    }
    
    for (var _x = _cameraX; _x < (_width + _cameraX); _x++)
    {
        for (var _y = _cameraY; _y < (_cameraY + _height); _y++)
        {
            if (_x > 0 && _y > 0 && _y < ds_grid_height(_canvasGrid) && _x < ds_grid_width(_canvasGrid))
            {
                var _canvasTile = ds_grid_get(_canvasGrid, _x, _y);
                
                if (_canvasTile != 0)
                {
                    var _xx = _x * 26;
                    var _yy = _y * 26;
                    
                    if (global.debugTile)
                        scr_drawText(_xx + 2, _yy + 2, string(_x) + ":" + string(_y), 16777215, 0, 0, global.f_dmg, 0.3, 0.2);
                    
                    var status = "";
                    
                    switch (_canvasTile.Type)
                    {
                        case "ClearTile":
                            status = "CA";
                            break;
                        
                        case "Collision":
                            status = "Cl";
                            break;
                        
                        case "Trap":
                            status = "Tr";
                            break;
                        
                        case "TrapActivate":
                            status = "Tra";
                            break;
                        
                        case "DestroyerTag":
                            status = "D";
                            break;
                        
                        case "Enter":
                            status = "En";
                            break;
                        
                        case "Exit":
                            status = "Ex";
                            break;
                        
                        case "Boss":
                            status = "Bs";
                            break;
                        
                        case "VerticalDoor":
                            status = "Vd";
                            break;
                        
                        case "VerticalDoorBig":
                            status = "Vdb";
                            break;
                        
                        case "HorizontalDoor":
                            status = "Hd";
                            break;
                        
                        case "HorizontalDoorBig":
                            status = "Hdb";
                            break;
                        
                        case "Free":
                            status = "Fr";
                            break;
                        
                        case "ForceCollision":
                            status = "Fc";
                            break;
                        
                        case "Null":
                            status = "Nu";
                            break;
                        
                        case "MobSpawner":
                            status = "Ms";
                            break;
                        
                        default:
                            break;
                    }
                    
                    if (global.debugTile)
                    {
                        if (variable_struct_exists(_canvasTile, "Clear"))
                        {
                            var status2 = _canvasTile.Clear ? "C" : "NC";
                            scr_drawText(_xx + 13, _yy + 13, status2, 255, 0, 0, global.f_dmg, 0.4, 0.3);
                        }
                        
                        scr_drawText((_xx + 26) - 10, (_yy + 26) - 10, status, 16777215, 0, 0, global.f_dmg, 0.4, 0.3);
                    }
                }
            }
        }
    }
}
