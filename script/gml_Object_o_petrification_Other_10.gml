if (instance_exists(target))
{
    if (target.object_index != o_skill_aoe_zone)
    {
        if (object_is_ancestor(target.object_index, o_enemy) || object_is_ancestor(target.object_index, o_player))
        {
            alarm[3] = 12;
            
            with (instance_create_depth(target.x, target.y, 0, o_a_petrification))
                target = other.target;
        }
    }
}
