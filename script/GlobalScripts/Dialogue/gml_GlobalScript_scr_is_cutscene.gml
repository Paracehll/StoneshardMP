function scr_is_cutscene(arg0 = false)
{
    var _cutscene = false;
    var _signLocationException = object_index == o_diary || object_is_ancestor(object_index, o_modificators);
    
    if (!arg0)
        arg0 = object_index == o_bottompanel || object_index == o_actionsLog || object_index == o_hint || object_index == o_diary || object_index == o_modificatorsMenu;
    
    if ((instance_exists(o_cutscene_controller) && o_cutscene_controller.cutscene_on) || (instance_exists(o_gui_no_click) && !o_gui_no_click.show_ui) || (instance_exists(o_black_overlay) && !arg0))
        _cutscene = true;
    
    return _cutscene;
}
