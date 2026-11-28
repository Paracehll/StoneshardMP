var _is_player_attacker = is_player(last_attacker);
var _speech_ally_death = false;
var _is_animation_death = false;

if (audio_is_playing(cough_snd))
    audio_stop_sound(cough_snd);

scr_exploreMenuClose(id);
scr_animation_blocker_delete();

if (is_full_destroy)
{
    if (imaginaryFriendsKilled)
    {
        if (instance_number(o_astral_phantasm) >= 2 && instance_exists(last_attacker_phantasm))
            scr_steam_achivment("Imaginary_Friends");
    }
    
    with (o_wormhole_mark)
    {
        if (target == other.id)
            instance_destroy();
    }
    
    if (global.contrattack && alarm[6])
    {
        global.contrattack = false;
        counterattack_target = -4;
    }
    
    if (death_sound != -4 && scr_is_ground(x, y) != -1)
        scr_audio_play_at(death_sound);
    
    if (emo_death_sound != -4)
        scr_audio_play_at(emo_death_sound);
    
    scr_locationRoomEntityInitDataSet("dynamic", roomEntityTag, roomEntityPresetTag);
    
    if (can_drop_loot)
    {
        if (loot_script != -4)
        {
            random_set_seed(scr_enemyGenerateSeed());
            
            if (is_method(loot_script))
                loot_script();
            else
                script_execute(loot_script);
            
            randomize();
        }
        
        if (contract_loot != -4)
        {
            var _loot = __asset_get_index(contract_loot);
            scr_loot_drop(x, y, _loot);
        }
        
        if (has_torch || scr_GetMobParametr("has_torch"))
        {
            with (scr_loot(8959, x, y, 100))
            {
                ds_map_replace(data, "Duration", irandom_range(5, 10));
                
                if (scr_is_ground(x, y))
                    scr_torch_on(false, false);
            }
        }
    }
    
    var _key = ds_map_find_first(unitInventory);
    var _size = ds_map_size(unitInventory);
    
    for (var i = 0; i < _size; i++)
    {
        if (object_exists(_key))
        {
            with (scr_loot_drop(x, y, _key))
            {
                bstack = ds_map_find_value(other.unitInventory, _key);
                stack = bstack;
                event_user(2);
                event_user(1);
            }
        }
        
        _key = ds_map_find_next(unitInventory, _key);
    }
    
    scr_locationRoomEntityInitDataResetPrevious();
    scr_notify("Delete_enemy");
    
    if (isMiniboss)
    {
        with (o_db_ritual)
            instance_destroy();
        
        scr_perkTriggerCall(UnknownEnum.Value_5, id);
        
        if (global.floor_counter != 0)
        {
            scr_globaltile_dungeon_set("boss_alive", false);
            
            if (scr_globaltile_dungeon_get("IsSpecial"))
                scr_globaltile_dungeon_set("special_dungeon_timestamp", scr_timeGetTimestamp());
        }
    }
    
    if (instance_number(o_enemy) == 1)
    {
        with (o_enemy_death_observer)
            alarm[0] = 1;
    }
    
    if (_is_player_attacker)
    {
        if (visible && !object_is_ancestor(object_index, o_summoned_entity))
        {
            if (typeID != "beast" && typeID != "spawner")
            {
                with (o_enemy)
                {
                    if (id != other.id)
                    {
                        if (faction_key == other.faction_key && scr_tile_distance(id, other.id) < VSN && typeID != "Tech")
                        {
                            is_ally_death = true;
                            
                            if (state == "attack")
                            {
                                _speech_ally_death = true;
                                
                                if (faction_key == "Vampire")
                                    scr_random_speech((Tier <= 2) ? "deathAllyProselyteHuman" : "deathAllyProselyteMonster", -4, id);
                                
                                break;
                            }
                        }
                    }
                }
                
                if (_speech_ally_death)
                {
                    if (scr_atr("classKey") == "Reaver")
                        scr_random_speech("killAllies_Jorgrim");
                    else
                        scr_random_speech("killAllies");
                }
                else
                {
                    switch (scr_atr("classKey"))
                    {
                        case "Reaver":
                            scr_random_speech("killJorgrim");
                            break;
                        
                        case "Revenger":
                            scr_random_speech("killVelmir");
                            break;
                        
                        case "KnightMaiden":
                            scr_random_speech("killArna");
                            break;
                        
                        case "Woodward":
                            scr_random_speech("killDirwin");
                            break;
                        
                        case "RunawaySorceress":
                            scr_random_speech("killJonna");
                            break;
                        
                        case "Dervish":
                            scr_random_speech("killMahir");
                            break;
                        
                        default:
                            scr_random_speech("kill");
                    }
                }
            }
            else if (typeID != "spawner")
            {
                if (scr_atr("classKey") == "Beastslayer")
                {
                    if (object_index != o_rat && object_index != o_bat && object_index != o_hornets)
                        scr_random_speech("killBeastHilda");
                }
            }
        }
        
        with (o_skill_passive)
        {
            if (is_player(owner))
            {
                target = other.id;
                event_user(9);
            }
        }
        
        with (c_abstract_states)
        {
            if (is_player(target))
            {
                attacker_target = other.id;
                event_user(9);
                attacker_target = -4;
            }
        }
        
        scr_skill_call_passive(9159, id);
        
        with (o_inv_bone_cradle)
            execute();
    }
    
    with (o_skill_passive)
    {
        if (owner == other.id)
            event_user(11);
    }
    
    if (is_crit_death)
        scr_skill_call_passive(6631, last_attacker);
}

