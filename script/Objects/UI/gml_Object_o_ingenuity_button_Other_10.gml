if (!instance_exists(o_skill_ingenuity))
{
    with (instance_create_depth(global.guiMouseX, global.guiMouseY, 0, o_skill_ingenuity, 
    {
        master_npc: npc
    }))
        event_user(10);
}
