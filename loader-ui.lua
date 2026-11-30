local playersService
local success_players = pcall(function()
    playersService = game:GetService("Players")
end)

if not playersService then
    local playersChild = game:FindFirstChild("Players")
    if playersChild then
        playersService = playersChild
    else
        for _, child in pairs(game:GetChildren()) do
            if child.Name == "Players" then
                playersService = child
                break
            end
        end
    end
end

if not playersService then
    error("Could not find Players service")
end

local player = playersService.LocalPlayer
local TweenService = pcall(function() return game:GetService("TweenService") end) and game:GetService("TweenService")
local UserInputService = pcall(function() return game:GetService("UserInputService") end) and game:GetService("UserInputService")
local RunService = pcall(function() return game:GetService("RunService") end) and game:GetService("RunService")
local Lighting = pcall(function() return game:GetService("Lighting") end) and game:GetService("Lighting")
local Camera = workspace.CurrentCamera
local coreGui = nil
pcall(function() coreGui = game:GetService("CoreGui") end)
if not coreGui then
    coreGui = player:FindFirstChild("PlayerGui")
end

local currentScript = nil

local KeyFileName = "wings/luaauth.key"

local function SaveKey(key)
    if writefile then
        pcall(function() 
            if makefolder and (not isfolder or not isfolder("wings")) then
                makefolder("wings")
            end
            writefile(KeyFileName, key) 
        end)
    end
end

local function ReadSavedKey(fileName)
    if not isfile or not readfile then return nil end
    local success, result = pcall(function()
        if not isfile(fileName) then return nil end
        return readfile(fileName)
    end)
    if success and type(result) == "string" then
        result = result:gsub("^%s+", ""):gsub("%s+$", "")
        if result ~= "" then return result end
    end
    return nil
end

local function LoadSavedKey()
    return ReadSavedKey(KeyFileName) or ReadSavedKey("wings/wings.key")
end

local function LaunchScript(key, scriptData)
    script_key = key
    getgenv().script_key = key
    _G.script_key = key
    local api = loadstring(game:HttpGet("https://api.luaauth.com/library"))()
    api.script_id = scriptData.uuid
    return api.load_script(key)
end

local wings = Instance.new("ScreenGui")
local MainFrame = Instance.new("Frame")
local MainCorner = Instance.new("UICorner")
local MainStroke = Instance.new("UIStroke")
local TopBar = Instance.new("Frame")
local Title = Instance.new("TextLabel")
local CloseButton = Instance.new("TextButton")
local CloseCorner = Instance.new("UICorner")
local MinimizeButton = Instance.new("TextButton")
local MinimizeCorner = Instance.new("UICorner")
local Subtitle = Instance.new("TextLabel")
local SubtitleDesc = Instance.new("TextLabel")
local Sidebar = Instance.new("Frame")
local SidebarDivider = Instance.new("Frame")
local WebsiteTab = Instance.new("TextButton")
local WebsiteTabCorner = Instance.new("UICorner")
local SupportTab = Instance.new("TextButton")
local SupportTabCorner = Instance.new("UICorner")
local MarketTab = Instance.new("TextButton")
local MarketTabCorner = Instance.new("UICorner")
local ContentArea = Instance.new("Frame")

local KeySection = Instance.new("Frame")
local KeySectionCorner = Instance.new("UICorner")
local KeySectionStroke = Instance.new("UIStroke")
local KeyInputBg = Instance.new("Frame")
local KeyInputBgCorner = Instance.new("UICorner")
local KeyInputBgStroke = Instance.new("UIStroke")
local KeyInput = Instance.new("TextBox")
local KeyActionContainer = Instance.new("Frame")
local GetKeyButton = Instance.new("TextButton")
local GetKeyButtonCorner = Instance.new("UICorner")
local GetKeyButtonStroke = Instance.new("UIStroke")
local LoadButton = Instance.new("TextButton")
local LoadButtonCorner = Instance.new("UICorner")
local LoadButtonStroke = Instance.new("UIStroke")
local StatusLabel = Instance.new("TextLabel")

