scr_unit_highlight_update(0);
scr_unit_interactive_update();
scr_unit_hit_update();
scr_unit_depth_update();
scr_playerSpritePartsUpdate();
scr_spriteTransformUpdate(isGround != -1 && !scr_is_rest());
scr_onUnitEffectsPositionUpdate(id);
