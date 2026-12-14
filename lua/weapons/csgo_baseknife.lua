AddCSLuaFile()

DEFINE_BASECLASS( "weapon_base" )

local ENTITY = FindMetaTable("Entity")

if ( SERVER ) then

    SWEP.Weight         = 5
    SWEP.AutoSwitchTo   = false
    SWEP.AutoSwitchFrom = false

    CreateConVar("csgo_knives_oldsounds", 0, FCVAR_ARCHIVE, "Play old sounds when swinging knife or hitting wall")
    CreateConVar("csgo_knives_backstabs", 1, FCVAR_ARCHIVE, "Allow backstabs")
    CreateConVar("csgo_knives_primary", 1, FCVAR_ARCHIVE, "Allow primary attacks")
    CreateConVar("csgo_knives_secondary", 1, FCVAR_ARCHIVE, "Allow secondary attacks")
    CreateConVar("csgo_knives_inspecting", 1, FCVAR_ARCHIVE, "Allow inspecting")
    CreateConVar("csgo_knives_decals", 1, FCVAR_ARCHIVE, "Paint wall decals when hit wall" )
    CreateConVar("csgo_knives_hiteffect", 1, FCVAR_ARCHIVE, "Draw effect when hit wall" )

    CreateConVar("csgo_knives_dmg_sec_back", 180, FCVAR_ARCHIVE, "How much damage deal when hit with secondary attack from behind")
    CreateConVar("csgo_knives_dmg_sec_front", 65, FCVAR_ARCHIVE, "How much damage deal when hit with secondary attack in front or from side")
    CreateConVar("csgo_knives_dmg_prim_back", 90, FCVAR_ARCHIVE, "How much damage deal when hit with primary attack from behind")
    CreateConVar("csgo_knives_dmg_prim_front1", 40, FCVAR_ARCHIVE, "How much damage deal when firstly hit with primary attack in front or from side")
    CreateConVar("csgo_knives_dmg_prim_front2", 25, FCVAR_ARCHIVE, "How much damage deal when subsequently hit with primary attack in front or from side")
end



if ( CLIENT ) then

    CreateClientConVar( "cl_csgo_knives_lefthanded", "0", true, false, "Flip knives viewmodel and hold knives on left hand" )

    SWEP.PrintName        = "CS:GO baseknife"
    SWEP.Slot             = 2
    SWEP.SlotPos          = 0
    SWEP.DrawAmmo         = false
    SWEP.DrawCrosshair    = true
    SWEP.ViewModelFOV     = 65
    SWEP.ViewModelFlip    = false
    SWEP.CSMuzzleFlashes  = true
    SWEP.UseHands         = true
    SWEP.ViewModelFlip    = cvars.Bool("cl_csgo_knives_lefthanded", false) -- ToDo

end

SWEP.Category              = "CS:GO Knives"

SWEP.Spawnable             = false
SWEP.AdminSpawnable        = false

--SWEP.ViewModel           = "models/weapons/v_csgo_default.mdl"
--SWEP.WorldModel          = "models/weapons/W_csgo_default.mdl"

SWEP.DrawWeaponInfoBox     = false

SWEP.Weight                = 5
SWEP.AutoSwitchTo          = false
SWEP.AutoSwitchFrom        = false

SWEP.Primary.ClipSize		  = -1
SWEP.Primary.Damage			  = -1
SWEP.Primary.DefaultClip   = -1
SWEP.Primary.Automatic     = true
SWEP.Primary.Ammo          = "none"


SWEP.Secondary.ClipSize    = -1
SWEP.Secondary.DefaultClip = -1
SWEP.Secondary.Damage      = -1
SWEP.Secondary.Automatic   = true
SWEP.Secondary.Ammo        = "none"

function SWEP:SetupDataTables() --This also used for variable declaration and SetVar/GetVar getting work
    self:NetworkVar("Float", 0, "InspectTime" )
    self:NetworkVar("Float", 1, "IdleTime" )
end



function SWEP:Initialize()
    self:SetHoldType( self.AreDaggers and "fist" or "knife" ) -- Avoid using SetWeaponHoldType! Otherwise the players could hold it wrong!
