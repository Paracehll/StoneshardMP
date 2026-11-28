if (dialog_id == "")
    exit;

if (instance_exists(owner))
    variable_struct_set(dialog_variables, "owner", variable_struct_get(dialog_variables, "owner") ?? owner);

with (owner)
{
    scr_dialogue_start(other.dialog_id, other.dialog_variables);
    
    if (instance_is(self, 4563) || instance_is(self, 4575))
        scr_camera_set_target(id);
}
