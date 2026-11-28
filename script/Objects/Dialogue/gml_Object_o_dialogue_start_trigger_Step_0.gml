if (instance_exists(o_dialogue) || !is_execute)
    exit;

if (place_meeting(x, y, o_player))
{
    if (dialog_id == "mannshire_vineyard_thief" || instance_is(target, 4582))
        is_ignore_non_visible = true;
    
    if (alarm[0] == -1 && (!is_ignore_non_visible || !instance_exists(target) || is_visible(target)))
        alarm[0] = time_to_end;
}
