function scr_npc_cart_set_destination(arg0)
{
    with (owner)
    {
        settlement = arg0;
        print("Settlement to", settlement);
    }
}

function scr_npc_cart_travel()
{
    is_activate = false;
    
    with (owner)
        scr_move_to_settlement(settlement);
    
    with (o_cutscene_controller)
        alarm[1] = 200;
}
