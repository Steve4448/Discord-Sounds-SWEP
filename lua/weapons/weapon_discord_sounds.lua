if SERVER then
    AddCSLuaFile()
elseif CLIENT then
    SWEP.WepSelectIcon = surface.GetTextureID("weapons/vetes/weapon_discord_sounds.vtf")
    SWEP.IconOverride = "weapons/vetes/weapon_discord_sounds.vtf"
end

SWEP.PrintName = "Discord Sounds"
SWEP.Author = "Vetes"
SWEP.Purpose = "Confuse people with Discord sounds."
SWEP.Instructions = "LMB to make Discord join call sound.\nRMB to make Discord leave call sound.\nR to make Discord ping sound."
SWEP.ViewModel = Model("models/weapons/v_hands.mdl")
SWEP.WorldModel = Model("models/vetes/discord_sounds_wmodel.mdl")
SWEP.Weight = 5
SWEP.Slot = 0
SWEP.SlotPos = 10
SWEP.AutoSwitchTo = false
SWEP.AutoSwitchFrom = false
SWEP.DrawAmmo = false
SWEP.DrawCrosshair = false
SWEP.Category = "Vetes' SWeps"
SWEP.Spawnable = true
SWEP.AdminSpawnable = true
SWEP.HoldType = "normal"

SWEP.Primary.Sound			= Sound("weapons/vetes/discord_join.wav")
SWEP.Primary.ClipSize		= -1
SWEP.Primary.DefaultClip	= -1
SWEP.Primary.Automatic		= false
SWEP.Primary.Ammo			= "none"
SWEP.Primary.Delay = 5
SWEP.Primary.SoundLevel = 100
SWEP.Primary.PitchPercent = 100
SWEP.Primary.Volume = 1

SWEP.Secondary.Sound			= Sound("weapons/vetes/discord_leave.wav")
SWEP.Secondary.ClipSize		= -1
SWEP.Secondary.DefaultClip	= -1
SWEP.Secondary.Automatic		= false
SWEP.Secondary.Ammo			= "none"
SWEP.Secondary.Delay = 5
SWEP.Secondary.SoundLevel = 100
SWEP.Secondary.PitchPercent = 100
SWEP.Secondary.Volume = 1

SWEP.ReloadValues = {
    Sound = Sound("weapons/vetes/discord_ping.wav"),
    Delay = 5,
    Timer = 0,
    SoundLevel = 100,
    PitchPercent = 100,
    Volume = 1
}

function SWEP:Initialize()
    self:SetHoldType(self.HoldType)
    self:DrawShadow(false)
end

function SWEP:PlaySound(actionType)
    if not IsValid(self:GetOwner()) then return end
    if CurTime() < self:GetNextPrimaryFire() || CurTime() < self:GetNextSecondaryFire() || CurTime() < self.ReloadValues.Timer then return end
    self:SetNextPrimaryFire(CurTime() + self.Primary.Delay)
    self:SetNextSecondaryFire(CurTime() + self.Secondary.Delay)
    self.ReloadValues.Timer = CurTime() + self.ReloadValues.Delay
    if CLIENT then return end
    self:GetOwner():EmitSound(actionType.Sound, actionType.SoundLevel, actionType.PitchPercent, actionType.Volume)
end

function SWEP:PrimaryAttack()
    self:PlaySound(self.Primary)
end

function SWEP:SecondaryAttack()
    self:PlaySound(self.Secondary)
end

function SWEP:Reload()
    self:PlaySound(self.ReloadValues)
end

function SWEP:DrawWorldModel()
    if not IsValid(self:GetOwner()) then
        self:DrawModel()
    end
end

function SWEP:DrawWorldModelTranslucent()
    if not IsValid(self:GetOwner()) then
        self:DrawModel()
    end
end