if (corpse_type != -4 && (is_corpse_spawn || is_full_destroy))
{
    scr_locationRoomEntityInitDataSet("dynamic", roomEntityTag, roomEntityPresetTag);
    
    if (!loot_corpse)
    {
        corpse = instance_create_depth(x, y, 0, corpse_type);
        
        with (corpse)
        {
            if (!object_is_ancestor(object_index, c_burning_crit_death))
            {
                mobIndex = other.mobIndex;
                var _sprite = other.corpse_sprite;
                
                if (_sprite == -4)
                {
                    var _default_sprite_name = sprite_get_name(other.default_sprite);
                    _default_sprite_name = string_replace(_default_sprite_name, "_melee", "");
                    _default_sprite_name = string_replace(_default_sprite_name, "_torch", "");
                    _sprite = __asset_get_index(_default_sprite_name + "_dead");
                    
                    if (!sprite_exists(_sprite))
                        _sprite = __asset_get_index(_default_sprite_name + "_corpse");
                }
                
                sprite_index = _sprite;
                rotten_sprite = __asset_get_index(string(sprite_get_name(other.default_sprite) + "_dead_rotten"));
                image_index = other.corpse_image_index;
                inside_particles = other.inside_particles;
                drawdir = other.drawdir;
                blood_ext = other.blood_ext;
                blood_spr = other.blood_spr;
                blood_part_ext = other.blood_part_ext;
                blood_part_spr = other.blood_part_spr;
                enemy_object_index = other.object_index;
                enemy_default_sprite = other.default_sprite;
                is_quest_corpse = other.is_quest_corpse;
                enemy_image_index = other.image_index;
                ammoCount = 0;
                is_shoot = other.is_shoot;
                can_rot = other.corpse_can_rot;
                minibossTrophy = other.minibossTrophy;
            }
            else
            {
                _is_animation_death = true;
            }
            
            Tier = other.Tier;
            size = other.size;
            typeID = other.typeID;
            Rotten_Meat_Scale = other.Rotten_Meat_Scale;
            Fried_Meat_Scale = other.Fried_Meat_Scale;
            Pelt_Durability = other.Pelt_Durability;
            hide_type = other.hide_type;
            image_xscale = other.image_xscale;
            other.corpse = id;
            faction_key = other.faction_key;
            last_attacker = other.last_attacker;
            is_shoot = other.is_shoot;
            unitParamName = other.unitParamName;
            xx = other.draw_x + irandom_range(-9, 9);
            yy = other.draw_y + irandom_range(-9, 9);
            
            if (object_is_ancestor(object_index, o_corpse) || object_index == o_corpse)
            {
                ds_list_copy(loot_list_meat, other.loot_list_meat);
                ds_list_copy(loot_list_add, other.loot_list_add);
            }
        }
    }
    else
    {
        corpse = scr_loot(loot_corpse, x, y, 100);
        
        with (corpse)
            event_user(2);
    }
    
    scr_locationRoomEntityInitDataResetPrevious();
}

