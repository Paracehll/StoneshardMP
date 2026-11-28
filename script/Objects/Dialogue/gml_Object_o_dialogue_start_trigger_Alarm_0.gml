if (!is_execute)
    exit;

scr_cutscene_stop();

if (target == -4)
    target = instance_find(o_player, 0);

with (target)
    scr_dialogue_start(other.dialog_id, other.dialog_variables);

instance_destroy();
