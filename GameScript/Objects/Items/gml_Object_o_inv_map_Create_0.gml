event_inherited();
start_width = 180;
i_index = 0;
drop_gui_sound = 1129;
pickup_sound = 1130;
scr_consum_atr(268);
delete_after_use = false;
type = "";

generate_mid_text = function()
{
    if (ds_map_find_value(data, "charge") == 0)
    {
        if (mid_text != "")
            mid_text += "\n\n";
        
        mid_text += ("~r~" + ds_list_find_value(global.other_hover, 73) + "~/~");
    }
};
