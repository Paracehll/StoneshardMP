scr_faction_map_remove(id);

if (is_destroy_collision_clear)
{
    with (o_controller)
    {
        scr_collision_clear(newgrid, other.x / 26, other.y / 26);
        scr_collision_clear(newgrid, other.xprevious / 26, other.yprevious / 26);
    }
}

is_delete = true;

if (counterattack_target)
    global.contrattack = false;

if (is_full_destroy && !object_is_ancestor(object_index, o_summoned_entity))
{
    scr_perkTriggerCall(UnknownEnum.Value_3, id);
    scr_unit_death_morale();
    
    if (is_player(last_attacker))
    {
        scr_unit_ally_process(true, function(arg0, arg1)
        {
            with (arg0)
                ally_death_trigger = true;
        }, false);
    }
}

scr_onUnitEffectsDestroy();

repeat (ds_list_size(animations_list))
    instance_destroy(ds_list_find_value(animations_list, 0));

enum UnknownEnum
{
    Value_3 = 3
}
