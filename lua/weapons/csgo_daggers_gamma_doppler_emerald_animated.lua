DEFINE_BASECLASS( "csgo_baseknife" )

if ( SERVER ) then
    SWEP.Weight         = 5
    SWEP.AutoSwitchTo   = false
    SWEP.AutoSwitchFrom = false
end

if ( CLIENT ) then
    SWEP.Slot         = 2
    SWEP.SlotPos      = 0
end

SWEP.PrintName      = "Shadow Daggers" .. " | " .. "Gamma Doppler Emerald (Animated)"
SWEP.Category       = "CS:GO Knives - Animated"
SWEP.SubCategory    = "Shadow Daggers"
SWEP.IconOverride   = "entities/csgo_daggers_gamma_doppler_emerald.png"

SWEP.Spawnable      = true
SWEP.AdminSpawnable = true

SWEP.ViewModel      = "models/weapons/v_csgo_push.mdl"
SWEP.WorldModel     = "models/weapons/w_csgo_push.mdl"

SWEP.SkinIndex      = 0 -- plain knife: painted by the knife pattern system (cl_csgo_knife_patterns.lua), no skin texture needed
SWEP.PaintMaterial  = nil
SWEP.AreDaggers     = true

util.PrecacheModel( SWEP.ViewModel )
util.PrecacheModel( SWEP.WorldModel )
