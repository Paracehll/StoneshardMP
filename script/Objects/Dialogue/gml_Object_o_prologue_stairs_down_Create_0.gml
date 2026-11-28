event_inherited();
target_room = 649;
exit_text = ds_list_find_value(global.context_menu, 52);

stairsTransition = function(arg0)
{
    var _tag = (global.floor_counter > 2) ? "ChurchEnter" : "CatacombsEnter";
    global.floor_counter += arg0;
    target = target_room;
    global.position_tag = _tag;
    position_tag = _tag;
};
