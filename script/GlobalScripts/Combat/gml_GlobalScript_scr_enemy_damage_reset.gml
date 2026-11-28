function scr_enemy_damage_reset()
{
    Slashing_Damage = 0;
    Blunt_Damage = 0;
    Piercing_Damage = 0;
    Rending_Damage = 0;
    Fire_Damage = 0;
    Shock_Damage = 0;
    Poison_Damage = 0;
    Caustic_Damage = 0;
    Frost_Damage = 0;
    Arcane_Damage = 0;
    Unholy_Damage = 0;
    Sacred_Damage = 0;
    Psionic_Damage = 0;
}

function scr_enemy_damage_load()
{
    Slashing_Damage = bSlashing_Damage + scr_buff_param("Slashing_Damage");
    Piercing_Damage = bPiercing_Damage + scr_buff_param("Piercing_Damage");
    Blunt_Damage = bBlunt_Damage + scr_buff_param("Blunt_Damage");
    Rending_Damage = bRending_Damage + scr_buff_param("Rending_Damage");
    Fire_Damage = bFire_Damage + scr_buff_param("Fire_Damage");
    Shock_Damage = bShock_Damage + scr_buff_param("Shock_Damage");
    Poison_Damage = bPoison_Damage + scr_buff_param("Poison_Damage");
    Caustic_Damage = bCaustic_Damage + scr_buff_param("Caustic_Damage");
    Frost_Damage = bFrost_Damage + scr_buff_param("Frost_Damage");
    Arcane_Damage = bArcane_Damage + scr_buff_param("Arcane_Damage");
    Unholy_Damage = bUnholy_Damage + scr_buff_param("Unholy_Damage");
    Sacred_Damage = bSacred_Damage + scr_buff_param("Sacred_Damage");
    Psionic_Damage = bPsionic_Damage + scr_buff_param("Psionic_Damage");
    DMG = bDMG;
}

function scr_damage_chance_reset()
{
    Knockback_Chance = 0;
    Bleeding_Chance = 0;
    Daze_Chance = 0;
    Stun_Chance = 0;
    Immob_Chance = 0;
    Stagger_Chance = 0;
}
