if (instance_exists(o_player) && is_ritual)
{
    is_ritual = false;
    
    with (instance_create_depth(target.x, target.y, 0, o_darkblessing))
    {
        target = other.target;
        owner = target;
        turns = 150;
    }
    
    Unholy_Damage = o_player.max_hp * 0.15;
    scr_animation_blocker_delete();
}
