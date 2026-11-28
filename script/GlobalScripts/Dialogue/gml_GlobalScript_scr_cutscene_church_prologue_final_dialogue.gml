function scr_cutscene_church_prologue_final_dialogue()
{
    with (o_player)
        scr_turn(1146, 1547);
    
    instance_create_depth(1146, 1547, 0, o_dialogue_start_trigger);
}
