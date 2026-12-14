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

SWEP.PrintName      = "Butterfly Knife" .. " | " .. "Gamma Doppler Emerald (Animated)"
SWEP.Category       = "CS:GO Knives - Animated"
SWEP.SubCategory    = "Butterfly Knife"
SWEP.IconOverride   = "entities/csgo_butterfly_gamma_doppler_emerald.png"

SWEP.Spawnable      = true
SWEP.AdminSpawnable = true

SWEP.ViewModel      = "models/weapons/v_csgo_butterfly.mdl"
SWEP.WorldModel     = "models/weapons/w_csgo_butterfly.mdl"

SWEP.SkinIndex      = 0 -- plain knife: painted by the knife pattern system (cl_csgo_knife_patterns.lua), no skin texture needed
SWEP.PaintMaterial  = nil
SWEP.AreDaggers     = false

util.PrecacheModel( SWEP.ViewModel )
util.PrecacheModel( SWEP.WorldModel )