end



-- PaintMaterial
function SWEP:DrawWorldModel()
    if (self.PaintMaterial) then
        ENTITY.SetMaterial(self, self.PaintMaterial or nil )
    else
        ENTITY.SetSkin(self, self.SkinIndex or ENTITY.GetSkin(self) or 0 )
    end
    ENTITY.DrawModel(self)
end



function SWEP:PreDrawViewModel( vm, weapon, ply )
    if (not ( IsValid( vm ) and IsValid( weapon ) )) then
--    print( self, "PreDrawViewModel FAIL" )
        return
    end

--  print( self, "PreDrawViewModel", "vm", vm, vm:GetModel(), "\n",
--  "ply", ply, ply:GetModel(), "\n",
--  "weapon", weapon, weapon:GetModel(), "\n",
--  "weapon.PaintMaterial", weapon.PaintMaterial, "\n",
--  "weapon.SkinIndex", weapon.SkinIndex )

    if (weapon.PaintMaterial) then
        ENTITY.SetMaterial(vm, weapon.PaintMaterial or nil )
        ENTITY.SetSkin(vm, 0 )
    elseif (weapon.SkinIndex) then
        ENTITY.SetMaterial(vm, nil )
        ENTITY.SetSkin(vm, weapon.SkinIndex or ENTITY.GetSkin(vm) or 0 )
    else
        ENTITY.SetMaterial(vm, ENTITY.GetMaterial(vm) or nil )
        ENTITY.SetSkin(vm, ENTITY.GetSkin(vm) or 0 )
    end
end



function SWEP:Think()
    self.ViewModelFlip = cvars.Bool("cl_csgo_knives_lefthanded", false)
    if (CurTime() >= self:GetIdleTime()) then
        self:SendWeaponAnim( ACT_VM_IDLE )
        self:SetIdleTime( CurTime() + self.Owner:GetViewModel():SequenceDuration() )
    end
end



function SWEP:Deploy()
    self:SetInspectTime( 0 )
    self:SetIdleTime( CurTime() + self.Owner:GetViewModel():SequenceDuration() )
    self:SendWeaponAnim( ACT_VM_DRAW )
    self:SetNextPrimaryFire( CurTime() + 1 )
    self:SetNextSecondaryFire( CurTime() + 1 )
    return true
end



function SWEP:EntityFaceBack(ent)
    local angle = self.Owner:GetAngles().y -ENTITY.GetAngles(ent).y
    if (angle < -180) then
        angle = 360 + angle
    end
    if (angle <= 90 and angle >= -90) then
        return true
    end
    return false
end



function SWEP:FindHullIntersection(vecSrc, tr, mins, maxs, pEntity)

    local vecHullEnd = vecSrc + ((tr.HitPos - vecSrc) * 2)

    local tracedata = {}

    tracedata.start  = vecSrc
    tracedata.endpos = vecHullEnd
    tracedata.filter = pEntity
    tracedata.mask   = MASK_SOLID
    tracedata.mins   = mins
    tracedata.maxs   = maxs

    local tmpTrace = util.TraceLine( tracedata )

    if (tmpTrace.Hit) then
        tr = tmpTrace
        return tr
    end

    local distance = 999999

    for i = 0, 1 do
        for j = 0, 1 do
            for k = 0, 1 do

                local vecEnd = Vector()

                vecEnd.x = vecHullEnd.x + (i > 0 and maxs.x or mins.x)
                vecEnd.y = vecHullEnd.y + (j > 0 and maxs.y or mins.y)
                vecEnd.z = vecHullEnd.z + (k > 0 and maxs.z or mins.z)

                tracedata.endpos = vecEnd

                tmpTrace = util.TraceLine( tracedata )

                if (tmpTrace.Hit) then
                    local thisDistance = (tmpTrace.HitPos - vecSrc):Length()
                    if (thisDistance < distance) then
                        tr = tmpTrace
                        distance = thisDistance
                    end
                end
            end -- for k
        end -- for j
    end --for i

    return tr
end



