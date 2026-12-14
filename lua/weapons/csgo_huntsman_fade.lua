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

SWEP.PrintName      = "Huntsman Knife" .. " | " .. "Fade" -- (the pack had "Forest DDPAT" here by mistake)
SWEP.Category       = "CS:GO Knives"
SWEP.SubCategory    = "Huntsman Knife"

SWEP.Spawnable      = true
SWEP.AdminSpawnable = true

SWEP.ViewModel      = "models/weapons/v_csgo_tactical.mdl"
SWEP.WorldModel     = "models/weapons/w_csgo_tactical.mdl"

SWEP.SkinIndex      = 0 -- plain knife: painted by the knife pattern system (cl_csgo_knife_patterns.lua), no skin texture needed
SWEP.PaintMaterial  = nil
SWEP.AreDaggers     = false

util.PrecacheModel( SWEP.ViewModel )
util.PrecacheModel( SWEP.WorldModel )