local UserSection = Instance.new("Frame")
local UserDivider = Instance.new("Frame")
local UserProfile = Instance.new("Frame")
local UserProfileCorner = Instance.new("UICorner")
local UserProfileStroke = Instance.new("UIStroke")
local UserInitial = Instance.new("TextLabel")
local Username = Instance.new("TextLabel")
local UserId = Instance.new("TextLabel")

local Colors = {
    Background = Color3.fromRGB(15, 16, 21),
    Outline = Color3.fromRGB(20, 22, 24),
    Outline2 = Color3.fromRGB(29, 29, 33),
    Element = Color3.fromRGB(28, 27, 38),
    Text = Color3.fromRGB(200, 200, 207),
    Text2 = Color3.fromRGB(151, 150, 162),
    HoverElement = Color3.fromRGB(41, 41, 48),
    Accent = Color3.fromRGB(81, 124, 253)
}

wings.Name = "IonutDEV"
wings.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

MainFrame.Name = "MainFrame"
MainFrame.Parent = IonutDEV
MainFrame.BackgroundColor3 = Colors.Background
MainFrame.BackgroundTransparency = 0.1 
MainFrame.BorderSizePixel = 0
MainFrame.Position = UDim2.new(0.5, -225, 0.5, -175)
MainFrame.Size = UDim2.new(0, 450, 0, 350)
MainFrame.ClipsDescendants = false

local UIScale = Instance.new("UIScale")
UIScale.Name = "UIScale"
UIScale.Parent = MainFrame

if UserInputService.TouchEnabled and not UserInputService.MouseEnabled then
    UIScale.Scale = 0.85
end

MainCorner.Name = "MainCorner"
MainCorner.Parent = MainFrame
MainCorner.CornerRadius = UDim.new(0, 10)

MainStroke.Name = "MainStroke"
MainStroke.Parent = MainFrame
MainStroke.Color = Colors.Outline
MainStroke.Thickness = 2

TopBar.Name = "TopBar"
TopBar.Parent = MainFrame
TopBar.BackgroundTransparency = 1
TopBar.Size = UDim2.new(1, 0, 0, 60)

Title.Name = "Title"
Title.Parent = TopBar
Title.BackgroundTransparency = 1
Title.Position = UDim2.new(0, 20, 0, 18)
Title.Size = UDim2.new(0, 50, 0, 25)
Title.Font = Enum.Font.GothamBold
Title.Text = "wings"
Title.TextColor3 = Colors.Text
Title.TextSize = 20
Title.TextXAlignment = Enum.TextXAlignment.Left

CloseButton.Name = "CloseButton"
CloseButton.Parent = TopBar
CloseButton.BackgroundColor3 = Colors.Background
CloseButton.BackgroundTransparency = 0.5
CloseButton.BorderSizePixel = 0
CloseButton.Position = UDim2.new(0, 398, 0, 18)
CloseButton.Size = UDim2.new(0, 22, 0, 22)
CloseButton.Font = Enum.Font.GothamBold
CloseButton.Text = "×"
CloseButton.TextColor3 = Colors.Text
CloseButton.TextSize = 16

CloseCorner.Parent = CloseButton
CloseCorner.CornerRadius = UDim.new(0, 4)

MinimizeButton.Name = "MinimizeButton"
MinimizeButton.Parent = TopBar
MinimizeButton.BackgroundColor3 = Colors.Background
MinimizeButton.BackgroundTransparency = 0.5
MinimizeButton.BorderSizePixel = 0
MinimizeButton.Position = UDim2.new(0, 368, 0, 18)
MinimizeButton.Size = UDim2.new(0, 22, 0, 22)
MinimizeButton.Font = Enum.Font.GothamBold
MinimizeButton.Text = "−"
MinimizeButton.TextColor3 = Colors.Text
MinimizeButton.TextSize = 16

MinimizeCorner.Parent = MinimizeButton
MinimizeCorner.CornerRadius = UDim.new(0, 4)

Subtitle.Name = "Subtitle"
Subtitle.Parent = TopBar
Subtitle.BackgroundTransparency = 1
Subtitle.Position = UDim2.new(0, 150, 0, 22)
Subtitle.Size = UDim2.new(0, 200, 0, 18)
Subtitle.Font = Enum.Font.GothamSemibold
Subtitle.Text = "Authentication"
Subtitle.TextColor3 = Colors.Text
Subtitle.TextSize = 15
Subtitle.TextXAlignment = Enum.TextXAlignment.Left

