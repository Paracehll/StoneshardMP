var _collisionList = __dsDebuggerListCreate();

if (collision_point_list(scr_round_cell(x) + 13, scr_round_cell(y) + 13, o_weapon_loot, 0, 0, _collisionList, 0))
{
    for (var i = 0; i < ds_list_size(_collisionList); i++)
    {
        with (ds_list_find_value(_collisionList, i))
            scr_lootTileSpecialEventProcessor();
    }
}

_collisionList = __dsDebuggerListDestroy(_collisionList);

if (is_fire_tile)
    scr_skill_destroy_carpet();
