with (o_skill)
    is_activate = false;

global.skill_activate = false;
is_activate = true;
global.skill_activate = true;

if (!instance_exists(o_skill_repair_item))
{
    with (instance_create_depth(global.guiMouseX, global.guiMouseY, 0, o_skill_repair_item))
        event_user(10);
}