SubtitleDesc.Name = "SubtitleDesc"
SubtitleDesc.Parent = TopBar
SubtitleDesc.BackgroundTransparency = 1
SubtitleDesc.Position = UDim2.new(0, 150, 0, 43)
SubtitleDesc.Size = UDim2.new(0, 200, 0, 12)
SubtitleDesc.Font = Enum.Font.Gotham
SubtitleDesc.Text = "Enter your key to continue"
SubtitleDesc.TextColor3 = Colors.Text2
SubtitleDesc.TextSize = 11
SubtitleDesc.TextXAlignment = Enum.TextXAlignment.Left

Sidebar.Name = "Sidebar"
Sidebar.Parent = MainFrame
Sidebar.BackgroundTransparency = 1
Sidebar.Position = UDim2.new(0, 20, 0, 75)
Sidebar.Size = UDim2.new(0, 110, 0, 200)

SidebarDivider.Name = "SidebarDivider"
SidebarDivider.Parent = MainFrame
SidebarDivider.BackgroundColor3 = Colors.Outline2
SidebarDivider.BorderSizePixel = 0
SidebarDivider.Position = UDim2.new(0, 140, 0, 70)
SidebarDivider.Size = UDim2.new(0, 1, 0, 210)

WebsiteTab.Name = "WebsiteTab"
WebsiteTab.Parent = Sidebar
WebsiteTab.BackgroundTransparency = 1
WebsiteTab.Position = UDim2.new(0, 0, 0, 0)
WebsiteTab.Size = UDim2.new(0, 90, 0, 24)
WebsiteTab.Font = Enum.Font.Gotham
WebsiteTab.Text = "Website"
WebsiteTab.TextColor3 = Colors.Accent
WebsiteTab.TextSize = 13
WebsiteTab.TextXAlignment = Enum.TextXAlignment.Left

WebsiteTabCorner.Parent = WebsiteTab
WebsiteTabCorner.CornerRadius = UDim.new(0, 5)

SupportTab.Name = "SupportTab"
SupportTab.Parent = Sidebar
SupportTab.BackgroundTransparency = 1
SupportTab.Position = UDim2.new(0, 0, 0, 32)
SupportTab.Size = UDim2.new(0, 90, 0, 24)
SupportTab.Font = Enum.Font.Gotham
SupportTab.Text = "Support"
SupportTab.TextColor3 = Colors.Text
SupportTab.TextSize = 13
SupportTab.TextXAlignment = Enum.TextXAlignment.Left

SupportTabCorner.Parent = SupportTab
SupportTabCorner.CornerRadius = UDim.new(0, 5)

MarketTab.Name = "MarketTab"
MarketTab.Parent = Sidebar
MarketTab.BackgroundTransparency = 1
MarketTab.Position = UDim2.new(0, 0, 0, 64)
MarketTab.Size = UDim2.new(0, 90, 0, 24)
MarketTab.Font = Enum.Font.Gotham
MarketTab.Text = ""
MarketTab.TextColor3 = Colors.Text
MarketTab.TextSize = 13
MarketTab.TextXAlignment = Enum.TextXAlignment.Left

MarketTabCorner.Parent = MarketTab
MarketTabCorner.CornerRadius = UDim.new(0, 5)

ContentArea.Name = "ContentArea"
ContentArea.Parent = MainFrame
ContentArea.BackgroundTransparency = 1
ContentArea.Position = UDim2.new(0, 150, 0, 85)
ContentArea.Size = UDim2.new(0, 280, 0, 185)

KeySection.Name = "KeySection"
KeySection.Parent = ContentArea
KeySection.BackgroundColor3 = Colors.Background
KeySection.BackgroundTransparency = 0.6
KeySection.BorderSizePixel = 0
KeySection.Size = UDim2.new(1, -10, 0, 160)
KeySection.Position = UDim2.new(0, 0, 0, 0)

KeySectionCorner.CornerRadius = UDim.new(0, 8)
KeySectionCorner.Parent = KeySection

