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

SWEP.PrintName      = "Shadow Daggers" .. " | " .. "Gamma Doppler Emerald"
SWEP.Category       = "CS:GO Knives (pattern tests)" -- one phase only, for testing; the crates give csgo_daggers_doppler / csgo_daggers_gamma_doppler

SWEP.Spawnable      = true
SWEP.AdminSpawnable = true

SWEP.ViewModel      = "models/weapons/v_csgo_push.mdl"
SWEP.WorldModel     = "models/weapons/w_csgo_push.mdl"

SWEP.SkinIndex      = 0 -- plain knife: painted by the knife pattern system (cl_csgo_knife_patterns.lua), no skin texture needed
SWEP.PaintMaterial  = nil
SWEP.AreDaggers     = true

util.PrecacheModel( SWEP.ViewModel )
util.PrecacheModel( SWEP.WorldModel )
