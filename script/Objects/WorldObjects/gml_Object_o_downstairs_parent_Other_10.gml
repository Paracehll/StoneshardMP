if (downstairPresest != -4)
{
    var _downstair = downstairPresest[exit_direction];
    scr_preset_create(scr_round_cell(x), scr_round_cell(y), _downstair, global.presets_map_dungeon);
}

instance_destroy();
