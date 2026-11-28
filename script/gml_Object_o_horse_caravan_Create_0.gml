event_inherited();
isIdleAnimation = true;
image_speed = 1;
is_life = false;
depth_add = 10;
is_quest = true;
bDamage_Received = 200;
Damage_Received = 200;
image_index = irandom(image_number);
has_idle_state = false;

change_ko_state = function()
{
    if (scr_caravanCooldownGetTurns("horseCooldownTimestamp", "horseCooldown"))
    {
        return false;
    }
    else if (!scr_pat_prototype(x, y, 0, 0))
    {
        state = "idle";
        scr_update_FSM_NPC();
        sprite_index = object_get_sprite(object_index);
        
        with (npc_target)
            npc_sprite = other.sprite_index;
        
        image_speed = 1;
        is_life = false;
        is_neutral = true;
        HP = max_hp;
        return true;
    }
    
    return false;
};
