event_inherited();
recipes_list_key = "recipesConsumsOpened";

generate_mid_text = function()
{
    if (ds_map_find_value(data, "charge") == 0)
    {
        if (mid_text != "")
            mid_text += "\n\n";
        
        mid_text += ("~r~" + ds_list_find_value(global.other_hover, 78) + "~/~");
    }
};

title = ds_list_find_value(global.other_hover, 79);
log_text = "learnSchematic";
