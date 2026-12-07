scr_animation_blocker_delete();

with (instance_create_depth(x, y, depth, o_npc_venemist_cave))
{
    with (o_player)
        ds_list_add(enemylist, other.id);
    
    scr_npc_change_animation(16095);
    image_xscale = other.image_xscale;
    
    with (npc_target)
        set_image_xscale = other.image_xscale;
    
    scr_npc_venemist_check_situation_flag(true);
}

instance_destroy();
