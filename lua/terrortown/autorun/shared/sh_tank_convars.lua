-- replicated convars have to be created on both client and server
CreateConVar("ttt2_tank_damage_scale", 0.8, {FCVAR_ARCHIVE, FCVAR_NOTIFY, FCVAR_REPLICATED})
CreateConVar("ttt2_tank_head_damage_scale", 1, {FCVAR_ARCHIVE, FCVAR_NOTIFY, FCVAR_REPLICATED})