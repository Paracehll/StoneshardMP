function init_damage_material_constatns()
{
    global.damageMaterialIndex = __dsDebuggerMapCreate();
    ds_map_add(global.damageMaterialIndex, "slashing", 0);
    ds_map_add(global.damageMaterialIndex, "piercing", 1);
    ds_map_add(global.damageMaterialIndex, "blunt", 2);
    ds_map_add(global.damageMaterialIndex, "tearing", 3);
    ds_map_add(global.damageMaterialIndex, "cloth", 0);
    ds_map_add(global.damageMaterialIndex, "leather", 1);
    ds_map_add(global.damageMaterialIndex, "metal", 2);
    ds_map_add(global.damageMaterialIndex, "wood", 3);
    global.resiscClasses = __dsDebuggerMapCreate();
    ds_map_add(global.resiscClasses, "slashing", "physical");
    ds_map_add(global.resiscClasses, "piercing", "physical");
    ds_map_add(global.resiscClasses, "blunt", "physical");
    ds_map_add(global.resiscClasses, "tearing", "physical");
}
