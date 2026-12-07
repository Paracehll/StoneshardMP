target_array = [118086, 118086, 118086, 118086];
myfloor_counter = "T1";
myfloor = "T1";

if (!global.is_load_game && !instance_exists(o_player) && !scr_globaltile_get("isVerrenStartDialogue"))
{
    instance_create_depth(x, y, 0, oCamera);
    
    with (o_simple_NPC)
        event_user(0);
    
    scr_globaltile_set("isVerrenStartDialogue", true);
    topic = -1;
    
    with (o_dialog_controller)
    {
        dialog_id = "prologue_tavern_1";
        owner = other.id;
        alarm[2] = 5 * room_speed;
    }
}
