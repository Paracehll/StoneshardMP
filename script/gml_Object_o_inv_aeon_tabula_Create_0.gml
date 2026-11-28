event_inherited();
scr_consum_atr(342);
ds_map_set(data, "quality", UnknownEnum.Value_7);
ds_map_set(data, "Colour", make_colour_rgb(229, 193, 85));
drop_gui_sound = 459;
pickup_sound = 228;
is_execute = false;

if (scr_quest_get_progress("BlackTablet", "BlackTablet_PickTablet") >= 0)
    scr_questItemRetrievalInit("BlackTablet", "BlackTablet_PickTablet");
else
    scr_questItemRetrievalInit("BlackTablet", "BlackTablet_FindRelic");

enum UnknownEnum
{
    Value_7 = 7
}
