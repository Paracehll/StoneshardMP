function scr_debug_get_source_hash()
{
}

function scr_debug_get_build_info()
{
    var _versionString = "0.9.4.25 | Build date: " + date_datetime_string(46251.73390773671);
    return _versionString;
}

global.is_running_modded = -1;

function scr_debug_perform_running_modded_check()
{
    if (0 || code_is_compiled() || os_type == os_linux || os_type == os_macosx)
        exit;
    
    global.is_running_modded = true;
}

function scr_debug_draw_modded_notice()
{
    if (!global.is_running_modded)
        exit;
    
    var _gui_width = display_get_gui_width();
    var _gui_height = display_get_gui_height();
    var _message = "0.9.4.25" + (code_is_compiled() ? "-yyc" : "-vm");
    var _halign = draw_get_halign();
    var _valign = draw_get_valign();
    var _alpha = 0.33;
    var _xscale = 1;
    var _yscale = 1;
    var _sx = (global.gameframe_offset_right + _gui_width) - 10;
    var _sy = global.gameframe_caption_height_normal + 32;
    draw_set_alpha(_alpha);
    draw_set_color(c_white);
    draw_set_halign(fa_right);
    draw_set_valign(fa_bottom);
    draw_text_transformed(_sx, _sy, _message, _xscale, _xscale, 0);
    draw_set_halign(_halign);
    draw_set_valign(_valign);
    draw_set_alpha(1);
}