KeySectionStroke.Color = Colors.Outline
KeySectionStroke.Thickness = 1
KeySectionStroke.Parent = KeySection

local KeySectionTitle = Instance.new("TextLabel")
KeySectionTitle.Name = "KeySectionTitle"
KeySectionTitle.Parent = KeySection
KeySectionTitle.BackgroundTransparency = 1
KeySectionTitle.Position = UDim2.new(0, 15, 0, 12)
KeySectionTitle.Size = UDim2.new(1, -30, 0, 18)
KeySectionTitle.Font = Enum.Font.GothamMedium
KeySectionTitle.Text = "Key System"
KeySectionTitle.TextColor3 = Colors.Text
KeySectionTitle.TextSize = 14
KeySectionTitle.TextXAlignment = Enum.TextXAlignment.Left

StatusLabel.Name = "StatusLabel"
StatusLabel.Parent = KeySection
StatusLabel.BackgroundTransparency = 1
StatusLabel.Position = UDim2.new(0, 15, 0, 32)
StatusLabel.Size = UDim2.new(1, -30, 0, 30)
StatusLabel.TextWrapped = true
StatusLabel.TextYAlignment = Enum.TextYAlignment.Top
StatusLabel.Font = Enum.Font.Gotham
StatusLabel.Text = "Enter your license key to proceed"
StatusLabel.TextColor3 = Colors.Text2
StatusLabel.TextSize = 11
StatusLabel.TextXAlignment = Enum.TextXAlignment.Left

KeyInputBg.Name = "KeyInputBg"
KeyInputBg.Parent = KeySection
KeyInputBg.BackgroundColor3 = Colors.Background
KeyInputBg.BackgroundTransparency = 0.5
KeyInputBg.Position = UDim2.new(0.5, -125, 0, 70)
KeyInputBg.Size = UDim2.new(0, 250, 0, 38)

KeyInputBgCorner.CornerRadius = UDim.new(0, 6)
KeyInputBgCorner.Parent = KeyInputBg

KeyInputBgStroke.Color = Colors.Outline2
KeyInputBgStroke.Thickness = 1
KeyInputBgStroke.Parent = KeyInputBg

KeyInput.Name = "KeyInput"
KeyInput.Parent = KeyInputBg
KeyInput.BackgroundTransparency = 1
KeyInput.Position = UDim2.new(0, 12, 0, 0)
KeyInput.Size = UDim2.new(1, -24, 1, 0)
KeyInput.Font = Enum.Font.Gotham
KeyInput.PlaceholderText = "Paste key here..."
KeyInput.PlaceholderColor3 = Colors.Text2
KeyInput.Text = ""
KeyInput.TextColor3 = Colors.Text
KeyInput.TextSize = 13
KeyInput.TextXAlignment = Enum.TextXAlignment.Left
KeyInput.ClearTextOnFocus = false
KeyInput.ZIndex = 5

KeyActionContainer.Name = "KeyActionContainer"
KeyActionContainer.Parent = KeySection
KeyActionContainer.BackgroundTransparency = 1
KeyActionContainer.Position = UDim2.new(0, 15, 1, -40)
KeyActionContainer.Size = UDim2.new(1, -30, 0, 32)

GetKeyButton.Name = "GetKeyButton"
GetKeyButton.Parent = KeyActionContainer
GetKeyButton.BackgroundColor3 = Colors.Background
GetKeyButton.BackgroundTransparency = 0.5
GetKeyButton.Size = UDim2.new(0.4, -5, 1, 0)
GetKeyButton.Font = Enum.Font.GothamMedium
GetKeyButton.Text = "Get Key"
GetKeyButton.TextColor3 = Colors.Text
GetKeyButton.TextSize = 12

GetKeyButtonCorner.CornerRadius = UDim.new(0, 6)
GetKeyButtonCorner.Parent = GetKeyButton

GetKeyButtonStroke.Color = Colors.Outline2
GetKeyButtonStroke.Thickness = 1
GetKeyButtonStroke.Parent = GetKeyButton