function SWEP:PrimaryAttack()
    local prim = cvars.Bool("csgo_knives_primary", true)
    local sec  = cvars.Bool("csgo_knives_secondary", true)
    if (not ( prim or sec ) or ( CurTime() < self:GetNextPrimaryFire() )) then
        return
    end
    self:DoAttack( not prim ) -- If we can do primary attack, do it. Otherwise - do secondary.
end



function SWEP:SecondaryAttack()
    local prim = cvars.Bool("csgo_knives_primary", true)
    local sec  = cvars.Bool("csgo_knives_secondary", true)
    if (not ( prim or sec ) or ( CurTime() < self:GetNextSecondaryFire() )) then
        return
    end
    self:DoAttack( sec ) -- If we can do secondary attack, do it. Otherwise - do primary.
end



function SWEP:DoAttack( altfire )
    local attacker  = ENTITY.GetOwner(self)
    local range     = altfire and 48 or 64

    attacker:LagCompensation(true)

    local forward   = attacker:GetAimVector()
    local attackSrc = attacker:GetShootPos()
    local attackEnd = attackSrc + forward * range

    local tracedata = {}

    tracedata.start   = attackSrc
    tracedata.endpos  = attackEnd
    tracedata.filter  = attacker
    tracedata.mask    = MASK_SOLID
    tracedata.mins    = Vector( -16, -16, -18 ) -- head_hull_mins
    tracedata.maxs    = Vector( 16, 16, 18 ) -- head_hull_maxs

    local tr = util.TraceLine( tracedata )
    if (not tr.Hit) then
        tr = util.TraceHull( tracedata )
    end
    if (tr.Hit and ( not (IsValid(tr.Entity) and tr.Entity) or tr.HitWorld )) then
        -- Calculate the point of intersection of the line (or hull) and the object we hit
        -- This is and approximation of the "best" intersection
        local hullDuckMins, HullDuckMaxs = attacker:GetHullDuck()
        tr = self:FindHullIntersection(attackSrc, tr, hullDuckMins, HullDuckMaxs, attacker)
        attackEnd = tr.HitPos -- This is the point on the actual surface (the hull could have hit space)
    end

    local didHit = tr.Hit and not tr.HitSky
    local hitEntity = IsValid(tr.Entity) and tr.Entity or Entity(0) -- Ugly hack to destroy glass surf. 0 is worldspawn.
    local didHitPlrOrNPC = hitEntity and ( hitEntity:IsPlayer() or hitEntity:IsNPC() ) and IsValid( hitEntity )

    local firstHit = not altfire and ( ( self:GetNextPrimaryFire() + 0.4 ) < CurTime() ) -- First swing does full damage, subsequent swings do less

    tr.HitGroup = HITGROUP_GENERIC -- Hack to disable damage scaling. No matter where we hit it, the damage should be as is.

    -- Calculate damage and deal hurt if we can
    local backstab   = cvars.Bool("csgo_knives_backstabs", true) and didHitPlrOrNPC and self:EntityFaceBack( hitEntity ) -- Because we can only backstab creatures
    local RMB_BACK   = cvars.Number("csgo_knives_dmg_sec_back", 180)
    local RMB_FRONT  = cvars.Number("csgo_knives_dmg_sec_front", 65)
    local LMB_BACK   = cvars.Number("csgo_knives_dmg_prim_back", 90)
    local LMB_FRONT1 = cvars.Number("csgo_knives_dmg_prim_front1", 40)
    local LMB_FRONT2 = cvars.Number("csgo_knives_dmg_prim_front2", 25)

    local damage = ( altfire and ( backstab and RMB_BACK or RMB_FRONT ) ) or ( backstab and LMB_BACK ) or ( firstHit and LMB_FRONT1 ) or LMB_FRONT2

    local force = forward:GetNormalized() * 300 * cvars.Number("phys_pushscale", 1) -- simplified result of CalculateMeleeDamageForce()

    local damageinfo = DamageInfo()

    damageinfo:SetAttacker( attacker )
    damageinfo:SetInflictor( self )
    damageinfo:SetDamage( damage )
    damageinfo:SetDamageType( bit.bor( DMG_BULLET , DMG_NEVERGIB ) )
    damageinfo:SetDamageForce( force )
    damageinfo:SetDamagePosition( attackEnd )

    hitEntity:DispatchTraceAttack( damageinfo, tr, forward )

    if (tr.HitWorld and not tr.HitSky) then --and ( game.SinglePlayer() or CLIENT )

        if (cvars.Bool("csgo_knives_decals", true)) then
            util.Decal( "ManhackCut", attackSrc - forward, attackEnd + forward, true )
        end

        if (cvars.Bool("csgo_knives_hiteffect", true)) then
            local effectdata = EffectData()
            effectdata:SetOrigin( tr.HitPos + tr.HitNormal )
            effectdata:SetStart( tr.StartPos )
            effectdata:SetSurfaceProp( tr.SurfaceProps )
            effectdata:SetDamageType( DMG_SLASH )
            effectdata:SetHitBox( tr.HitBox )
            effectdata:SetNormal( tr.HitNormal )
            effectdata:SetEntity( tr.Entity )
            effectdata:SetAngles( forward:Angle() )
            util.Effect( "csgo_knifeimpact", effectdata )
        end
    end

    -- Change next attack time
    local nextAttack = CurTime() + ( altfire and 1.0 or didHit and 0.5 or 0.4 )
    self:SetNextPrimaryFire( nextAttack )
    self:SetNextSecondaryFire( nextAttack )

    -- Send animation to attacker
    attacker:SetAnimation( PLAYER_ATTACK1 )

    -- Send animation to viewmodel
    local Act = didHit and ( altfire and ( backstab and ACT_VM_SWINGHARD or ACT_VM_HITCENTER2 ) or ( backstab and ACT_VM_SWINGHIT or ACT_VM_HITCENTER ) ) or ( altfire and ACT_VM_MISSCENTER2 or ACT_VM_MISSCENTER )
    if (Act) then
        self:SendWeaponAnim( Act )
        self:SetIdleTime( CurTime() + self.Owner:GetViewModel():SequenceDuration() )
    end

    -- Play sound
    -- Sound("...") were added to precache sounds
    local oldsounds   = cvars.Bool("csgo_knives_oldsounds", false)
    local stabSnd     = Sound("csgo_knife.Stab")
    local hitSnd      = Sound("csgo_knife.Hit")
    local hitwallSnd  = oldsounds and Sound("csgo_knife.HitWall_old") or Sound("csgo_knife.HitWall")
    local slashSnd    = oldsounds and Sound("csgo_knife.Slash_old") or Sound("csgo_knife.Slash")

    local snd = didHitPlrOrNPC and ( altfire and stabSnd or hitSnd ) or didHit and hitwallSnd or slashSnd
    self:EmitSound( snd )

    attacker:LagCompensation(false) -- Don't forget to disable it!
end



function SWEP:Reload()
    if self.Owner:IsNPC() then return end -- NPCs aren't supposed to reload it

    local keydown = self.Owner:KeyDown(IN_ATTACK) or self.Owner:KeyDown(IN_ATTACK2) or self.Owner:KeyDown(IN_ZOOM)
    if (not cvars.Bool("csgo_knives_inspecting", true) or keydown) then
        return
    end

    local getseq = ENTITY.GetSequence(self)
    local act = ENTITY.GetSequenceActivity(self, getseq) --GetActivity() method doesn't work :\
    if ( act == ACT_VM_IDLE_LOWERED and CurTime() < self:GetInspectTime() ) then
        self:SetInspectTime( CurTime() + 0.1 ) -- We should press R repeately instead of holding it to loop
        return end

    self:SendWeaponAnim(ACT_VM_IDLE_LOWERED)
    self:SetIdleTime( CurTime() + self.Owner:GetViewModel():SequenceDuration() )
    self:SetInspectTime( CurTime() + 0.1 )
end



function SWEP:Holster( wep )
    return true
end



function SWEP:OnRemove()
end



function SWEP:OwnerChanged()
end

--YOU'RE WINNER!
