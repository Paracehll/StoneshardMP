var _highlightMode = 0;

if (global.unit_inspect_id == id)
    _highlightMode = 2;
else if (state != "KO" && (is_player_enemy || global.attack_mode_on))
    _highlightMode = 1;

scr_unit_highlight_update(_highlightMode);
scr_unit_interactive_update();
scr_unit_hit_update();
scr_unit_depth_update();
scr_spriteTransformUpdate(isVisible && isGround != -1);
scr_onUnitEffectsPositionUpdate(id);