LoadButton.Name = "LoadButton"
LoadButton.Parent = KeyActionContainer
LoadButton.BackgroundColor3 = Colors.Accent
LoadButton.Position = UDim2.new(0.4, 5, 0, 0)
LoadButton.Size = UDim2.new(0.6, -5, 1, 0)
LoadButton.Font = Enum.Font.GothamMedium
LoadButton.Text = "Verify & Load"
LoadButton.TextColor3 = Color3.fromRGB(255, 255, 255)
LoadButton.TextSize = 12

LoadButtonCorner.CornerRadius = UDim.new(0, 6)
LoadButtonCorner.Parent = LoadButton

LoadButtonStroke.Color = Colors.Outline2
LoadButtonStroke.Thickness = 1
LoadButtonStroke.Transparency = 1
LoadButtonStroke.Parent = LoadButton

UserSection.Name = "UserSection"
UserSection.Parent = MainFrame
UserSection.BackgroundTransparency = 1
UserSection.Position = UDim2.new(0, 20, 0, 290)
UserSection.Size = UDim2.new(0, 110, 0, 50)

UserDivider.Name = "UserDivider"
UserDivider.Parent = UserSection
UserDivider.BackgroundColor3 = Colors.Outline2
UserDivider.BorderSizePixel = 0
UserDivider.Size = UDim2.new(0, 110, 0, 1)

UserProfile.Name = "UserProfile"
UserProfile.Parent = UserSection
UserProfile.BackgroundColor3 = Colors.Element
UserProfile.BorderSizePixel = 0
UserProfile.Position = UDim2.new(0, 0, 0, 15)
UserProfile.Size = UDim2.new(0, 32, 0, 32)

UserProfileCorner.Parent = UserProfile
UserProfileCorner.CornerRadius = UDim.new(1, 0)

UserProfileStroke.Parent = UserProfile
UserProfileStroke.Color = Colors.Outline
UserProfileStroke.Thickness = 1

local UserAvatar = Instance.new("ImageLabel")
UserAvatar.Name = "UserAvatar"
UserAvatar.Parent = UserProfile
UserAvatar.BackgroundTransparency = 1
UserAvatar.Size = UDim2.new(1, 0, 1, 0)
UserAvatar.Image = playersService:GetUserThumbnailAsync(player.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size48x48)

local UserAvatarCorner = Instance.new("UICorner")
UserAvatarCorner.CornerRadius = UDim.new(1, 0)
UserAvatarCorner.Parent = UserAvatar

Username.Name = "Username"
Username.Parent = UserSection
Username.BackgroundTransparency = 1
Username.Position = UDim2.new(0, 40, 0, 18)
Username.Size = UDim2.new(0, 65, 0, 14)
Username.Font = Enum.Font.GothamMedium
Username.Text = player.DisplayName
Username.TextColor3 = Colors.Text
Username.TextSize = 12
Username.TextXAlignment = Enum.TextXAlignment.Left

UserId.Name = "UserId"
UserId.Parent = UserSection
UserId.BackgroundTransparency = 1
UserId.Position = UDim2.new(0, 40, 0, 32)
UserId.Size = UDim2.new(0, 65, 0, 10)
UserId.Font = Enum.Font.Gotham
UserId.Text = "ID: " .. player.UserId
UserId.TextColor3 = Colors.Text2
UserId.TextSize = 8
UserId.TextXAlignment = Enum.TextXAlignment.Left

local function GetCalculatedRayPosition(Position, Normal, Origin, Direction)
    local N = Normal
    local D = Direction
    local V = Origin - Position

    local Number = (N.x * V.x) + (N.y * V.y) + (N.z * V.z)
    local Den = (N.x * D.x) + (N.y * D.y) + (N.z * D.z)
    local A = -Number / Den

    return Origin + (A * Direction)
end

