function scr_osbrookTavernContinue()
{
    instance_destroy(o_dialog_controller);
    
    with (instance_create_depth(0, 0, 0, o_dialog_controller))
    {
        scr_dialogue_set_phase(6773, ds_list_find_value(global.prologue_text, 1), ds_list_find_value(global.prologue_text, 68), 118070, -4, 0, 0, ds_list_find_value(global.dialog_voice, 68));
        final_action = scr_osbrookTavernStart;
        event_user(1);
    }
}
