local player = game.Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local rootPart = character:WaitForChild("Torso")

local function createBoard(offset, title, contentText, boardSize)
    local part = Instance.new("Part")
    part.Name = title
    part.Size = boardSize
    part.CFrame = rootPart.CFrame * offset
    part.Anchored = true
    part.Massless = true
    part.Color = Color3.fromRGB(215, 197, 154)
    part.Material = Enum.Material.WoodPlanks
    part.Parent = workspace

    part:SetAttribute("Grabbable", true)
    part:SetAttribute("StrengthBoost", 1600)

    local surfaceGui = Instance.new("SurfaceGui", part)
    surfaceGui.Face = Enum.NormalId.Back
    surfaceGui.Adornee = part

    -- Centered Main Text
    local textLabel = Instance.new("TextLabel", surfaceGui)
    textLabel.Size = UDim2.new(1, 0, 0.8, 0)
    textLabel.BackgroundTransparency = 1
    textLabel.TextColor3 = Color3.fromRGB(255, 0, 0)
    textLabel.TextScaled = true
    textLabel.TextWrapped = true
    textLabel.TextXAlignment = Enum.TextXAlignment.Center
    textLabel.TextYAlignment = Enum.TextYAlignment.Center
    textLabel.Font = Enum.Font.SourceSansBold
    textLabel.Text = contentText

    -- Toggle Button
    local toggleButton = Instance.new("TextButton", surfaceGui)
    toggleButton.Size = UDim2.new(0.4, 0, 0.15, 0)
    toggleButton.Position = UDim2.new(0.55, 0, 0.82, 0)
    toggleButton.Text = "Unanchor"
    toggleButton.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
    toggleButton.TextColor3 = Color3.new(1, 1, 1)
    toggleButton.TextScaled = true

    local isAnchored = true
    toggleButton.MouseButton1Click:Connect(function()
        isAnchored = not isAnchored
        part.Anchored = isAnchored
        toggleButton.Text = isAnchored and "ANCHORED" or "UNANCHORED"
        toggleButton.BackgroundColor3 = isAnchored and Color3.fromRGB(63, 13, 3) or Color3.fromRGB(175, 175, 175)
    end)
    
    return part
end

-- Spawn Weapon List (Larger)
createBoard(CFrame.new(-4, 0, -6), "WeaponList", [[These are all Weapons Currently in V.10 of TeaVR's Custom OVR Guns:

1. Raging Bull - Whizzbanger
2. USP - HL2 USP
3. M1911 - M1911 Blowback
4. Python - .32 Revolver
5. MP5 - TEC-9
6. MK18 - AR-15
7. Glock 17 - Glock (idk)
8. UMP-45 - Kriss Vector
9. RPG-7 - OLD OVR RPG
10. Unmounted LMG - M249 Low Poly Mesh
11. Classic M1911 - OLD OVR M1911
12. Cobra - Plasma Revolver (CFVR)
13. Five-seven - Makarov
14. SPAS-12 - Spitfire
15. Super-Shorty - Raygun
16. AK74 - AN-94
17. M82 Barrett - SVD
18. AS VAL - VSS Vintorez
19. Saiga 12 - AA-12]], Vector3.new(6, 5, 0.2))

-- Spawn Changelog (Smaller)
createBoard(CFrame.new(4, 0, -6), "UNANCHORED", [[V.10 Changelog:

+ Added AA-12
~ Fixed MP-5 Mag Overlapping on TEC-9 Mag
~ Fixed Safety Being ON for AS VAL
~ Updated Changelog Board to Include ( V.(num) )]], Vector3.new(4, 3, 0.2))
