event_inherited();
is_new = true;
drop_gui_sound = 1314;
pickup_sound = 1315;
identified = true;
charge = 1;
skill = 4799;
start_width = 165;
mid_text = "";
scr_consum_atr(1);
use_text = ds_list_find_value(global.context_menu, 23);
font_type = global.f_digits;
image_array = array_create(0);
over_sprite = -4;
gain_xp = 10;
skill_sprite = -4;
shift_x = 0;
draw_charges = false;
script_after_close = -4;
buttonOffsetLeft = 104;
buttonOffsetRight = -132;
line_height = -1;

generate_mid_text = function()
{
    mid_text = ds_map_find_value_ext(global.book_mid_text, idName, "");
    
    if (!__is_undefined(ds_map_find_value(data, "is_execute")))
    {
        if (mid_text != "")
            mid_text += "\n\n";
        
        mid_text += ("~r~" + (!object_is_ancestor(object_index, o_inv_note) ? ds_list_find_value(global.other_hover, 69) : ds_list_find_value(global.other_hover, 70)) + "~/~");
    }
};
