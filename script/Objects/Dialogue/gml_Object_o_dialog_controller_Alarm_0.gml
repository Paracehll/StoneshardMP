print("Dialogue controller Alarm 0");
event_user(0);

if (final_action != -4)
    script_execute(final_action);

with (o_dialogue)
    instance_destroy();
