function scr_he_init()
{
    if (variable_global_exists("he_icon"))
        exit;
    
    global.he_icon = ds_map_create();
    global.he_small = ds_map_create();
    global.he_skill = ds_map_create();
    global.he_desc = ds_map_create();
    global.he_dir = ds_map_create();
    global.he_alias = ds_map_create();
    global.he_alias_p = ds_map_create();
    global.he_made = ds_map_create();
    global.he_dish = ds_map_create();
    gml_Script_scr_he_icons();
    gml_Script_scr_he_dishes();
    gml_Script_scr_he_descs();
    gml_Script_scr_he_dirs();
}
