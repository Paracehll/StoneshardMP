function scr_enemy_can_attack_instance(arg0)
{
    return !object_is_ancestor(arg0.object_index, o_crawler_egg_parent) && (arg0.object_index == o_runic_boulder || arg0.object_index == o_stone_spikes_instance || arg0.object_index == o_campfire_crafted || object_is_ancestor(arg0.object_index, o_door_parent) || scr_is_can_broke(arg0));
}