local function MakeBlurred(Item)
    local BlurItem = Item
    
    local Part = Instance.new("Part")
    Part.Material = Enum.Material.Glass
    Part.Transparency = 0.97
    Part.Reflectance = 1
    Part.CastShadow = false
    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CollisionGroup = " "
    Part.Size = Vector3.new(1, 1, 1) * 0.01
    Part.Color = Color3.fromRGB(0, 0, 0)
    Part.Parent = Camera

    local BlockMesh = Instance.new("BlockMesh")
    BlockMesh.Parent = Part

    local DepthOfField = Instance.new("DepthOfFieldEffect")
    DepthOfField.Enabled = true
    DepthOfField.FarIntensity = 0
    DepthOfField.FocusDistance = 0
    DepthOfField.InFocusRadius = 1000
    DepthOfField.NearIntensity = 1
    DepthOfField.Name = "wingsBlur"
    DepthOfField.Parent = Lighting

    local RunService = game:GetService("RunService")
    local renderConnection = RunService.RenderStepped:Connect(function()
        if Item.Visible and Item.Parent then
            DepthOfField.NearIntensity = 1
            Part.Transparency = 0.97

            local Corner0 = BlurItem.AbsolutePosition
            local Corner1 = Corner0 + BlurItem.AbsoluteSize
            
            local Ray0 = Camera:ScreenPointToRay(Corner0.X, Corner0.Y, 1)
            local Ray1 = Camera:ScreenPointToRay(Corner1.X, Corner1.Y, 1)

            local Origin = Camera.CFrame.Position + Camera.CFrame.LookVector * (0.05 - Camera.NearPlaneZ)
            local Normal = Camera.CFrame.LookVector

            local Position0 = GetCalculatedRayPosition(Origin, Normal, Ray0.Origin, Ray0.Direction)
            local Position1 = GetCalculatedRayPosition(Origin, Normal, Ray1.Origin, Ray1.Direction)

            Position0 = Camera.CFrame:PointToObjectSpace(Position0)
            Position1 = Camera.CFrame:PointToObjectSpace(Position1)

            local Size = Position1 - Position0
            local Center = (Position0 + Position1) / 2

            BlockMesh.Offset = Center
            BlockMesh.Scale = Size / 0.0101
            Part.CFrame = Camera.CFrame
        else
            DepthOfField.NearIntensity = 0
            BlockMesh.Offset = Vector3.new(0, 0, 0)
            BlockMesh.Scale = Vector3.new(0, 0, 0)
        end
    end)
    
    Item.AncestryChanged:Connect(function()
        if not Item:IsDescendantOf(game) then
            renderConnection:Disconnect()
            Part:Destroy()
            DepthOfField:Destroy()
        end
    end)
end

local function ShowLoader()
    if wings.Parent == coreGui then return end
    wings.Parent = coreGui
    MakeBlurred(MainFrame)
end

local dragToggle = nil
local dragSpeed = 0.25
local dragStart = nil
local startPos = nil

CloseButton.ZIndex = 10
MinimizeButton.ZIndex = 10

local function updateInput(input)
    local delta = input.Position - dragStart
    local position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    TweenService:Create(MainFrame, TweenInfo.new(dragSpeed), {Position = position}):Play()
end

TopBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragToggle = true
        dragStart = input.Position
        startPos = MainFrame.Position
        
        local inputChanged
        inputChanged = input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragToggle = false
                if inputChanged then inputChanged:Disconnect() end
            end
        end)
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        if dragToggle then
            updateInput(input)
        end
    end
end)

CloseButton.MouseButton1Click:Connect(function()
    wings:Destroy()
end)

local minimized = false
local originalSize = UDim2.new(0, 450, 0, 350)
local minimizedSize = UDim2.new(0, 450, 0, 60)

MinimizeButton.MouseButton1Click:Connect(function()
    minimized = not minimized
    if minimized then
        ContentArea.Visible = false
        Sidebar.Visible = false
        SidebarDivider.Visible = false
        UserSection.Visible = false
        TweenService:Create(MainFrame, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Size = minimizedSize}):Play()
        MinimizeButton.Text = "+"
    else
        local tween = TweenService:Create(MainFrame, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Size = originalSize})
        tween:Play()
        tween.Completed:Wait()
        ContentArea.Visible = true
        Sidebar.Visible = true
        SidebarDivider.Visible = true
        UserSection.Visible = true
        MinimizeButton.Text = "−"
    end
end)

local selectedTab = WebsiteTab
local function selectTab(tab)
    WebsiteTab.TextColor3 = Colors.Text
    SupportTab.TextColor3 = Colors.Text
    MarketTab.TextColor3 = Colors.Text
    tab.TextColor3 = Colors.Accent
    selectedTab = tab
end

