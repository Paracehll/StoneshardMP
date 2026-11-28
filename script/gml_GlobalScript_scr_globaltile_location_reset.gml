function scr_globaltile_location_reset(arg0 = global.playerGridX, arg1 = global.playerGridY)
{
    if (0 || global.playerGridX == -4)
        exit;
    
    scr_glmap_addLocation(arg0, arg1, scr_globaltile_get("Type", arg0, arg1, "N/A", global.globaltile_lookup_temp), scr_globaltile_get("Subtype", arg0, arg1, "N/A", global.globaltile_lookup_temp), scr_globaltile_get("Class", arg0, arg1, "N/A", global.globaltile_lookup_temp), scr_globaltile_get("Location", arg0, arg1, "N/A", global.globaltile_lookup_temp));
    scr_globaltile_delete("Type", arg0, arg1, 0);
    scr_globaltile_delete("Subtype", arg0, arg1, 0);
    scr_globaltile_delete("Class", arg0, arg1, 0);
    scr_globaltile_delete("Location", arg0, arg1, 0);
}
