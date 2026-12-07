if (!instance_exists(o_player))
    exit;

var _stopY = 362;

switch (object_index)
{
    case o_pRynward_cage:
        with (instance_create_depth(x, _stopY + 52, 0, o_Rynward))
        {
            target_x = 208;
            target_y = 702;
            scr_npc_change_animation(13116);
        }
        
        break;
    
    case o_pDarrel_cage:
        with (instance_create_depth(x, _stopY + 52, 0, o_darrel))
        {
            target_x = 208;
            target_y = 702;
            scr_npc_change_animation(874);
        }
        
        break;
    
    case o_pAhruz_cage:
        with (instance_create_depth(x, _stopY + 52, 0, o_ahruz))
        {
            target_x = 208;
            target_y = 702;
            scr_npc_change_animation(14068);
        }
        
        break;
}

if (instance_number(object_index) <= 1)
{
    with (o_player)
    {
        scr_dialogue_start("prologue_end_1", 
        {
            npc_Ahruz: 4591,
            npc_Darrel: 4590
        });
    }
}
