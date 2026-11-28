var _previousFont = draw_get_font();
draw_set_font(global.f_dmg);
var xx = (global.cameraX - (sprite_get_width(s_dialogue_panel) / 2)) + (global.cameraWidth / 2);
var yy = (global.cameraY + global.cameraHeight) - 225;
draw_sprite(s_dialogue_panel_full, 0, xx, yy);
draw_sprite(s_mercheant, 0, xx + 28, yy + 28);
var sep = 600;
var w = 20;
speaker_col = make_color_rgb(209, 210, 184);
var shift = scr_font_shift();
var name = string_letters(topic);
draw_text_ext_transformed_colour(xx + 72, yy + 31 + shift, name, w, sep, 0.5, 0.5, 0, 0, 0, 0, 0, 0.8);
draw_text_ext_transformed_colour(xx + 71, yy + 30 + shift, name, w, sep, 0.5, 0.5, 0, speaker_col, speaker_col, speaker_col, speaker_col, 1);
var a = de2_easy_draw_dialog(dialog_id, topic, xx + 82, yy + 48, 0);

if (a != 0)
{
    var next = de2_get_player_goto(dialog_id, topic, a);
    var script = __asset_get_index(de2_get_player_script(dialog_id, topic, a));
    
    if (script_exists(script))
        script_execute(script);
    
    if (next != "")
        topic = next;
}

draw_set_font(_previousFont);
