image_index = active;
draw_self();
var _cx = x + (guiWidth * 0.5);
var _cy = y + (guiHeight * 0.5);

if (active)
{
    var _alpha = (sin(current_time / 100) + 1) / 2;
    scr_drawText(_cx, _cy, "_", 16777215, 1, 1, global.f_digits, 0.5, _alpha);
}
else
{
    var _kc = is_secondary ? (variable_global_exists("manualSaveToggleKey2") ? global.manualSaveToggleKey2 : -1) : (variable_global_exists("manualSaveToggleKey") ? global.manualSaveToggleKey : 116);
    
    if (_kc == -1)
        scr_drawText(_cx, _cy, "N/A", 16777215, 1, 1, global.f_digits);
    else
        scr_drawText(_cx, _cy, scr_keycode_strings(_kc, false), 16777215, 1, 1, global.f_digits);
}

var _hit = global.guiMouseX >= x && global.guiMouseX <= (x + guiWidth) && global.guiMouseY >= y && global.guiMouseY <= (y + guiHeight);

if (!active && _hit && mouse_check_button_pressed(mb_left))
{
    if ((current_time - lastClickTime) <= 300)
    {
        with (o_manualsave_keybind_btn)
            active = false;
        
        active = true;
        lastClickTime = -99999;
    }
    else
    {
        lastClickTime = current_time;
    }
}
