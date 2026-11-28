if (!variable_global_exists("manualSaveToggleKey"))
{
    ini_open("manualsave.ini");
    global.manualSaveToggleKey = ini_read_real("settings", "toggleKey", 116);
    global.manualSaveToggleKey2 = ini_read_real("settings", "toggleKey2", -1);
    ini_write_real("settings", "toggleKey", global.manualSaveToggleKey);
    ini_write_real("settings", "toggleKey2", global.manualSaveToggleKey2);
    ini_close();
}

if (!variable_global_exists("manualSavePending"))
    global.manualSavePending = 0;

if ((keyboard_check_pressed(global.manualSaveToggleKey) || (global.manualSaveToggleKey2 != -1 && keyboard_check_pressed(global.manualSaveToggleKey2))) && global.manualSavePending <= 0 && instance_exists(o_player) && global.UI_is_on && !scr_is_cutscene())
{
    scr_slotSaveTitleKeyPrepare();
    scr_slotSaveScreenshotPrepare();
    global.manualSavePending = 3;
}

if (global.manualSavePending > 0)
{
    global.manualSavePending -= 1;
    
    if (global.manualSavePending == 0)
    {
        with (o_cullingController)
            event_user(2);
        
        with (o_roomEntitySaver)
            event_perform(ev_alarm, 0);
        
        with (o_caravanSaver)
            event_user(0);
        
        with (o_fogrender)
            event_user(1);
        
        scr_globaltile_timestamp_set(scr_locationRoomGenerateTag(), scr_timeGetTimestamp(), global.locationX, global.locationY);
        scr_savegame(room_get_name(room), 1);
        
        with (o_cullingController)
            event_user(1);
        
        var _msMsgArr = ["", "Сохранено", "Saved", "已保存", "Gespeichert", "Guardado", "Enregistré", "Salvato", "Salvo", "Zapisano", "Kaydedildi", "セーブ完了", "저장 완료"];
        scr_actionsLogAddMessage("~lg~" + _msMsgArr[clamp(global.language, 1, 12)] + "~/~");
    }
}

var _menuOffsetLeft = 0;
var _menuOffsetRight = 0;
var _menuOffsetTop = 0;
var _menuOffsetBottom = 0;
var _menusOffsetX = 0;
var _menusOffsetY = 0;
var _borderOffsetX = borderOffset;
var _borderOffsetY = borderOffset;
var _xx = 0;
var _yy = 0;
var _free = instance_exists(oCameraFree);
var _static = instance_exists(oCameraStatic);

if (!freeCamera && instance_exists(following_target))
{
    if (instance_is(following_target, 3804))
    {
        x = lerp(x, following_target.draw_x + offsetX, lerpSpeedX);
        y = lerp(y, following_target.draw_y + offsetY, lerpSpeedY);
    }
    else
    {
        x = lerp(x, following_target.x + offsetX, lerpSpeedX);
        y = lerp(y, following_target.y + offsetY, lerpSpeedY);
    }
}

x += (dragOffsetX + edgeOffsetX);
y += (dragOffsetY + edgeOffsetY);

if (global.centerCamera)
{
    with (o_trade_inventory)
        _menuOffsetLeft += sprite_width;
    
    with (o_craftingMenu)
        _menuOffsetLeft += sprite_width;
    
    with (o_character_panel)
    {
        if (active)
            _menuOffsetLeft += sprite_width;
    }
    
    with (o_stash_inventory_left)
    {
        if (active)
            _menuOffsetLeft += sprite_width;
    }
    
    with (o_skillmenu)
    {
        if (active)
            _menuOffsetRight += sprite_width;
    }
    
    with (o_inventory)
    {
        if (active)
            _menuOffsetRight += sprite_width;
    }
    
    with (o_stash_inventory_right)
    {
        if (active)
            _menuOffsetRight += sprite_width;
    }
    
    _menusOffsetX = _menuOffsetRight - _menuOffsetLeft;
    _menusOffsetY = _menuOffsetBottom - _menuOffsetTop;
    _borderOffsetX = max(0, _borderOffsetX - _menuOffsetLeft - _menuOffsetRight);
}

if (!_free)
{
    var _borderLeft = (global.cameraWidth / 2) - (_menuOffsetLeft / 2) - (_menuOffsetRight / 2) - _borderOffsetX;
    var _borderRight = (room_width - (global.cameraWidth / 2)) + (_menuOffsetLeft / 2) + (_menuOffsetRight / 2) + _borderOffsetX;
    var _borderTop = (global.cameraHeight / 2) - _borderOffsetY;
    var _borderBottom = (room_height - (global.cameraHeight / 2)) + _borderOffsetY;
    x = clamp(x, _borderLeft, _borderRight);
    y = clamp(y, _borderTop, _borderBottom);
    
    if (!freeCamera && (x == _borderLeft || x == _borderRight))
        lerpSpeedX = 1;
    else
        lerpSpeedX = lerpSpeed;
    
    if (!freeCamera && (y == _borderTop || y == _borderBottom))
        lerpSpeedY = 1;
    else
        lerpSpeedY = lerpSpeed;
}

_xx = (x + (_menusOffsetX / 2)) - (global.cameraWidth / 2);
_yy = (y + (_menusOffsetY / 2)) - (global.cameraHeight / 2);
scr_cameraUpdate(_xx + (diss * sin(diss)), _yy + (diss * sin(diss * 2)));
edgeOffsetX = lerp(edgeOffsetX, global.mouse_edge_x * edgeSpeed * edge, 0.2);
edgeOffsetY = lerp(edgeOffsetY, global.mouse_edge_y * edgeSpeed * edge, 0.2);
diss /= 1.2;