WebsiteTab.MouseButton1Click:Connect(function() selectTab(WebsiteTab) end)
SupportTab.MouseButton1Click:Connect(function() selectTab(SupportTab) end)
MarketTab.MouseButton1Click:Connect(function() selectTab(MarketTab) end)

local function applyHover(btn, normalColor, hoverColor)
    btn.MouseEnter:Connect(function()
        TweenService:Create(btn, TweenInfo.new(0.2), {BackgroundColor3 = hoverColor}):Play()
    end)
    btn.MouseLeave:Connect(function()
        TweenService:Create(btn, TweenInfo.new(0.2), {BackgroundColor3 = normalColor}):Play()
    end)
end

applyHover(CloseButton, Colors.Background, Colors.HoverElement)
applyHover(MinimizeButton, Colors.Background, Colors.HoverElement)
applyHover(GetKeyButton, Colors.Background, Colors.HoverElement)
applyHover(LoadButton, Colors.Accent, Color3.fromRGB(100, 140, 255))

GetKeyButton.MouseButton1Click:Connect(function()
    local link = "https://wings.ac/key"
    setclipboard(link)
    StatusLabel.Text = "Link copied to clipboard!"
    StatusLabel.TextColor3 = Colors.Accent
    task.wait(2)
    StatusLabel.Text = "Enter your license key to proceed"
    StatusLabel.TextColor3 = Colors.Text2
end)

