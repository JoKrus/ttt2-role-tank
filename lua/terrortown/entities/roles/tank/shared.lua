if SERVER then
    AddCSLuaFile()
    resource.AddFile("materials/vgui/ttt/dynamic/roles/icon_tank.vmt")
end

function ROLE:PreInitialize()
    self.color = Color(80, 140, 90, 255)
    self.abbr = "tank"
    self.score.killsMultiplier = 2
    self.score.teamKillsMultiplier = -8
    self.unknownTeam = true
    self.defaultTeam = TEAM_INNOCENT
    self.defaultEquipment = INNO_EQUIPMENT
    self.conVarData = {
        pct = 0.2,
        maximum = 1,
        minPlayers = 5,
        minKarma = 400,
        togglable = true,
        random = 20
    }
end

function ROLE:Initialize()
    roles.SetBaseRole(self, ROLE_INNOCENT)
end

if SERVER then
    function TankDealtDamage(ply, hitgroup, dmginfo)
        if not ply or not IsValid(ply) or not ply:IsPlayer() then return end
        if ply:GetSubRole() ~= ROLE_TANK then return end
        if hitgroup == HITGROUP_HEAD then
            dmginfo:ScaleDamage(GetConVar("ttt2_tank_head_damage_scale"):GetFloat())
            LANG.Msg(ply, "ttt2_tank_damage_scaled", {
                reduced = GetConVar("ttt2_tank_head_damage_scale"):GetFloat()
            }, MSG_MSTACK_ROLE)
        else
            dmginfo:ScaleDamage(GetConVar("ttt2_tank_damage_scale"):GetFloat())
            LANG.Msg(ply, "ttt2_tank_damage_scaled", {
                reduced = GetConVar("ttt2_tank_damage_scale"):GetFloat()
            }, MSG_MSTACK_ROLE)
        end
    end

    hook.Add("ScalePlayerDamage", "TankDealtDamage", TankDealtDamage)
end

if CLIENT then
    function ROLE:AddToSettingsMenu(parent)
        local form = vgui.CreateTTT2Form(parent, "header_roles_additional")
        form:MakeSlider({
            serverConvar = "ttt2_tank_head_damage_scale",
            label = "label_tank_head_damage_value",
            min = 0,
            max = 1,
            decimal = 2
        })

        form:MakeSlider({
            serverConvar = "ttt2_tank_damage_scale",
            label = "label_tank_damage_value",
            min = 0,
            max = 1,
            decimal = 2
        })
    end
end