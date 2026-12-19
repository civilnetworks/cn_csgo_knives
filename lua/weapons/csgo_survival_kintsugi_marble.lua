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

SWEP.PrintName      = "Survival Knife" .. " | " .. "Kintsugi Marble"
SWEP.Category       = "CS:GO Knives - Custom"
SWEP.SubCategory    = "Survival Knife"
SWEP.IconOverride   = "vgui/entities/csgo_survival"

SWEP.Spawnable      = true
SWEP.AdminSpawnable = true

SWEP.ViewModel      = "models/weapons/v_csgo_survival.mdl"
SWEP.WorldModel     = "models/weapons/w_csgo_survival.mdl"

SWEP.SkinIndex      = 0
SWEP.PaintMaterial  = nil
SWEP.AreDaggers     = false

util.PrecacheModel( SWEP.ViewModel )
util.PrecacheModel( SWEP.WorldModel )