local function PerformLogin(key, isAutoLogin)
    if not key or key == "" then
        if not isAutoLogin then
            StatusLabel.Text = "Please enter a key"
            StatusLabel.TextColor3 = Color3.fromRGB(255, 85, 85)
            task.wait(2)
            StatusLabel.Text = "Enter your license key to proceed"
            StatusLabel.TextColor3 = Colors.Text2
        end
        return
    end

    if not currentScript then
        StatusLabel.Text = "Game not supported"
        StatusLabel.TextColor3 = Color3.fromRGB(255, 85, 85)
        return
    end

    if not isAutoLogin then
        StatusLabel.Text = "Verifying license..."
        StatusLabel.TextColor3 = Colors.Text
    end

    local success, result, detail = pcall(function()
        local api = loadstring(game:HttpGet("https://api.luaauth.com/library"))()
        api.script_id = currentScript.uuid
        return api.check_key(key)
    end)

    -- Technical details go to the F9 console only; the window shows short, readable messages.
    local function describe(value, depth)
        if type(value) ~= "table" then return type(value) == "string" and string.format("%q", value) or tostring(value) end
        if depth >= 3 then return "{...}" end
        local parts = {}
        for k, v in pairs(value) do
            parts[#parts + 1] = tostring(k) .. "=" .. describe(v, depth + 1)
            if #parts >= 20 then parts[#parts + 1] = "..." break end
        end
        return "{" .. table.concat(parts, ", ") .. "}"
    end

    local function showError(message)
        if isAutoLogin then
            ShowLoader()
            KeyInput.Text = key
        end
        StatusLabel.Text = message
        StatusLabel.TextColor3 = Color3.fromRGB(255, 85, 85)
        if not isAutoLogin then
            task.wait(3)
            StatusLabel.Text = "Enter your license key to proceed"
            StatusLabel.TextColor3 = Colors.Text2
        end
    end

    if not success then
        warn("[wings]: Key check failed:", tostring(result))
        showError("Couldn't reach the key server. Please try again.")
        return
    end

    if type(result) == "string" then
        local decoded, value = pcall(function() return game:GetService("HttpService"):JSONDecode(result) end)
        if decoded and type(value) == "table" then result = value end
    end

    -- LuaAuth answers { valid = true, user = {...} }; its docs describe { status = "key_valid" }.
    -- Both are read without writing into the library's own table.
    local code
    if type(result) == "table" then
        code = result.status
        if type(code) == "table" then code = code.status or code.code or code.name end
        if type(code) ~= "string" then code = result.code end
        if type(code) ~= "string" then code = result.reason end
        code = type(code) == "string" and code:lower() or nil
        if not code and result.valid == true then code = "key_valid" end
        if not code and type(result.user) == "table" and result.user.blacklist_reason then code = "key_blacklisted" end
    end

    if code == "key_valid" then
        script_key = key
        getgenv().script_key = key
        _G.script_key = key
        rawset(_G, "script_key", key)
        StatusLabel.Text = "Key accepted, starting script..."
        StatusLabel.TextColor3 = Colors.Accent
        local started, launchError = pcall(LaunchScript, key, currentScript)
        if not started then
            warn("[wings]: Script start failed:", tostring(launchError))
            local tampered = tostring(launchError):lower():find("tamper", 1, true)
            ShowLoader()
            StatusLabel.Text = tampered and "Your executor was flagged for tampering. Rejoin and try again."
                or "Your key is valid, but the script didn't start. Rejoin and try again."
            StatusLabel.TextColor3 = Color3.fromRGB(255, 85, 85)
            return
        end
        SaveKey(key)
        wings:Destroy()
        return
    end

    local messages = {
        key_expired = "Your key has expired. Get a new one with \"Get Key\".",
        invalid_fingerprint = "This key is linked to another device. Reset your HWID on wings.ac.",
        invalid_key = "This key doesn't exist. Check it or get a new one.",
        invalid_script_id = "This game isn't set up yet. Please contact support.",
        key_blacklisted = "This key has been blocked. Please contact support.",
    }
    if code and messages[code] then
        warn("[wings]: Key rejected:", code)
        local text = messages[code]
        local user = type(result) == "table" and result.user
        if code == "key_blacklisted" and type(user) == "table" and type(user.blacklist_reason) == "string" then
            text = "This key has been blocked: " .. user.blacklist_reason
        end
        showError(text)
        return
    end

    warn("[wings]: Unexpected key server answer:", describe(result, 0), "detail:", tostring(detail))
    if type(result) == "table" and result.valid == false then
        showError("This key wasn't accepted. Check it or get a new one.")
    else
        showError("Couldn't verify your key right now. Please try again.")
    end
end

local loginInProgress = false
local function AttemptLogin(key, isAutoLogin)
    if loginInProgress then return end
    loginInProgress = true
    local ok = pcall(PerformLogin, key, isAutoLogin)
    loginInProgress = false
    if not ok then
        ShowLoader()
        StatusLabel.Text = "Connection error. Please try again."
        StatusLabel.TextColor3 = Color3.fromRGB(255, 85, 85)
    end
end

LoadButton.MouseButton1Click:Connect(function()
    AttemptLogin(KeyInput.Text, false)
end)

local Loader = {}

function Loader.init(scriptData)
    currentScript = scriptData

    if currentScript and (not currentScript.uuid or currentScript.uuid == "") then
        wings.Parent = coreGui
        StatusLabel.Text = "LuaAuth script is not configured for this game yet"
        return
    end
    if currentScript and currentScript.noKeySystem then
        wings.Parent = coreGui
        local gameName = tostring(currentScript.display or "Script")
        StatusLabel.Text = gameName .. ": Free mode detected. Starting script..."
        StatusLabel.TextColor3 = Colors.Accent
        warn("[wings]: " .. StatusLabel.Text)
        local url = currentScript.ffaLoaderUrl
        if type(url) ~= "string" or not url:match("^https://api%.luaauth%.com/") then
            StatusLabel.Text = "The free script is not configured yet"
            StatusLabel.TextColor3 = Color3.fromRGB(255, 85, 85)
            return
        end
        local ok, err = pcall(function() loadstring(game:HttpGet(url))() end)
        if ok then
            wings:Destroy()
        else
            StatusLabel.Text = gameName .. ": Free script could not be started. Please try again."
            StatusLabel.TextColor3 = Color3.fromRGB(255, 85, 85)
            warn("[wings]: Free script start failed:", tostring(err))
        end
        return
    end

    local savedKey = LoadSavedKey()
    ShowLoader()

    if savedKey and savedKey ~= "" and currentScript then
        StatusLabel.Text = "Saved key found. Verifying..."
        StatusLabel.TextColor3 = Colors.Text
        task.spawn(function()
            AttemptLogin(savedKey, true)
        end)
    else
        if not currentScript then
            StatusLabel.Text = "Game not supported"
            StatusLabel.TextColor3 = Color3.fromRGB(255, 85, 85)
        end
    end
end

return Loader
