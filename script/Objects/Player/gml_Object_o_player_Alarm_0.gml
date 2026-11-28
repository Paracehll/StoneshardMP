with (o_controller)
    scr_collision_add(newgrid, other.x div 26, other.y div 26, 1000000, false);

if (forceAllTurn)
    scr_allturn();

forceAllTurn = false;
scr_light_actualize();
enemy_iteration = 0;

if (ds_exists(enemylist, ds_type_list))
{
    var _id = id;
    
    with (o_enemy)
    {
        if (ds_list_find_index(_id.enemylist, id) < 0)
            ds_list_add(_id.enemylist, id);
    }
}

with (o_skill_passive)
{
    if (is_player(owner))
        owner = o_player.id;
}

with (o_inv_bag_parent)
{
    var _stack = ds_map_find_value(data, "Stack");
    
    if (!__is_undefined(_stack))
        scr_characterGoldIncome(_stack);
}

with (o_inv_gold)
    scr_characterGoldIncome();
