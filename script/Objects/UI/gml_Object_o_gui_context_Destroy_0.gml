event_inherited();

with (o_floor_target)
{
    alarm[0] = 1;
    alarm[2] = 1;
}

with (o_skill_ico)
    event_user(15);

scr_escapeButtonListRemove();
instance_destroy(block_gui);