event_inherited();
gml_Script_scr_bounty_enemydestroy();

if (is_full_destroy)
{
    if (instance_exists(o_player))
    {
        if (!_is_player_attacker)
        {
            if (instance_is(last_attacker, 1409) && is_player(last_attacker.owner))
                _is_player_attacker = true;
        }
        
        var _player_did_something = scr_tile_distance(id, 5376) <= 20 && (ds_map_find_value(Received_Damage_Priority, string(o_player.id)) || _is_player_attacker);
        var _player_xp = 0;
        
        if (_player_did_something)
        {
            scr_perkTriggerCall(UnknownEnum.Value_4, id);
            
            if (_player_did_something)
            {
                var _gain_xp = gain_xp;
                var _lvl = scr_atr("LVL");
                _gain_xp *= min(1 - (0.15 * ((_lvl / 5) - Tier)), 1);
                
                if (scr_perkTriggerIsPresent(UnknownEnum.Value_17))
                {
                    var _gain_xp_ref = scr_ref(_gain_xp);
                    scr_perkTriggerCall(UnknownEnum.Value_17, id, _gain_xp_ref);
                    _gain_xp = _gain_xp_ref.unwrap();
                }
                
                _player_xp = scr_get_XP(_gain_xp);
            }
        }
        
        if (_player_xp > 0 || scr_actionsLogVisible(id))
            scr_actionsLogXP("death", [scr_actionsLogGetName(id)], _player_xp);
        
        if (_player_xp > 0)
        {
            var _reputation_mod = 0;
            var _owner = scr_globaltile_get("Owner", global.playerGridX, global.playerGridY, "N/A");
            
            if (_owner != "N/A")
            {
                if (scr_caravanUpgradeIsOpen("Network"))
                {
                    if (_owner != "Brynn")
                    {
                        if (faction_key == "Brigand" || faction_key == "Undead" || faction_key == "Vampire" || faction_key == "carnivore" || faction_key == "omnivore")
                            _reputation_mod += 0.05;
                    }
                }
                
                if (scr_globaltile_situation_exists("reinforcements"))
                {
                    if (faction_key == "Brigand" || faction_key == "Undead" || faction_key == "Vampire" || faction_key == "carnivore" || faction_key == "omnivore")
                        _reputation_mod += 0.04;
                }
                
                if (_reputation_mod > 0)
                {
                    var _reputation = scr_globaltile_reputation_calc(_reputation_mod * _player_xp);
                    
                    if (_reputation > 0)
                    {
                        var _ownerLocation = scr_glmap_getOwnerLocation();
                        var _x = _ownerLocation.x;
                        var _y = _ownerLocation.y;
                        scr_globaltile_reputation_update(_reputation, _x, _y);
                        scr_globaltile_reputation_log(scr_settlementReputationLogCreate("clearingArea", _reputation), _x, _y);
                    }
                }
            }
        }
        
        if (_player_did_something)
        {
            var _is_crit = false;
            var _is_boss = false;
            _is_boss = isMiniboss;
            _is_crit = is_crit_death;
            
            if (_is_player_attacker)
            {
                var _player = o_player.id;
                var _player_lvl = _player.LVL;
                var _psy_scale = 1;
                
                if (instance_exists(o_inv_benor_crown))
                    _psy_scale = 2;
                
                if (_is_crit)
                    scr_psy_change("MoraleSituational", 2 * (Tier / (_player_lvl / 6)) * _psy_scale, "enemy_death_crit");
                else
                    scr_psy_change("MoraleSituational", 0.5 * (Tier / (_player_lvl / 6)) * _psy_scale, "enemy_death");
                
                if (_is_boss)
                    scr_psy_change("MoraleSituational", 5 * (Tier / (_player_lvl / 6)) * _psy_scale, "enemy_death_boss");
                
                if (typeID == "undead")
                    scr_psy_change("SanitySituational", 0.5 * (Tier / (_player_lvl / 6)) * _psy_scale, "enemy_death_undead");
                
                if (typeID == "vampire")
                    scr_psy_change("SanitySituational", 0.5 * (Tier / (_player_lvl / 6)) * _psy_scale, "enemy_death_vampire");
                
                if (typeID == "human")
                    scr_psy_change("SanitySituational", -0.3 * (1 - (0.03 * _player_lvl)), "enemy_death_human");
                
                if (instance_exists(o_b_bless_dwarf))
                    scr_psy_cap_change("SanityLifestyle", "SanityBlessDwarfAccum", 0.01 * _psy_scale, 1);
            }
            
            with (o_player)
            {
                if (scr_instance_exists_in_list(5955))
                    scr_steam_achivment("Legalise_Drugs_and_Murder");
            }
        }
        
        if (_player_did_something)
        {
            scr_characterStatsUpdateAdd("killsEnemies", 1);
            
            switch (faction_key)
            {
                case "herbivore":
                case "omnivore":
                case "carnivore":
                    scr_characterStatsUpdateAdd("killsAnimals", 1);
                    break;
                
                case "Brigand":
                    scr_characterStatsUpdateAdd("killsBrigands", 1);
                    break;
                
                case "Undead":
                    scr_characterStatsUpdateAdd("killsUndead", 1);
                    
                    with (o_inv_order_codex)
                        execute();
                    
                    break;
                
                case "Vampire":
                    with (o_inv_order_codex)
                        execute();
                    
                    scr_characterStatsUpdateAdd("killsProselyte", 1);
                    break;
            }
            
            if (spawn_type == "Boss")
                scr_characterStatsUpdateAdd("killsMinibosses", 1);
            
            if (state == "flee")
                scr_characterStatsUpdateAdd("killRetreat", 1);
            
            global.enemy_death_count++;
            
            if (global.enemy_death_count == 2)
                scr_characterStatsUpdateAdd("killsDouble");
            
            if (global.enemy_death_count >= 3)
            {
                scr_characterStatsUpdateAdd("killsTriple");
                global.enemy_death_count = 0;
            }
            
            scr_characterStatsTypesUse("enemyTypeList", "killsEnemiesType");
            
            if (is_crit_death)
                scr_characterStatsUpdateAdd("killsCrits", 1);
            else if (is_crit_magic_death)
                scr_characterStatsUpdateAdd("killsMiracle", 1);
        }
    }
    
    if (!_is_animation_death && corpse_image_index == 1 && head_sprite)
    {
        with (instance_create_depth(x, y, 0, o_dead_head))
        {
            sprite_index = other.head_sprite;
            
            if (!(other.drawdir > 90 && other.drawdir < 270))
                hspeed *= -1;
        }
    }
}

var _buffsListSize = ds_list_size(buffs);
var _i = _buffsListSize - 1;

while (_i >= 0)
{
    with (ds_list_find_value(buffs, _i))
    {
        event_user(7);
        instance_destroy();
    }
    
    _i--;
}

with (o_skill_passive)
{
    if (owner == other.id)
        instance_destroy();
}

scr_animation_blocker_delete();

if (is_destroy_collision_clear)
{
    with (o_controller)
    {
        if (newgrid != -4)
        {
            scr_collision_clear(newgrid, other.x div 26, other.y div 26);
            scr_collision_clear(newgrid, other.xx div 26, other.yy div 26);
            scr_collision_clear(newgrid, other.xprevious div 26, other.yprevious div 26);
        }
    }
}

enum UnknownEnum
{
    Value_4 = 4,
    Value_5,
    Value_17 = 17
}
