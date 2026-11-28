if (!instance_exists(o_player))
    exit;

if (!alarm[0])
{
    var _diss = 70 + (70 * sin(current_time / 200));
    var _trigger = false;
    
    if (room == r_p_archives)
    {
        if (scr_quest_get_progress("Escape the Dungeon", "Search the Shelves") == 0)
        {
            with (o_inv_scroll_parent)
            {
                if (owner == o_inventory.id)
                    _trigger = true;
            }
            
            if (_trigger)
            {
                with (o_gui_getall)
                    event_user(0);
                
                scr_hintCreate(50, global.cameraHeight / 2, "scroll", 1, scr_hint_scrolls2, 1);
                scr_quest_complete_until("Escape the Dungeon", "Move Onward");
            }
        }
    }
    
    if (room == r_p_tutorial)
    {
        with (o_hint)
        {
            if (type == "lvlup" && part == 3)
                _trigger = true;
        }
        
        if (instance_exists(o_character_panel) && _trigger)
            scr_hintCreate(o_character_panel.sprite_width + 10, global.cameraHeight / 2, "lvlup", 4, -4, 1);
        
        _trigger = false;
        
        with (o_hint)
        {
            if (type == "lvlup" && part == 4)
                _trigger = true;
        }
        
        if (_trigger && scr_atr("AP") == 0)
        {
            with (o_hint)
                event_user(15);
        }
        
        if (scr_quest_get_progress("Escape the Dungeon", "Learn Fire Barrage Spell") == 0)
        {
            if (o_skillmenu.active)
                instance_destroy(o_hintArrow);
            
            if (instance_exists(o_skill_fire_barrage))
            {
                scr_quest_next_target("Escape the Dungeon");
                
                with (o_hint)
                    event_user(15);
            }
        }
        
        if (scr_quest_get_progress("Escape the Dungeon", "Read the Treatise") == 0)
        {
            with (o_inv_treatise_pyro1)
            {
                if (owner == o_inventory.id)
                    sh_diss = _diss;
            }
            
            _trigger = false;
            
            with (o_skill_fire_barrage_ico)
            {
                if (!is_lock)
                    _trigger = true;
            }
            
            if (_trigger)
            {
                scr_quest_next_target("Escape the Dungeon");
                var _hint = scr_hintCreate(global.cameraWidth - o_skillmenu.sprite_width - 10, global.cameraHeight / 2, "lvlup", 7, -4, 1, 2);
                scr_hintArrowCreate(_hint, 4731, 0, -15);
            }
        }
        
        if (scr_quest_get_progress("Escape the Dungeon", "Pick Up the Treatise") == 0)
        {
            _trigger = false;
            
            with (o_inv_treatise_pyro1)
            {
                if (owner == o_inventory.id)
                    _trigger = true;
            }
            
            if (!instance_exists(o_container) && _trigger)
            {
                scr_quest_next_target("Escape the Dungeon");
                scr_hintCreate(global.cameraWidth - o_inventory.sprite_width - 10, global.cameraHeight / 2, "lvlup", 5, scr_hint_lvlup6, 1, 2);
                
                with (o_inventory)
                    event_user(1);
            }
        }
        
        if (scr_quest_get_progress("Escape the Dungeon", "Rest") == 0)
        {
            if (instance_exists(o_player))
            {
                if (o_player.HP >= (((o_player.max_hp * o_player.Health_Threshold) / 100) - 5))
                {
                    with (o_hint)
                        event_user(15);
                    
                    with (o_container)
                        event_user(15);
                    
                    with (o_player)
                        scr_dialogue_start("prologue_verren_10");
                    
                    scr_quest_next_target("Escape the Dungeon");
                }
            }
        }
        
        if (scr_quest_get_progress("Escape the Dungeon", "Get Rid of Toxicity") == 0)
        {
            with (o_inv_antivenom)
            {
                if (owner == o_inventory.id)
                    sh_diss = _diss;
            }
            
            if (!instance_exists(o_db_tox3) && !instance_exists(o_db_tox2) && !instance_exists(o_db_tox1))
            {
                scr_hintCreate(50, global.cameraHeight / 2, "medicine", 7, -4, 1, 0);
                scr_quest_next_target("Escape the Dungeon");
                
                with (o_inventory)
                    event_user(15);
            }
        }
        
        if (scr_quest_get_progress("Escape the Dungeon", "Get Rid of Pain") == 0)
        {
            with (o_inv_inhaler)
            {
                if (owner == o_inventory.id)
                    sh_diss = _diss;
            }
            
            if (!instance_exists(o_db_pain1) && !instance_exists(o_db_pain2) && !instance_exists(o_db_pain3))
            {
                scr_hintCreate(global.cameraWidth - o_inventory.sprite_width - 10, global.cameraHeight / 2, "medicine", 6, -4, 1, 2);
                scr_quest_next_target("Escape the Dungeon");
            }
        }
        
        if (scr_quest_get_progress("Escape the Dungeon", "Use Salve") == 0)
        {
            if (ds_map_find_value(o_player.Body_Parts_map, "rlegs") >= 81)
            {
                scr_characterMenuClose(true);
                
                with (o_inventory)
                    event_user(1);
                
                scr_hintCreate(global.cameraWidth - o_inventory.sprite_width - 10, global.cameraHeight / 2, "medicine", 5, -4, 1, 2);
                scr_quest_next_target("Escape the Dungeon");
            }
        }
        
        if (scr_quest_get_progress("Escape the Dungeon", "Stabilize Injury") == 0)
        {
            if (ds_map_find_value(o_player.Body_Parts_map, "rlegs") >= 60)
            {
                scr_characterMenuOpen(1);
                
                if (instance_exists(o_character_panel))
                {
                    scr_hintCreate(o_character_panel.sprite_width + 10, global.cameraHeight / 2, "medicine", 4, -4, 1, 0);
                    scr_quest_next_target("Escape the Dungeon");
                }
            }
        }
        
        if (scr_quest_get_progress("Escape the Dungeon", "Open Health Tab") == 0)
        {
            if (instance_exists(o_character_panel))
            {
                var targ = -4;
                
                with (o_charbutton)
                {
                    if (sprite_index == s_charbutton02)
                    {
                        targ = id;
                        break;
                    }
                }
                
                if (targ != -4)
                {
                    var _targX = scr_guiScreenInstanceX(targ, 1);
                    var _targY = scr_guiScreenInstanceY(targ, 1);
                    
                    with (o_hintArrow)
                        scr_guiLayoutOffsetUpdate(id, _targX, _targY - 10);
                    
                    with (o_hint)
                        scr_guiLayoutOffsetUpdate(id, max(0, _targX - (guiWidth / 2)), max(0, _targY - guiHeight - 20));
                }
                
                if (!targ.is_activate)
                {
                    scr_quest_next_target("Escape the Dungeon");
                    scr_hintCreate(o_character_panel.sprite_width + 10, global.cameraHeight / 2, "medicine", 2, scr_hint_medicine3, 1);
                }
            }
            else
            {
                with (o_hintArrow)
                    scr_guiLayoutOffsetUpdate(id, scr_guiScreenInstanceX(4734), scr_guiScreenInstanceY(4734) - 15);
                
                with (o_hint)
                    scr_guiLayoutOffsetUpdate(id, 50, global.cameraHeight - guiHeight - 55);
            }
        }
        
        if (scr_quest_get_progress("Escape the Dungeon", "Search the Stockroom") == 0)
        {
            _trigger = false;
            
            with (o_inv_splint)
            {
                if (instance_is(owner, 4748))
                    _trigger = true;
            }
            
            if (!instance_exists(o_container) && _trigger)
            {
                with (o_player)
                    scr_dialogue_start("prologue_verren_9");
                
                scr_quest_next_target("Escape the Dungeon");
                scr_tutorial_medicine1();
            }
        }
        
        if (scr_quest_get_progress("Escape the Dungeon", "Disarm the Trap") == 0)
        {
            _trigger = false;
            
            with (o_trap)
            {
                if (is_disarm && image_speed == 0)
                    _trigger = true;
            }
            
            if (_trigger)
            {
                scr_quest_next_target("Escape the Dungeon");
                
                with (o_hint)
                    event_user(15);
            }
        }
        
        if (scr_quest_get_progress("Escape the Dungeon", "Examine the Hallway") == 0)
        {
            with (o_trap)
            {
                if (locate && image_speed == 0)
                    _trigger = true;
            }
            
            if (_trigger)
            {
                scr_hintCreate(20, global.cameraHeight / 2, "traps", 3, -4, 1);
                scr_quest_next_target("Escape the Dungeon");
            }
        }
        
        if (scr_quest_get_progress("Escape the Dungeon", "Kill the Guard") == 0)
        {
            if (instance_exists(284690))
            {
                if (!scr_dialogue_complete("combatHint"))
                {
                    scr_dialogue_complete("combatHint", true);
                    scr_hintCreate(50, 200, "combat", 2, -4, false);
                }
            }
            else
            {
                scr_quest_next_target("Escape the Dungeon");
            }
        }
        
        if (scr_quest_get_progress("Escape the Dungeon", "Pick the Lock") == 0)
        {
            with (o_inv_lockpicks)
            {
                if (owner == o_inventory.id)
                    sh_diss = _diss;
            }
        }
        
        if (scr_quest_get_progress("Escape the Dungeon", "Satiate Hunger & Thirst") == 0)
        {
            if (instance_exists(o_db_thirst1))
            {
                with (o_inv_wineskin)
                {
                    if (owner == o_inventory.id)
                        sh_diss = _diss;
                }
            }
            
            if (instance_exists(o_db_hunger1))
            {
                with (o_inv_bread)
                {
                    if (owner == o_inventory.id)
                        sh_diss = _diss;
                }
            }
            
            if (!instance_exists(o_db_thirst1) && !instance_exists(o_db_hunger1))
            {
                with (o_hint)
                    event_user(15);
                
                scr_quest_next_target("Escape the Dungeon");
            }
        }
        
        if (scr_quest_get_progress("Escape the Dungeon", "Take Items") == 0)
        {
            if (!instance_exists(o_container))
            {
                scr_hintCreate(global.cameraWidth - o_inventory.sprite_width - 10, global.cameraHeight / 2, "hunger", 1, scr_hint_hunger2, 1, 2, 1);
                scr_quest_next_target("Escape the Dungeon");
            }
        }
        
        if (scr_quest_get_progress("Escape the Dungeon", "Take Off Shackles") == 0)
        {
            var trigger = 0;
            
            with (o_inv_boots)
            {
                if (children)
                    trigger = 1;
            }
            
            if (!trigger)
            {
                with (o_cutscene_controller)
                    cutscene_on = false;
                
                with (o_player)
                    lock_movement = false;
                
                with (o_hint)
                    event_user(15);
                
                scr_quest_next_target("Escape the Dungeon");
            }
            
            with (o_inv_boots)
            {
                with (children)
                    sh_diss = _diss;
            }
        }
        
        if (scr_quest_get_progress("Escape the Dungeon", "Open Inventory") == 0)
        {
            if (o_inventory.active)
            {
                scr_quest_next_target("Escape the Dungeon");
                scr_hintCreate(global.cameraWidth - o_inventory.sprite_width - 10, global.cameraHeight / 2, "shackles", 2, scr_hint_shackles3, true, 2, 1);
            }
        }
        
        if (scr_atr("LVL") == 2 && !is_lvl && instance_exists(o_lvlup))
        {
            scr_hintCreate(50, global.cameraHeight / 2, "lvlup", 1, scr_hint_lvlup2, 1, 0, 1);
            is_lvl = true;
        }
    }
}
