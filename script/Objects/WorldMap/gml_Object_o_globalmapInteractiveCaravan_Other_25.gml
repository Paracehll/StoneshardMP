event_inherited();

switch (guiInteractiveState)
{
    case 2:
        if (caravanPath.getTilesCount() > 0 && !instance_exists(o_globalmap_cart_confirm_panel))
        {
            var _caravanPathPrevious = caravanPath;
            var _highlightAnimatePrevious = highlightAnimate;
            caravanPath = -1;
            highlightAnimate = false;
            scr_guiInteractiveEventPerform(id, 1);
            caravanPath = _caravanPathPrevious;
            highlightAnimate = _highlightAnimatePrevious;
            
            with (scr_guiCreateContainer(global.guiBaseContainerVisible, 695))
            {
                owner = other.id;
                text = ds_map_find_value_ext(global.caravan_travel_text, "moveCaravan", "N/A");
            }
        }
        
        break;
}
