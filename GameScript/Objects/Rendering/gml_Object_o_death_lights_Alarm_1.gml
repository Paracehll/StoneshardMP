with (o_dialog_controller)
    instance_destroy();

with (instance_create_depth(x, y, 0, o_dialog_controller))
{
    final_action = scr_church_prolog_badend;
    event_user(1);
}

instance_destroy();
