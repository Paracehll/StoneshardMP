function astar_type_grid_init()
{
    global.astar_type_grid = -4;
    global.astar_type_unit_data = -4;
    global.astar_type_unit_data_simple = astar_type_unit_data();
    global.astar_type_unit_data_undead = astar_type_unit_data();
    astar_type_unit_data_assign(global.astar_type_unit_data_undead, 2, 2);
    astar_type_unit_data_assign(global.astar_type_unit_data_undead, 3, 2);
    global.astar_type_unit_data_proselyte = astar_type_unit_data();
    astar_type_unit_data_assign(global.astar_type_unit_data_proselyte, 4, 1);
    global.astar_type_unit_data_chainbound = astar_type_unit_data();
    astar_type_unit_data_assign(global.astar_type_unit_data_chainbound, 4, 1);
    astar_type_unit_data_assign(global.astar_type_unit_data_chainbound, 3, 1);
    global.astar_type_skill_data = astar_type_unit_data();
    astar_type_unit_data_assign(global.astar_type_skill_data, 1, 2);
    astar_type_unit_data_assign(global.astar_type_skill_data, 2, 2);
    astar_type_unit_data_assign(global.astar_type_skill_data, 4, 2);
    astar_type_unit_data_assign(global.astar_type_skill_data, 3, 2);
    global.astar_type_unit_data = global.astar_type_unit_data_simple;
}
