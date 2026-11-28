event_inherited();

with (npc_target)
    instance_destroy();

if (is_full_destroy)
    scr_delete_npc("any");
