--[=[
 d888b  db    db d888888b      .d888b.      db      db    db  .d8b.  
88' Y8b 88    88   `88'        VP  `8D      88      88    88 d8' `8b 
88      88    88    88            odD'      88      88    88 88ooo88 
88  ooo 88    88    88          .88'        88      88    88 88~~~88 
88. ~8~ 88b  d88   .88.        j88.         88booo. 88b  d88 88   88    @uniquadev
 Y888P  ~Y8888P' Y888888P      888888D      Y88888P ~Y8888P' YP   YP  CONVERTER 
]=]
if not isfolder('.novium')then
	makefolder('.novium')
end
if not isfolder('songs')then
	makefolder('songs')
end
if not isfolder('.novium/SavedScripts') then makefolder('.novium/SavedScripts')end
if not isfolder('.novium/volume') then makefolder('.novium/volume')end
if not isfolder('.novium/pitch') then makefolder('.novium/pitch')end
if not isfile('.novium/textsize')then--EDITOR TEXT SIZE
	writefile('.novium/textsize', '14')
end
if not isfile('.novium/blur')then--EDITOR TEXT SIZE
	writefile('.novium/blur', 'true')
end

-- Instances: 263 | Scripts: 6 | Modules: 0 | Tags: 0
-- Rebranded to Novium
-- UI Credits: Shahsy
-- Scripter: see CREDIT_NAME below
-- Usage: Given to Miller to use.

-- Better icons: Footagesus (github.com/Footagesus/Icons), Lucide set.
-- Loads a Lua module that returns real rbxassetid strings; ic() falls back to
-- the built-in asset ids when the loader isn't available.
local IconIds = {}
do
	local ok, IconsV2 = pcall(function()
		return loadstring(game:HttpGetAsync(
			"https://raw.githubusercontent.com/Footagesus/Icons/main/Main-v2.lua"
		))()
	end)
	if ok and IconsV2 and IconsV2.GetIcon then
		IconsV2.SetIconsType("lucide")
		for _, n in ipairs({
			"house", "code", "wrench", "refresh-cw", "arrow-left-right",
			"log-out", "cloud", "play", "copy", "trash-2", "terminal", "save",
			"search", "settings", "info", "folder"
		}) do
			local id = IconsV2.GetIcon(n)
			if not id and n == "code" then id = IconsV2.GetIcon("code-2") end
			if id then IconIds[n] = id end
		end
	end
end
local function ic(name, fallback)
	return IconIds[name] or fallback
end


-- Novium "N" logo. Paste a Creator Store image asset here (e.g. "rbxassetid://123456789")
-- to use a custom logo; left empty, a native bold "N" is drawn instead.
local NOVIUM_LOGO_ID = ""

-- Name shown on the "Scripter" credit card (About tab).
local CREDIT_NAME = "X4V"
local function applyLogo(img)
	if NOVIUM_LOGO_ID ~= "" then
		img.Image = NOVIUM_LOGO_ID
		return
	end
	img.Image = ""
	local t = Instance.new("TextLabel")
	t.Name = "NoviumN"
	t.BackgroundTransparency = 1
	t.Size = UDim2.new(1, 0, 1, 0)
	t.Text = "N"
	t.TextColor3 = Color3.fromRGB(255, 255, 255)
	t.TextScaled = true
	t.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Heavy, Enum.FontStyle.Normal)
	t.ZIndex = img.ZIndex
	t.Parent = img
end

local G2L = {};

-- Fetch external image URLs into executor cache, then assign a Roblox custom asset.
if game.CoreGui:FindFirstChild('Novium')then game.CoreGui.Novium:Destroy()end
if game.CoreGui:FindFirstChild('noviumblur')then game.Lighting.noviumblur:Destroy()end
local o=Color3.new
local p=UDim2.new
-- StarterGui.Novium
G2L["1"] = Instance.new("ScreenGui", game.CoreGui)
G2L["1"]["IgnoreGuiInset"] = true;
G2L["1"]["ScreenInsets"] = Enum.ScreenInsets.DeviceSafeInsets;
G2L["1"]["Name"] = [[Novium]];
G2L["1"]["ZIndexBehavior"] = Enum.ZIndexBehavior.Sibling;
G2L['1'].DisplayOrder=9999

-- StarterGui.Novium.opening
G2L["2"] = Instance.new("LocalScript", G2L["1"]);
G2L["2"]["Name"] = [[opening]];


-- StarterGui.Novium.main
G2L["3"] = Instance.new("CanvasGroup", G2L["1"]);
G2L["3"]["Visible"] = false;
G2L["3"]["ZIndex"] = 999;
G2L["3"]["BorderSizePixel"] = 0;
G2L["3"]["BackgroundColor3"] = Color3.fromRGB(11, 11, 11);
G2L["3"]["AnchorPoint"] = Vector2.new(0.5, 0.5);
G2L["3"]["Size"] = UDim2.new(1, 0, 1, 0);
G2L["3"]["Position"] = UDim2.new(0.5, 0, 0.5, 0);
G2L["3"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["3"]["Name"] = [[main]];
G2L["3"]["BackgroundTransparency"] = 1;


-- StarterGui.Novium.main.side
G2L["4"] = Instance.new("Frame", G2L["3"]);
G2L["4"]["BorderSizePixel"] = 0;
G2L["4"]["BackgroundColor3"] = Color3.fromRGB(16, 16, 20);
G2L["4"]["Size"] = UDim2.new(0.08, 0, 0.58, 0);
G2L["4"]["Position"] = UDim2.new(0.03037, 0, 0.13794, 0);
G2L["4"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["4"]["Name"] = [[side]];
G2L["4"]["BackgroundTransparency"] = 1;


-- StarterGui.Novium.main.side.tabs
G2L["5"] = Instance.new("Frame", G2L["4"]);
G2L["5"]["SizeConstraint"] = Enum.SizeConstraint.RelativeXX;
G2L["5"]["BorderSizePixel"] = 0;
G2L["5"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["5"]["AnchorPoint"] = Vector2.new(0.5, 0.5);
G2L["5"]["Size"] = UDim2.new(0.6, 0, 3, 0);
G2L["5"]["Position"] = UDim2.new(0.5, 0, 0.5, 0);
G2L["5"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["5"]["Name"] = [[tabs]];
G2L["5"]["BackgroundTransparency"] = 1;


-- StarterGui.Novium.main.side.tabs.Tab Animations / Transitions
G2L["6"] = Instance.new("LocalScript", G2L["5"]);
G2L["6"]["Name"] = [[Tab Animations / Transitions]];


-- StarterGui.Novium.main.side.tabs.UIListLayout
G2L["7"] = Instance.new("UIListLayout", G2L["5"]);
G2L["7"]["Padding"] = UDim.new(0.14, 0);
G2L["7"]["VerticalAlignment"] = Enum.VerticalAlignment.Center;
G2L["7"]["SortOrder"] = Enum.SortOrder.LayoutOrder;


-- StarterGui.Novium.main.side.tabs.home
G2L["8"] = Instance.new("TextButton", G2L["5"]);
G2L["8"]["SizeConstraint"] = Enum.SizeConstraint.RelativeXX;
G2L["8"]["BorderSizePixel"] = 0;
G2L["8"]["TextSize"] = 14;
G2L["8"]["TextColor3"] = Color3.fromRGB(0, 0, 0);
G2L["8"]["BackgroundColor3"] = Color3.fromRGB(0, 0, 0);
G2L["8"]["FontFace"] = Font.new([[rbxasset://fonts/families/SourceSansPro.json]], Enum.FontWeight.Regular, Enum.FontStyle.Normal);
G2L["8"]["BackgroundTransparency"] = 1;
G2L["8"]["Size"] = UDim2.new(2.5, 0, 1.15, 0);
G2L["8"]["LayoutOrder"] = 1;
G2L["8"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["8"]["Text"] = [[]];
G2L["8"]["Name"] = [[home]];


-- StarterGui.Novium.main.side.tabs.home.UICorner
G2L["9"] = Instance.new("UICorner", G2L["8"]);
G2L["9"]["CornerRadius"] = UDim.new(0.2, 0);


-- StarterGui.Novium.main.side.tabs.home.ImageLabel
G2L["a"] = Instance.new("ImageLabel", G2L["8"]);
G2L["a"]["SizeConstraint"] = Enum.SizeConstraint.RelativeYY;
G2L["a"]["BorderSizePixel"] = 0;
G2L["a"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["a"]["ImageTransparency"] = 0.2;
G2L["a"]["AnchorPoint"] = Vector2.new(0.5, 0.5);
G2L["a"]["Image"] = ic("house", [[rbxassetid://10723407389]]); -- Lucide home
G2L["a"]["Size"] = UDim2.new(0.7, 0, 0.7, 0);
G2L["a"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["a"]["BackgroundTransparency"] = 1;
G2L["a"]["Position"] = UDim2.new(0.2, 0, 0.5, 0);


-- StarterGui.Novium.main.side.tabs.editor
G2L["b"] = Instance.new("TextButton", G2L["5"]);
G2L["b"]["SizeConstraint"] = Enum.SizeConstraint.RelativeXX;
G2L["b"]["BorderSizePixel"] = 0;
G2L["b"]["TextSize"] = 14;
G2L["b"]["TextColor3"] = Color3.fromRGB(0, 0, 0);
G2L["b"]["BackgroundColor3"] = Color3.fromRGB(0, 0, 0);
G2L["b"]["FontFace"] = Font.new([[rbxasset://fonts/families/SourceSansPro.json]], Enum.FontWeight.Regular, Enum.FontStyle.Normal);
G2L["b"]["BackgroundTransparency"] = 1;
G2L["b"]["Size"] = UDim2.new(2.5, 0, 1.15, 0);
G2L["b"]["LayoutOrder"] = 2;
G2L["b"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["b"]["Text"] = [[]];
G2L["b"]["Name"] = [[editor]];


-- StarterGui.Novium.main.side.tabs.editor.UICorner
G2L["c"] = Instance.new("UICorner", G2L["b"]);
G2L["c"]["CornerRadius"] = UDim.new(0.2, 0);


-- StarterGui.Novium.main.side.tabs.editor.ImageLabel
G2L["d"] = Instance.new("ImageLabel", G2L["b"]);
G2L["d"]["SizeConstraint"] = Enum.SizeConstraint.RelativeYY;
G2L["d"]["BorderSizePixel"] = 0;
G2L["d"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["d"]["ImageTransparency"] = 0.5;
G2L["d"]["AnchorPoint"] = Vector2.new(0.5, 0.5);
G2L["d"]["Image"] = ic("code", [[rbxassetid://10709807111]]); -- Lucide code-2
G2L["d"]["Size"] = UDim2.new(0.7, 0, 0.7, 0);
G2L["d"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["d"]["BackgroundTransparency"] = 1;
G2L["d"]["Position"] = UDim2.new(0.2, 0, 0.5, 0);


-- StarterGui.Novium.main.side.tabs.utils
G2L["e"] = Instance.new("TextButton", G2L["5"]);
G2L["e"]["SizeConstraint"] = Enum.SizeConstraint.RelativeXX;
G2L["e"]["BorderSizePixel"] = 0;
G2L["e"]["TextSize"] = 14;
G2L["e"]["TextColor3"] = Color3.fromRGB(0, 0, 0);
G2L["e"]["BackgroundColor3"] = Color3.fromRGB(0, 0, 0);
G2L["e"]["FontFace"] = Font.new([[rbxasset://fonts/families/SourceSansPro.json]], Enum.FontWeight.Regular, Enum.FontStyle.Normal);
G2L["e"]["BackgroundTransparency"] = 1;
G2L["e"]["Size"] = UDim2.new(2.5, 0, 1.15, 0);
G2L["e"]["LayoutOrder"] = 4;
G2L["e"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["e"]["Text"] = [[]];
G2L["e"]["Name"] = [[utils]];
G2L["e"]["Position"] = UDim2.new(-0.28424, 0, 0.5, 0);


-- StarterGui.Novium.main.side.tabs.utils.UICorner
G2L["f"] = Instance.new("UICorner", G2L["e"]);
G2L["f"]["CornerRadius"] = UDim.new(0.2, 0);


-- StarterGui.Novium.main.side.tabs.utils.ImageLabel
G2L["10"] = Instance.new("ImageLabel", G2L["e"]);
G2L["10"]["SizeConstraint"] = Enum.SizeConstraint.RelativeYY;
G2L["10"]["BorderSizePixel"] = 0;
G2L["10"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["10"]["ImageTransparency"] = 0.5;
G2L["10"]["AnchorPoint"] = Vector2.new(0.5, 0.5);
G2L["10"]["Image"] = ic("wrench", [[rbxassetid://10747383470]]); -- Lucide wrench
G2L["10"]["Size"] = UDim2.new(0.8, 0, 0.8, 0);
G2L["10"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["10"]["BackgroundTransparency"] = 1;
G2L["10"]["Position"] = UDim2.new(0.2, 0, 0.5, 0);


-- StarterGui.Novium.main.windows
G2L["11"] = Instance.new("CanvasGroup", G2L["3"]);
G2L["11"]["BorderSizePixel"] = 0;
G2L["11"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["11"]["Size"] = UDim2.new(0.891, 0, 1, 0);
G2L["11"]["Position"] = UDim2.new(0.10863, 0, 0, 0);
G2L["11"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["11"]["Name"] = [[windows]];
G2L["11"]["BackgroundTransparency"] = 1;


-- StarterGui.Novium.main.windows.pages
G2L["12"] = Instance.new("LocalScript", G2L["11"]);
G2L["12"]["Name"] = [[pages]];


-- StarterGui.Novium.main.windows.home
G2L["13"] = Instance.new("Frame", G2L["11"]);
G2L["13"]["BorderSizePixel"] = 0;
G2L["13"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["13"]["Size"] = UDim2.new(1, 0, 1, 0);
G2L["13"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["13"]["Name"] = [[home]];
G2L["13"]["BackgroundTransparency"] = 1;


-- StarterGui.Novium.main.windows.home.profile
G2L["14"] = Instance.new("CanvasGroup", G2L["13"]);
G2L["14"]["BorderSizePixel"] = 0;
G2L["14"]["BackgroundColor3"] = Color3.fromRGB(16, 16, 20);
G2L["14"]["Size"] = UDim2.new(0.44457, 0, 0.12224, 0);
G2L["14"]["Position"] = UDim2.new(0.04364, 0, 0.03842, 0);
G2L["14"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["14"]["Name"] = [[profile]];
G2L["14"]["BackgroundTransparency"] = 0.8;


-- StarterGui.Novium.main.windows.home.profile.UICorner
G2L["15"] = Instance.new("UICorner", G2L["14"]);
G2L["15"]["CornerRadius"] = UDim.new(0.4, 0);


-- StarterGui.Novium.main.windows.home.profile.avatar
G2L["16"] = Instance.new("ImageLabel", G2L["14"]);
G2L["16"]["SizeConstraint"] = Enum.SizeConstraint.RelativeYY;
G2L["16"]["BorderSizePixel"] = 0;
G2L["16"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["16"]["Size"] = UDim2.new(0.6, 0, 0.6, 0);
G2L["16"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["16"]["BackgroundTransparency"] = 1;
G2L["16"]["Name"] = [[avatar]];
G2L["16"]["Position"] = UDim2.new(0.05, 0, 0.2, 0);


-- StarterGui.Novium.main.windows.home.profile.avatar.UICorner
G2L["17"] = Instance.new("UICorner", G2L["16"]);
G2L["17"]["CornerRadius"] = UDim.new(1, 0);


-- StarterGui.Novium.main.windows.home.profile.avatar.UIStroke
G2L["18"] = Instance.new("UIStroke", G2L["16"]);
G2L["18"]["Transparency"] = 0.5;
G2L["18"]["Color"] = Color3.fromRGB(255, 255, 255);
G2L["18"]["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border;


-- StarterGui.Novium.main.windows.home.profile.avatar.UIStroke.UIGradient
G2L["19"] = Instance.new("UIGradient", G2L["18"]);
G2L["19"]["Transparency"] = NumberSequence.new{NumberSequenceKeypoint.new(0.000, 0.5),NumberSequenceKeypoint.new(1.000, 0.5)};
G2L["19"]["Color"] = ColorSequence.new{ColorSequenceKeypoint.new(0.000, Color3.fromRGB(255, 111, 181)),ColorSequenceKeypoint.new(1.000, Color3.fromRGB(191, 201, 255))};


-- StarterGui.Novium.main.windows.home.profile.playername
G2L["1a"] = Instance.new("TextLabel", G2L["14"]);
G2L["1a"]["TextWrapped"] = true;
G2L["1a"]["BorderSizePixel"] = 0;
G2L["1a"]["TextSize"] = 14;
G2L["1a"]["TextXAlignment"] = Enum.TextXAlignment.Left;
G2L["1a"]["TextTransparency"] = 0.2;
G2L["1a"]["TextScaled"] = true;
G2L["1a"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["1a"]["FontFace"] = Font.new([[rbxasset://fonts/families/GothamSSm.json]], Enum.FontWeight.SemiBold, Enum.FontStyle.Normal);
G2L["1a"]["TextColor3"] = Color3.fromRGB(255, 255, 255);
G2L["1a"]["BackgroundTransparency"] = 1;
G2L["1a"]["AnchorPoint"] = Vector2.new(0.5, 0.5);
G2L["1a"]["Size"] = UDim2.new(0.68753, 0, 0.4, 0);
G2L["1a"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["1a"]["Text"] = [[Player]];
G2L["1a"]["Name"] = [[playername]];
G2L["1a"]["Position"] = UDim2.new(0.51537, 0, 0.60362, 0);


-- StarterGui.Novium.main.windows.home.profile.welcum
G2L["1b"] = Instance.new("TextLabel", G2L["14"]);
G2L["1b"]["TextWrapped"] = true;
G2L["1b"]["BorderSizePixel"] = 0;
G2L["1b"]["TextSize"] = 14;
G2L["1b"]["TextXAlignment"] = Enum.TextXAlignment.Left;
G2L["1b"]["TextTransparency"] = 0.3;
G2L["1b"]["TextScaled"] = true;
G2L["1b"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["1b"]["FontFace"] = Font.new([[rbxasset://fonts/families/GothamSSm.json]], Enum.FontWeight.Medium, Enum.FontStyle.Normal);
G2L["1b"]["TextColor3"] = Color3.fromRGB(255, 255, 255);
G2L["1b"]["BackgroundTransparency"] = 1;
G2L["1b"]["AnchorPoint"] = Vector2.new(0.5, 0.5);
G2L["1b"]["Size"] = UDim2.new(0.54867, 0, 0.2, 0);
G2L["1b"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["1b"]["Text"] = [[Welcome,]];
G2L["1b"]["Name"] = [[welcum]];
G2L["1b"]["Position"] = UDim2.new(0.4457, 0, 0.33772, 0);


-- StarterGui.Novium.main.windows.home.profile.UIGradient
G2L["1c"] = Instance.new("UIGradient", G2L["14"]);
G2L["1c"]["Rotation"] = 53;
G2L["1c"]["Color"] = ColorSequence.new{ColorSequenceKeypoint.new(0.000, Color3.fromRGB(255, 255, 255)),ColorSequenceKeypoint.new(1.000, Color3.fromRGB(130, 130, 130))};


-- StarterGui.Novium.main.windows.home.profile.UIStroke
G2L["1d"] = Instance.new("UIStroke", G2L["14"]);
G2L["1d"]["Transparency"] = 0.8;
G2L["1d"]["Color"] = Color3.fromRGB(255, 255, 255);
G2L["1d"]["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border;
G2L["1d"]["BorderStrokePosition"] = Enum.BorderStrokePosition.Inner;


-- StarterGui.Novium.main.windows.home.profile.UIStroke.UIGradient
G2L["1e"] = Instance.new("UIGradient", G2L["1d"]);
G2L["1e"]["Rotation"] = -106;
G2L["1e"]["Transparency"] = NumberSequence.new{NumberSequenceKeypoint.new(0.000, 0.6),NumberSequenceKeypoint.new(1.000, 0.6)};
G2L["1e"]["Color"] = ColorSequence.new{ColorSequenceKeypoint.new(0.000, Color3.fromRGB(255, 255, 255)),ColorSequenceKeypoint.new(1.000, Color3.fromRGB(87, 87, 87))};


-- StarterGui.Novium.main.windows.home.profile.decor
G2L["1f"] = Instance.new("ImageLabel", G2L["14"]);
G2L["1f"]["BorderSizePixel"] = 0;
G2L["1f"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["1f"]["ImageTransparency"] = 0.93;
G2L["1f"]["AnchorPoint"] = Vector2.new(0.5, 0.5);
G2L["1f"]["Image"] = [[rbxassetid://96722461967569]];
G2L["1f"]["Size"] = UDim2.new(1.05, 0, 1, 0);
G2L["1f"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["1f"]["BackgroundTransparency"] = 1;
G2L["1f"]["Name"] = [[decor]];
G2L["1f"]["Position"] = UDim2.new(0.5, 0, 0.5, 0);


-- StarterGui.Novium.main.windows.home.clog
G2L["20"] = Instance.new("CanvasGroup", G2L["13"]);
G2L["20"]["BorderSizePixel"] = 0;
G2L["20"]["BackgroundColor3"] = Color3.fromRGB(16, 16, 20);
G2L["20"]["Size"] = UDim2.new(0.44457, 0, 0.55752, 0);
G2L["20"]["Position"] = UDim2.new(0.04364, 0, 0.19908, 0);
G2L["20"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["20"]["Name"] = [[clog]];
G2L["20"]["BackgroundTransparency"] = 0.8;


-- StarterGui.Novium.main.windows.home.clog.UICorner
G2L["21"] = Instance.new("UICorner", G2L["20"]);
G2L["21"]["CornerRadius"] = UDim.new(0.08, 0);


-- StarterGui.Novium.main.windows.home.clog.ImageLabel
G2L["22"] = Instance.new("ImageLabel", G2L["20"]);
G2L["22"]["SizeConstraint"] = Enum.SizeConstraint.RelativeXX;
G2L["22"]["BorderSizePixel"] = 0;
G2L["22"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["22"]["ImageTransparency"] = 0.4;
G2L["22"]["Image"] = [[]];
G2L["22"]["ImageTransparency"] = 1;
G2L["22"]["Size"] = UDim2.new(0.06, 0, 0.06, 0);
G2L["22"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["22"]["BackgroundTransparency"] = 1;
G2L["22"]["Position"] = UDim2.new(0.887, 0, 0.07, 0);


-- StarterGui.Novium.main.windows.home.clog.title
G2L["23"] = Instance.new("TextLabel", G2L["20"]);
G2L["23"]["TextWrapped"] = true;
G2L["23"]["BorderSizePixel"] = 0;
G2L["23"]["TextSize"] = 14;
G2L["23"]["TextXAlignment"] = Enum.TextXAlignment.Left;
G2L["23"]["TextTransparency"] = 0.3;
G2L["23"]["TextScaled"] = true;
G2L["23"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["23"]["FontFace"] = Font.new([[rbxasset://fonts/families/GothamSSm.json]], Enum.FontWeight.Bold, Enum.FontStyle.Normal);
G2L["23"]["TextColor3"] = Color3.fromRGB(255, 255, 255);
G2L["23"]["BackgroundTransparency"] = 1;
G2L["23"]["AnchorPoint"] = Vector2.new(0.5, 0.5);
G2L["23"]["Size"] = UDim2.new(0.688, 0, 0.07, 0);
G2L["23"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["23"]["Text"] = [[ChangeLog]];
G2L["23"]["Name"] = [[title]];
G2L["23"]["Position"] = UDim2.new(0.42, 0, 0.101, 0);


-- StarterGui.Novium.main.windows.home.clog.clogs
G2L["24"] = Instance.new("ScrollingFrame", G2L["20"]);
G2L["24"]["Active"] = true;
G2L["24"]["BorderSizePixel"] = 0;
G2L["24"]["CanvasSize"] = UDim2.new(0, 0, 1, 0);
G2L["24"]["Name"] = [[clogs]];
G2L["24"]["ScrollBarImageTransparency"] = 0.7;
G2L["24"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["24"]["VerticalScrollBarPosition"] = Enum.VerticalScrollBarPosition.Left;
G2L["24"]["AutomaticCanvasSize"] = Enum.AutomaticSize.Y;
G2L["24"]["Size"] = UDim2.new(0.87375, 0, 0.79069, 0);
G2L["24"]["Position"] = UDim2.new(0.07576, 0, 0.20673, 0);
G2L["24"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["24"]["ScrollBarThickness"] = 5;
G2L["24"]["BackgroundTransparency"] = 1;


-- StarterGui.Novium.main.windows.home.clog.clogs.announce
G2L["25"] = Instance.new("LocalScript", G2L["24"]);
G2L["25"]["Name"] = [[announce]];


-- StarterGui.Novium.main.windows.home.clog.clogs.UIListLayout
G2L["26"] = Instance.new("UIListLayout", G2L["24"]);
G2L["26"]["HorizontalAlignment"] = Enum.HorizontalAlignment.Right;
G2L["26"]["Padding"] = UDim.new(0.025, 0);


-- StarterGui.Novium.main.windows.home.clog.UIStroke
G2L["27"] = Instance.new("UIStroke", G2L["20"]);
G2L["27"]["Color"] = Color3.fromRGB(255, 255, 255);
G2L["27"]["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border;
G2L["27"]["BorderStrokePosition"] = Enum.BorderStrokePosition.Inner;


-- StarterGui.Novium.main.windows.home.clog.UIStroke.UIGradient
G2L["28"] = Instance.new("UIGradient", G2L["27"]);
G2L["28"]["Rotation"] = -106;
G2L["28"]["Transparency"] = NumberSequence.new{NumberSequenceKeypoint.new(0.000, 0.9),NumberSequenceKeypoint.new(1.000, 0.9)};
G2L["28"]["Color"] = ColorSequence.new{ColorSequenceKeypoint.new(0.000, Color3.fromRGB(255, 255, 255)),ColorSequenceKeypoint.new(1.000, Color3.fromRGB(87, 87, 87))};


-- StarterGui.Novium.main.windows.home.clog.UIGradient
G2L["29"] = Instance.new("UIGradient", G2L["20"]);
G2L["29"]["Rotation"] = 53;
G2L["29"]["Color"] = ColorSequence.new{ColorSequenceKeypoint.new(0.000, Color3.fromRGB(255, 255, 255)),ColorSequenceKeypoint.new(1.000, Color3.fromRGB(130, 130, 130))};


-- StarterGui.Novium.main.windows.home.clog.decor
G2L["2a"] = Instance.new("ImageLabel", G2L["20"]);
G2L["2a"]["ZIndex"] = 0;
G2L["2a"]["BorderSizePixel"] = 0;
G2L["2a"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["2a"]["ImageTransparency"] = 0.93;
G2L["2a"]["AnchorPoint"] = Vector2.new(0.5, 0.5);
G2L["2a"]["Image"] = [[rbxassetid://96722461967569]];
G2L["2a"]["Size"] = UDim2.new(1.05, 0, 1, 0);
G2L["2a"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["2a"]["BackgroundTransparency"] = 1;
G2L["2a"]["Name"] = [[decor]];
G2L["2a"]["Position"] = UDim2.new(0.5, 0, 0.5, 0);


-- StarterGui.Novium.main.windows.home.disc
G2L["2b"] = Instance.new("CanvasGroup", G2L["13"]);
G2L["2b"]["BorderSizePixel"] = 0;
G2L["2b"]["BackgroundColor3"] = Color3.fromRGB(16, 16, 20);
G2L["2b"]["Size"] = UDim2.new(0.44457, 0, 0.16221, 0);
G2L["2b"]["Position"] = UDim2.new(0.04364, 0, 0.80053, 0);
G2L["2b"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["2b"]["Name"] = [[disc]];
G2L["2b"]["BackgroundTransparency"] = 0.8;


-- StarterGui.Novium.main.windows.home.disc.UICorner
G2L["2c"] = Instance.new("UICorner", G2L["2b"]);
G2L["2c"]["CornerRadius"] = UDim.new(0.35, 0);


-- StarterGui.Novium.main.windows.home.disc.ImageLabel
G2L["2d"] = Instance.new("ImageLabel", G2L["2b"]);
G2L["2d"]["SizeConstraint"] = Enum.SizeConstraint.RelativeYY;
G2L["2d"]["BorderSizePixel"] = 0;
G2L["2d"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["2d"]["ImageTransparency"] = 0;
G2L["2d"]["AnchorPoint"] = Vector2.new(0, 0.5);
applyLogo(G2L["2d"])
G2L["2d"]["Size"] = UDim2.new(0.55, 0, 0.55, 0);
G2L["2d"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["2d"]["BackgroundTransparency"] = 1;
G2L["2d"]["Position"] = UDim2.new(0.06, 0, 0.5, 0);
G2L["2d"]["ScaleType"] = Enum.ScaleType.Fit;


-- StarterGui.Novium.main.windows.home.disc.ImageLabel.UIScale
G2L["2e"] = Instance.new("UIScale", G2L["2d"]);
G2L["2e"]["Scale"] = 0.98;


-- StarterGui.Novium.main.windows.home.disc.invite
G2L["2f"] = Instance.new("TextLabel", G2L["2b"]);
G2L["2f"]["TextWrapped"] = true;
G2L["2f"]["BorderSizePixel"] = 0;
G2L["2f"]["TextSize"] = 14;
G2L["2f"]["TextXAlignment"] = Enum.TextXAlignment.Left;
G2L["2f"]["TextTransparency"] = 0.4;
G2L["2f"]["TextScaled"] = true;
G2L["2f"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["2f"]["FontFace"] = Font.new([[rbxasset://fonts/families/GothamSSm.json]], Enum.FontWeight.Heavy, Enum.FontStyle.Normal);
G2L["2f"]["TextColor3"] = Color3.fromRGB(255, 255, 255);
G2L["2f"]["BackgroundTransparency"] = 1;
G2L["2f"]["AnchorPoint"] = Vector2.new(0.5, 0.5);
G2L["2f"]["Size"] = UDim2.new(0.688, 0, 0.285, 0);
G2L["2f"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["2f"]["Text"] = [[.gg/EXrwmjYcU]];
G2L["2f"]["Name"] = [[invite]];
G2L["2f"]["Position"] = UDim2.new(0.55684, 0, 0.60723, 0);


-- StarterGui.Novium.main.windows.home.disc.joinus
G2L["30"] = Instance.new("TextLabel", G2L["2b"]);
G2L["30"]["TextWrapped"] = true;
G2L["30"]["BorderSizePixel"] = 0;
G2L["30"]["TextSize"] = 14;
G2L["30"]["TextXAlignment"] = Enum.TextXAlignment.Left;
G2L["30"]["TextTransparency"] = 0.3;
G2L["30"]["TextScaled"] = true;
G2L["30"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["30"]["FontFace"] = Font.new([[rbxasset://fonts/families/GothamSSm.json]], Enum.FontWeight.Medium, Enum.FontStyle.Normal);
G2L["30"]["TextColor3"] = Color3.fromRGB(255, 255, 255);
G2L["30"]["BackgroundTransparency"] = 1;
G2L["30"]["AnchorPoint"] = Vector2.new(0.5, 0.5);
G2L["30"]["Size"] = UDim2.new(0.688, 0, 0.25, 0);
G2L["30"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["30"]["Text"] = [[Join us!]];
G2L["30"]["Name"] = [[joinus]];
G2L["30"]["Position"] = UDim2.new(0.55684, 0, 0.37919, 0);


-- StarterGui.Novium.main.windows.home.disc.UIGradient
G2L["31"] = Instance.new("UIGradient", G2L["2b"]);
G2L["31"]["Rotation"] = 53;
G2L["31"]["Color"] = ColorSequence.new{ColorSequenceKeypoint.new(0.000, Color3.fromRGB(255, 255, 255)),ColorSequenceKeypoint.new(1.000, Color3.fromRGB(130, 130, 130))};


-- StarterGui.Novium.main.windows.home.disc.UIStroke
G2L["32"] = Instance.new("UIStroke", G2L["2b"]);
G2L["32"]["Transparency"] = 0.5;
G2L["32"]["Color"] = Color3.fromRGB(255, 255, 255);
G2L["32"]["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border;
G2L["32"]["BorderStrokePosition"] = Enum.BorderStrokePosition.Inner;


-- StarterGui.Novium.main.windows.home.disc.UIStroke.UIGradient
G2L["33"] = Instance.new("UIGradient", G2L["32"]);
G2L["33"]["Rotation"] = -106;
G2L["33"]["Transparency"] = NumberSequence.new{NumberSequenceKeypoint.new(0.000, 0.6),NumberSequenceKeypoint.new(1.000, 0.6)};
G2L["33"]["Color"] = ColorSequence.new{ColorSequenceKeypoint.new(0.000, Color3.fromRGB(255, 255, 255)),ColorSequenceKeypoint.new(1.000, Color3.fromRGB(87, 87, 87))};


-- StarterGui.Novium.main.windows.home.disc.decor
G2L["34"] = Instance.new("ImageLabel", G2L["2b"]);
G2L["34"]["BorderSizePixel"] = 0;
G2L["34"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["34"]["ImageTransparency"] = 0.93;
G2L["34"]["AnchorPoint"] = Vector2.new(0.5, 0.5);
G2L["34"]["Image"] = [[rbxassetid://96722461967569]];
G2L["34"]["Size"] = UDim2.new(1.05, 0, 1, 0);
G2L["34"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["34"]["BackgroundTransparency"] = 1;
G2L["34"]["Name"] = [[decor]];
G2L["34"]["Position"] = UDim2.new(0.5, 0, 0.5, 0);


-- StarterGui.Novium.main.windows.home.game
G2L["35"] = Instance.new("CanvasGroup", G2L["13"]);
G2L["35"]["BorderSizePixel"] = 0;
G2L["35"]["BackgroundColor3"] = Color3.fromRGB(16, 16, 20);
G2L["35"]["Size"] = UDim2.new(0.44573, 0, 0.92433, 0);
G2L["35"]["Position"] = UDim2.new(0.51734, 0, 0.03842, 0);
G2L["35"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["35"]["Name"] = [[game]];
G2L["35"]["BackgroundTransparency"] = 0.8;


-- StarterGui.Novium.main.windows.home.game.UICorner
G2L["36"] = Instance.new("UICorner", G2L["35"]);
G2L["36"]["CornerRadius"] = UDim.new(0.06, 0);


-- StarterGui.Novium.main.windows.home.game.title
G2L["37"] = Instance.new("TextLabel", G2L["35"]);
G2L["37"]["TextWrapped"] = true;
G2L["37"]["BorderSizePixel"] = 0;
G2L["37"]["TextSize"] = 14;
G2L["37"]["TextXAlignment"] = Enum.TextXAlignment.Left;
G2L["37"]["TextTransparency"] = 0.3;
G2L["37"]["TextScaled"] = true;
G2L["37"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["37"]["FontFace"] = Font.new([[rbxasset://fonts/families/GothamSSm.json]], Enum.FontWeight.Bold, Enum.FontStyle.Normal);
G2L["37"]["TextColor3"] = Color3.fromRGB(255, 255, 255);
G2L["37"]["BackgroundTransparency"] = 1;
G2L["37"]["AnchorPoint"] = Vector2.new(0.5, 0.5);
G2L["37"]["Size"] = UDim2.new(0.688, 0, 0.044, 0);
G2L["37"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["37"]["Text"] = [[This Game]];
G2L["37"]["Name"] = [[title]];
G2L["37"]["Position"] = UDim2.new(0.43079, 0, 0.06355, 0);


-- StarterGui.Novium.main.windows.home.game.icon
G2L["38"] = Instance.new("ImageLabel", G2L["35"]);
G2L["38"]["BorderSizePixel"] = 0;
G2L["38"]["ScaleType"] = Enum.ScaleType.Crop;
G2L["38"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["38"]["Image"] = [[]];
G2L["38"]["ImageTransparency"] = 0.15;
G2L["38"]["Size"] = UDim2.new(0.72622, 0, 0.28428, 0);
G2L["38"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["38"]["BackgroundTransparency"] = 1;
G2L["38"]["Name"] = [[icon]];
G2L["38"]["Position"] = UDim2.new(0.04858, 0, 0.13225, 0);


-- StarterGui.Novium.main.windows.home.game.icon.UICorner
G2L["39"] = Instance.new("UICorner", G2L["38"]);
G2L["39"]["CornerRadius"] = UDim.new(0.15, 0);


-- StarterGui.Novium.main.windows.home.game.gamename
G2L["3a"] = Instance.new("TextLabel", G2L["35"]);
G2L["3a"]["TextWrapped"] = true;
G2L["3a"]["BorderSizePixel"] = 0;
G2L["3a"]["TextSize"] = 14;
G2L["3a"]["TextXAlignment"] = Enum.TextXAlignment.Left;
G2L["3a"]["TextTransparency"] = 0.15;
G2L["3a"]["TextScaled"] = true;
G2L["3a"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["3a"]["FontFace"] = Font.new([[rbxasset://fonts/families/GothamSSm.json]], Enum.FontWeight.Bold, Enum.FontStyle.Normal);
G2L["3a"]["TextColor3"] = Color3.fromRGB(255, 255, 255);
G2L["3a"]["BackgroundTransparency"] = 1;
G2L["3a"]["AnchorPoint"] = Vector2.new(0.5, 0.5);
G2L["3a"]["Size"] = UDim2.new(0.88802, 0, 0.044, 0);
G2L["3a"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["3a"]["Text"] = [[[EVENT] Lay on femboy's lap]];
G2L["3a"]["Name"] = [[gamename]];
G2L["3a"]["Position"] = UDim2.new(0.49259, 0, 0.45978, 0);


-- StarterGui.Novium.main.windows.home.game.creator
G2L["3b"] = Instance.new("TextLabel", G2L["35"]);
G2L["3b"]["TextWrapped"] = true;
G2L["3b"]["BorderSizePixel"] = 0;
G2L["3b"]["TextSize"] = 14;
G2L["3b"]["TextXAlignment"] = Enum.TextXAlignment.Left;
G2L["3b"]["TextTransparency"] = 0.3;
G2L["3b"]["TextScaled"] = true;
G2L["3b"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["3b"]["FontFace"] = Font.new([[rbxasset://fonts/families/GothamSSm.json]], Enum.FontWeight.SemiBold, Enum.FontStyle.Normal);
G2L["3b"]["TextColor3"] = Color3.fromRGB(255, 255, 255);
G2L["3b"]["BackgroundTransparency"] = 1;
G2L["3b"]["AnchorPoint"] = Vector2.new(0.5, 0.5);
G2L["3b"]["Size"] = UDim2.new(0.888, 0, 0.035, 0);
G2L["3b"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["3b"]["Text"] = [[By Miller]];
G2L["3b"]["Name"] = [[creator]];
G2L["3b"]["Position"] = UDim2.new(0.49259, 0, 0.5089, 0);


-- StarterGui.Novium.main.windows.home.game.rejoin
G2L["3c"] = Instance.new("ImageButton", G2L["35"]);
G2L["3c"]["SizeConstraint"] = Enum.SizeConstraint.RelativeXX;
G2L["3c"]["BorderSizePixel"] = 0;
G2L["3c"]["ImageTransparency"] = 0.5;
G2L["3c"]["BackgroundTransparency"] = 1;
G2L["3c"]["BackgroundColor3"] = Color3.fromRGB(86, 171, 255);
G2L["3c"]["ImageColor3"] = Color3.fromRGB(86, 171, 255);
G2L["3c"]["Image"] = [[rbxassetid://116231615411840]];
G2L["3c"]["Size"] = UDim2.new(0.1, 0, 0.1, 0);
G2L["3c"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["3c"]["Name"] = [[rejoin]];
G2L["3c"]["Position"] = UDim2.new(0.8366, 0, 0.13225, 0);
G2L['3c'].MouseButton1Click:Connect(function()
game:GetService("TeleportService"):Teleport(game.PlaceId, game.Players.LocalPlayer)end)

-- StarterGui.Novium.main.windows.home.game.rejoin.UICorner
G2L["3d"] = Instance.new("UICorner", G2L["3c"]);
G2L["3d"]["CornerRadius"] = UDim.new(1, 0);


-- StarterGui.Novium.main.windows.home.game.rejoin.ImageLabel
G2L["3e"] = Instance.new("ImageLabel", G2L["3c"]);
G2L["3e"]["BorderSizePixel"] = 0;
G2L["3e"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["3e"]["AnchorPoint"] = Vector2.new(0.5, 0.5);
G2L["3e"]["Image"] = ic("refresh-cw", [[rbxassetid://10734933222]]); -- Lucide refresh-cw
G2L["3e"]["Size"] = UDim2.new(0.5, 0, 0.5, 0);
G2L["3e"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["3e"]["BackgroundTransparency"] = 1;
G2L["3e"]["Position"] = UDim2.new(0.5, 0, 0.5, 0);


-- StarterGui.Novium.main.windows.home.game.shop
G2L["3f"] = Instance.new("ImageButton", G2L["35"]);
G2L["3f"]["SizeConstraint"] = Enum.SizeConstraint.RelativeXX;
G2L["3f"]["BorderSizePixel"] = 0;
G2L["3f"]["ImageTransparency"] = 0.4;
G2L["3f"]["BackgroundTransparency"] = 1;
G2L["3f"]["BackgroundColor3"] = Color3.fromRGB(255, 225, 131);
G2L["3f"]["ImageColor3"] = Color3.fromRGB(255, 255, 128);
G2L["3f"]["Image"] = [[rbxassetid://116231615411840]];
G2L["3f"]["Size"] = UDim2.new(0.1, 0, 0.1, 0);
G2L["3f"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["3f"]["Name"] = [[shop]];
G2L["3f"]["Position"] = UDim2.new(0.8366, 0, 0.23806, 0);
G2L['3f'].MouseButton1Click:Connect(function()
	local servers,token={},nil
repeat
	local url="https://games.roblox.com/v1/games/"..game.PlaceId.."/servers/Public?sortOrder=Desc&limit=100&excludeFullGames=true"..(token and "&cursor="..token or "")
	local body=game:GetService("HttpService"):JSONDecode(game:HttpGet(url))
	for _,v in next,body.data or{} do
		if v.playing<v.maxPlayers and v.id~=game.JobId then
			servers[#servers+1]=v.id
		end
	end
	token=body.nextPageCursor
until not token

if #servers>0 then
	game:GetService("TeleportService"):TeleportToPlaceInstance(game.PlaceId,servers[math.random(1,#servers)],game.Players.LocalPlayer)
end
end)

-- StarterGui.Novium.main.windows.home.game.shop.UICorner
G2L["40"] = Instance.new("UICorner", G2L["3f"]);
G2L["40"]["CornerRadius"] = UDim.new(1, 0);


-- StarterGui.Novium.main.windows.home.game.shop.ImageLabel
G2L["41"] = Instance.new("ImageLabel", G2L["3f"]);
G2L["41"]["BorderSizePixel"] = 0;
G2L["41"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["41"]["AnchorPoint"] = Vector2.new(0.5, 0.5);
G2L["41"]["Image"] = ic("arrow-left-right", [[rbxassetid://10709768019]]); -- Lucide arrow-left-right
G2L["41"]["Size"] = UDim2.new(0.5, 0, 0.5, 0);
G2L["41"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["41"]["BackgroundTransparency"] = 1;
G2L["41"]["Position"] = UDim2.new(0.5, 0, 0.5, 0);


-- StarterGui.Novium.main.windows.home.game.leave
G2L["42"] = Instance.new("ImageButton", G2L["35"]);
G2L["42"]["SizeConstraint"] = Enum.SizeConstraint.RelativeXX;
G2L["42"]["BorderSizePixel"] = 0;
G2L["42"]["ImageTransparency"] = 0.5;
G2L["42"]["BackgroundTransparency"] = 1;
G2L["42"]["BackgroundColor3"] = Color3.fromRGB(20, 20, 24);
G2L["42"]["ImageColor3"] = Color3.fromRGB(20, 20, 24);
G2L["42"]["Image"] = [[rbxassetid://116231615411840]];
G2L["42"]["Size"] = UDim2.new(0.1, 0, 0.1, 0);
G2L["42"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["42"]["Name"] = [[leave]];
G2L["42"]["Position"] = UDim2.new(0.8366, 0, 0.34386, 0);
G2L['42'].MouseButton1Click:Connect(function()
	game:Shutdown()
end)

-- StarterGui.Novium.main.windows.home.game.leave.UICorner
G2L["43"] = Instance.new("UICorner", G2L["42"]);
G2L["43"]["CornerRadius"] = UDim.new(1, 0);


-- StarterGui.Novium.main.windows.home.game.leave.ImageLabel
G2L["44"] = Instance.new("ImageLabel", G2L["42"]);
G2L["44"]["BorderSizePixel"] = 0;
G2L["44"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["44"]["AnchorPoint"] = Vector2.new(0.5, 0.5);
G2L["44"]["Image"] = ic("log-out", [[rbxassetid://10723434906]]); -- Lucide log-out
G2L["44"]["Size"] = UDim2.new(0.5, 0, 0.5, 0);
G2L["44"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["44"]["BackgroundTransparency"] = 1;
G2L["44"]["Position"] = UDim2.new(0.5, 0, 0.5, 0);


-- StarterGui.Novium.main.windows.home.game.leave.UIScale
G2L["45"] = Instance.new("UIScale", G2L["42"]);



-- StarterGui.Novium.main.windows.home.game.recscriptstext
G2L["46"] = Instance.new("TextLabel", G2L["35"]);
G2L["46"]["TextWrapped"] = true;
G2L["46"]["BorderSizePixel"] = 0;
G2L["46"]["TextSize"] = 14;
G2L["46"]["TextXAlignment"] = Enum.TextXAlignment.Left;
G2L["46"]["TextTransparency"] = 0.3;
G2L["46"]["TextScaled"] = true;
G2L["46"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["46"]["FontFace"] = Font.new([[rbxasset://fonts/families/GothamSSm.json]], Enum.FontWeight.SemiBold, Enum.FontStyle.Normal);
G2L["46"]["TextColor3"] = Color3.fromRGB(255, 255, 255);
G2L["46"]["BackgroundTransparency"] = 1;
G2L["46"]["AnchorPoint"] = Vector2.new(0.5, 0.5);
G2L["46"]["Size"] = UDim2.new(0.888, 0, 0.035, 0);
G2L["46"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["46"]["Text"] = [[Recommended Scripts]];
G2L["46"]["Name"] = [[recscriptstext]];
G2L["46"]["Position"] = UDim2.new(0.49966, 0, 0.69642, 0);


-- StarterGui.Novium.main.windows.home.game.recscripts
G2L["47"] = Instance.new("ScrollingFrame", G2L["35"]);
G2L["47"]["Active"] = true;
G2L["47"]["BorderSizePixel"] = 0;
G2L["47"]["CanvasSize"] = UDim2.new(0, 2, 0, 0);
G2L["47"]["Name"] = [[recscripts]];
G2L["47"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["47"]["AutomaticCanvasSize"] = Enum.AutomaticSize.X;
G2L["47"]["Size"] = UDim2.new(0.95407, 0, 0.21598, 0);
G2L["47"]["ScrollBarImageColor3"] = Color3.fromRGB(0, 0, 0);
G2L["47"]["Position"] = UDim2.new(0.04593, 0, 0.74003, 0);
G2L["47"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["47"]["ScrollBarThickness"] = 0;
G2L["47"]["BackgroundTransparency"] = 1;


-- StarterGui.Novium.main.windows.home.game.recscripts.UIListLayout
G2L["48"] = Instance.new("UIListLayout", G2L["47"]);
G2L["48"]["Padding"] = UDim.new(0.02, 0);
G2L["48"]["FillDirection"] = Enum.FillDirection.Horizontal;


-- StarterGui.Novium.main.windows.home.game.UIGradient
G2L["49"] = Instance.new("UIGradient", G2L["35"]);
G2L["49"]["Rotation"] = 53;
G2L["49"]["Color"] = ColorSequence.new{ColorSequenceKeypoint.new(0.000, Color3.fromRGB(255, 255, 255)),ColorSequenceKeypoint.new(1.000, Color3.fromRGB(130, 130, 130))};


-- StarterGui.Novium.main.windows.home.game.UIStroke
G2L["4a"] = Instance.new("UIStroke", G2L["35"]);
G2L["4a"]["Transparency"] = 0.5;
G2L["4a"]["Color"] = Color3.fromRGB(255, 255, 255);
G2L["4a"]["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border;
G2L["4a"]["BorderStrokePosition"] = Enum.BorderStrokePosition.Inner;


-- StarterGui.Novium.main.windows.home.game.UIStroke.UIGradient
G2L["4b"] = Instance.new("UIGradient", G2L["4a"]);
G2L["4b"]["Rotation"] = -106;
G2L["4b"]["Transparency"] = NumberSequence.new{NumberSequenceKeypoint.new(0.000, 0.6),NumberSequenceKeypoint.new(1.000, 0.6)};
G2L["4b"]["Color"] = ColorSequence.new{ColorSequenceKeypoint.new(0.000, Color3.fromRGB(255, 255, 255)),ColorSequenceKeypoint.new(1.000, Color3.fromRGB(87, 87, 87))};


-- StarterGui.Novium.main.windows.home.game.decor
G2L["4c"] = Instance.new("ImageLabel", G2L["35"]);
G2L["4c"]["BorderSizePixel"] = 0;
G2L["4c"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["4c"]["ImageTransparency"] = 0.93;
G2L["4c"]["AnchorPoint"] = Vector2.new(0.5, 0.5);
G2L["4c"]["Image"] = [[rbxassetid://96722461967569]];
G2L["4c"]["Size"] = UDim2.new(1.05, 0, 1, 0);
G2L["4c"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["4c"]["BackgroundTransparency"] = 1;
G2L["4c"]["Name"] = [[decor]];
G2L["4c"]["Position"] = UDim2.new(0.5, 0, 0.5, 0);


-- StarterGui.Novium.main.windows.editor
G2L["4d"] = Instance.new("Frame", G2L["11"]);
G2L["4d"]["Visible"] = false;
G2L["4d"]["BorderSizePixel"] = 0;
G2L["4d"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["4d"]["Size"] = UDim2.new(1, 0, 1, 0);
G2L["4d"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["4d"]["Name"] = [[editor]];
G2L["4d"]["BackgroundTransparency"] = 1;


-- StarterGui.Novium.main.windows.editor.saved
G2L["4e"] = Instance.new("CanvasGroup", G2L["4d"]);
G2L["4e"]["BorderSizePixel"] = 0;
G2L["4e"]["BackgroundColor3"] = Color3.fromRGB(16, 16, 20);
G2L["4e"]["Size"] = UDim2.new(0.30163, 0, 0.94221, 0);
G2L["4e"]["Position"] = UDim2.new(0.69837, 0, 0.01393, 0);
G2L["4e"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["4e"]["Name"] = [[saved]];
G2L["4e"]["BackgroundTransparency"] = 0.8;


-- StarterGui.Novium.main.windows.editor.saved.UICorner
G2L["4f"] = Instance.new("UICorner", G2L["4e"]);
G2L["4f"]["CornerRadius"] = UDim.new(0.08, 0);


-- StarterGui.Novium.main.windows.editor.saved.title
G2L["50"] = Instance.new("TextLabel", G2L["4e"]);
G2L["50"]["TextWrapped"] = true;
G2L["50"]["BorderSizePixel"] = 0;
G2L["50"]["TextSize"] = 14;
G2L["50"]["TextXAlignment"] = Enum.TextXAlignment.Left;
G2L["50"]["TextTransparency"] = 0.3;
G2L["50"]["TextScaled"] = true;
G2L["50"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["50"]["FontFace"] = Font.new([[rbxasset://fonts/families/GothamSSm.json]], Enum.FontWeight.Bold, Enum.FontStyle.Normal);
G2L["50"]["TextColor3"] = Color3.fromRGB(255, 255, 255);
G2L["50"]["BackgroundTransparency"] = 1;
G2L["50"]["AnchorPoint"] = Vector2.new(0.5, 0.5);
G2L["50"]["Size"] = UDim2.new(0.688, 0, 0.06183, 0);
G2L["50"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["50"]["Text"] = [[Saved]];
G2L["50"]["Name"] = [[title]];
G2L["50"]["Position"] = UDim2.new(0.43031, 0, 0.07142, 0);


-- StarterGui.Novium.main.windows.editor.saved.savedscripts
G2L["51"] = Instance.new("ScrollingFrame", G2L["4e"]);
G2L["51"]["Active"] = true;
G2L["51"]["BorderSizePixel"] = 0;
G2L["51"]["Name"] = [[savedscripts]];
G2L["51"]["ScrollBarImageTransparency"] = 0.7;
G2L["51"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["51"]["VerticalScrollBarPosition"] = Enum.VerticalScrollBarPosition.Left;
G2L["51"]["Size"] = UDim2.new(0.831, 0, 0.86278, 0);
G2L["51"]["Position"] = UDim2.new(0.07576, 0, 0.13722, 0);
G2L["51"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["51"]["ScrollBarThickness"] = 5;
G2L["51"]["BackgroundTransparency"] = 1;
G2L['51'].VerticalScrollBarPosition=Enum.VerticalScrollBarPosition.Right

-- StarterGui.Novium.main.windows.editor.saved.savedscripts.UIListLayout
G2L["52"] = Instance.new("UIListLayout", G2L["51"]);
G2L["52"]["Padding"] = UDim.new(0.05, 0);


-- StarterGui.Novium.main.windows.editor.saved.cloud
G2L["53"] = Instance.new("TextButton", G2L["4e"]);
G2L["53"]["BorderSizePixel"] = 0;
G2L["53"]["TextTransparency"] = 1;
G2L["53"]["TextSize"] = 14;
G2L["53"]["TextColor3"] = Color3.fromRGB(0, 0, 0);
G2L["53"]["BackgroundColor3"] = Color3.fromRGB(0, 0, 0);
G2L["53"]["FontFace"] = Font.new([[rbxasset://fonts/families/SourceSansPro.json]], Enum.FontWeight.Regular, Enum.FontStyle.Normal);
G2L["53"]["BackgroundTransparency"] = 0.8;
G2L["53"]["Size"] = UDim2.new(0.45054, 0, 0.06551, 0);
G2L["53"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["53"]["Name"] = [[cloud]];
G2L["53"]["Position"] = UDim2.new(0.48113, 0, 0.03824, 0);


-- StarterGui.Novium.main.windows.editor.saved.cloud.UICorner
G2L["54"] = Instance.new("UICorner", G2L["53"]);
G2L["54"]["CornerRadius"] = UDim.new(0.4, 0);


-- StarterGui.Novium.main.windows.editor.saved.cloud.TextLabel
G2L["55"] = Instance.new("TextLabel", G2L["53"]);
G2L["55"]["TextWrapped"] = true;
G2L["55"]["BorderSizePixel"] = 0;
G2L["55"]["TextSize"] = 14;
G2L["55"]["TextTransparency"] = 0.5;
G2L["55"]["TextScaled"] = true;
G2L["55"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["55"]["FontFace"] = Font.new([[rbxasset://fonts/families/Ubuntu.json]], Enum.FontWeight.Medium, Enum.FontStyle.Normal);
G2L["55"]["TextColor3"] = Color3.fromRGB(255, 255, 255);
G2L["55"]["BackgroundTransparency"] = 1;
G2L["55"]["AnchorPoint"] = Vector2.new(0, 0.5);
G2L["55"]["Size"] = UDim2.new(0.703, 0, 0.45, 0);
G2L["55"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["55"]["Text"] = [[Cloud Scripts]];
G2L["55"]["Position"] = UDim2.new(0.21714, 0, 0.5, 0);


-- StarterGui.Novium.main.windows.editor.saved.cloud.ImageLabel
G2L["56"] = Instance.new("ImageLabel", G2L["53"]);
G2L["56"]["SizeConstraint"] = Enum.SizeConstraint.RelativeYY;
G2L["56"]["BorderSizePixel"] = 0;
G2L["56"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["56"]["ImageTransparency"] = 0.8;
G2L["56"]["AnchorPoint"] = Vector2.new(0.5, 0.5);
G2L["56"]["Image"] = ic("cloud", [[rbxassetid://10709806740]]); -- Lucide cloud
G2L["56"]["Size"] = UDim2.new(0.6, 0, 0.6, 0);
G2L["56"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["56"]["BackgroundTransparency"] = 1;
G2L["56"]["Position"] = UDim2.new(0.15, 0, 0.5, 0);


-- StarterGui.Novium.main.windows.editor.saved.UIGradient
G2L["57"] = Instance.new("UIGradient", G2L["4e"]);
G2L["57"]["Rotation"] = 53;
G2L["57"]["Color"] = ColorSequence.new{ColorSequenceKeypoint.new(0.000, Color3.fromRGB(255, 255, 255)),ColorSequenceKeypoint.new(1.000, Color3.fromRGB(130, 130, 130))};


-- StarterGui.Novium.main.windows.editor.saved.UIStroke
G2L["58"] = Instance.new("UIStroke", G2L["4e"]);
G2L["58"]["Transparency"] = 0.5;
G2L["58"]["Color"] = Color3.fromRGB(255, 255, 255);
G2L["58"]["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border;
G2L["58"]["BorderStrokePosition"] = Enum.BorderStrokePosition.Inner;


-- StarterGui.Novium.main.windows.editor.saved.UIStroke.UIGradient
G2L["59"] = Instance.new("UIGradient", G2L["58"]);
G2L["59"]["Rotation"] = -106;
G2L["59"]["Transparency"] = NumberSequence.new{NumberSequenceKeypoint.new(0.000, 0.6),NumberSequenceKeypoint.new(1.000, 0.6)};
G2L["59"]["Color"] = ColorSequence.new{ColorSequenceKeypoint.new(0.000, Color3.fromRGB(255, 255, 255)),ColorSequenceKeypoint.new(1.000, Color3.fromRGB(87, 87, 87))};


-- StarterGui.Novium.main.windows.editor.saved.decor
G2L["5a"] = Instance.new("ImageLabel", G2L["4e"]);
G2L["5a"]["BorderSizePixel"] = 0;
G2L["5a"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["5a"]["ImageTransparency"] = 0.93;
G2L["5a"]["AnchorPoint"] = Vector2.new(0.5, 0.5);
G2L["5a"]["Image"] = [[rbxassetid://96722461967569]];
G2L["5a"]["Size"] = UDim2.new(1.05, 0, 1, 0);
G2L["5a"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["5a"]["BackgroundTransparency"] = 1;
G2L["5a"]["Name"] = [[decor]];
G2L["5a"]["Position"] = UDim2.new(0.5, 0, 0.5, 0);


-- StarterGui.Novium.main.windows.editor.exec
G2L["5b"] = Instance.new("CanvasGroup", G2L["4d"]);
G2L["5b"]["BorderSizePixel"] = 0;
G2L["5b"]["BackgroundColor3"] = Color3.fromRGB(12, 12, 15); -- Monaco dark
G2L["5b"]["Size"] = UDim2.new(0.64437, 0, 0.94221, 0);
G2L["5b"]["Position"] = UDim2.new(0.04211, 0, 0.01393, 0);
G2L["5b"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["5b"]["Name"] = [[exec]];
G2L["5b"]["BackgroundTransparency"] = 0.25;


-- StarterGui.Novium.main.windows.editor.exec.UICorner
G2L["5c"] = Instance.new("UICorner", G2L["5b"]);
G2L["5c"]["CornerRadius"] = UDim.new(0.055, 0);


-- StarterGui.Novium.main.windows.editor.exec.act
G2L["5d"] = Instance.new("CanvasGroup", G2L["5b"]);
G2L["5d"]["ZIndex"] = 3;
G2L["5d"]["BorderSizePixel"] = 0;
G2L["5d"]["BackgroundColor3"] = Color3.fromRGB(0, 0, 0);
G2L["5d"]["Size"] = UDim2.new(0.65421, 0, 0.09583, 0);
G2L["5d"]["Position"] = UDim2.new(0.15125, 0, 0.8445, 0);
G2L["5d"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["5d"]["Name"] = [[act]];
G2L["5d"]["BackgroundTransparency"] = 0.7;


-- StarterGui.Novium.main.windows.editor.exec.act.UICorner
G2L["5e"] = Instance.new("UICorner", G2L["5d"]);
G2L["5e"]["CornerRadius"] = UDim.new(0.4, 0);


-- StarterGui.Novium.main.windows.editor.exec.act.exec
G2L["5f"] = Instance.new("TextButton", G2L["5d"]);
G2L["5f"]["SizeConstraint"] = Enum.SizeConstraint.RelativeYY;
G2L["5f"]["BorderSizePixel"] = 0;
G2L["5f"]["TextTransparency"] = 1;
G2L["5f"]["TextSize"] = 14;
G2L["5f"]["TextColor3"] = Color3.fromRGB(0, 0, 0);
G2L["5f"]["BackgroundColor3"] = Color3.fromRGB(0, 0, 0);
G2L["5f"]["FontFace"] = Font.new([[rbxasset://fonts/families/SourceSansPro.json]], Enum.FontWeight.Regular, Enum.FontStyle.Normal);
G2L["5f"]["ZIndex"] = 9;
G2L["5f"]["BackgroundTransparency"] = 0.7;
G2L["5f"]["Size"] = UDim2.new(2.5, 0, 0.7, 0);
G2L["5f"]["LayoutOrder"] = 9;
G2L["5f"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["5f"]["Name"] = [[exec]];
G2L["5f"]["Position"] = UDim2.new(0.68412, 0, 0.14706, 0);


-- StarterGui.Novium.main.windows.editor.exec.act.exec.UICorner
G2L["60"] = Instance.new("UICorner", G2L["5f"]);
G2L["60"]["CornerRadius"] = UDim.new(0.4, 0);


-- StarterGui.Novium.main.windows.editor.exec.act.exec.ImageLabel
G2L["61"] = Instance.new("ImageLabel", G2L["5f"]);
G2L["61"]["SizeConstraint"] = Enum.SizeConstraint.RelativeYY;
G2L["61"]["BorderSizePixel"] = 0;
G2L["61"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["61"]["ImageTransparency"] = 0.5;
G2L["61"]["AnchorPoint"] = Vector2.new(0.5, 0.5);
G2L["61"]["Image"] = ic("play", [[rbxassetid://10734923549]]); -- Lucide play
G2L["61"]["Size"] = UDim2.new(0.6, 0, 0.6, 0);
G2L["61"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["61"]["BackgroundTransparency"] = 1;
G2L["61"]["Position"] = UDim2.new(0.85, 0, 0.5, 0);


-- StarterGui.Novium.main.windows.editor.exec.act.exec.TextLabel
G2L["62"] = Instance.new("TextLabel", G2L["5f"]);
G2L["62"]["TextWrapped"] = true;
G2L["62"]["BorderSizePixel"] = 0;
G2L["62"]["TextSize"] = 14;
G2L["62"]["TextTransparency"] = 0.5;
G2L["62"]["TextScaled"] = true;
G2L["62"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["62"]["FontFace"] = Font.new([[rbxasset://fonts/families/Ubuntu.json]], Enum.FontWeight.Regular, Enum.FontStyle.Normal);
G2L["62"]["TextColor3"] = Color3.fromRGB(255, 255, 255);
G2L["62"]["BackgroundTransparency"] = 1;
G2L["62"]["AnchorPoint"] = Vector2.new(0, 0.5);
G2L["62"]["Size"] = UDim2.new(0.5, 0, 0.4, 0);
G2L["62"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["62"]["Text"] = [[Execute]];
G2L["62"]["Position"] = UDim2.new(0.07094, 0, 0.45, 0);


-- StarterGui.Novium.main.windows.editor.exec.act.copy
G2L["63"] = Instance.new("TextButton", G2L["5d"]);
G2L["63"]["SizeConstraint"] = Enum.SizeConstraint.RelativeYY;
G2L["63"]["BorderSizePixel"] = 0;
G2L["63"]["TextTransparency"] = 1;
G2L["63"]["TextSize"] = 14;
G2L["63"]["TextColor3"] = Color3.fromRGB(0, 0, 0);
G2L["63"]["BackgroundColor3"] = Color3.fromRGB(0, 0, 0);
G2L["63"]["FontFace"] = Font.new([[rbxasset://fonts/families/SourceSansPro.json]], Enum.FontWeight.Regular, Enum.FontStyle.Normal);
G2L["63"]["BackgroundTransparency"] = 0.8;
G2L["63"]["Size"] = UDim2.new(0.7, 0, 0.7, 0);
G2L["63"]["LayoutOrder"] = 7;
G2L["63"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["63"]["Name"] = [[copy]];
G2L["63"]["Position"] = UDim2.new(0.58322, 0, 0.14706, 0);


-- StarterGui.Novium.main.windows.editor.exec.act.copy.UICorner
G2L["64"] = Instance.new("UICorner", G2L["63"]);
G2L["64"]["CornerRadius"] = UDim.new(0.4, 0);


-- StarterGui.Novium.main.windows.editor.exec.act.copy.ImageLabel
G2L["65"] = Instance.new("ImageLabel", G2L["63"]);
G2L["65"]["BorderSizePixel"] = 0;
G2L["65"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["65"]["ImageTransparency"] = 0.5;
G2L["65"]["AnchorPoint"] = Vector2.new(0.5, 0.5);
G2L["65"]["Image"] = ic("copy", [[rbxassetid://10709812159]]); -- Lucide copy
G2L["65"]["Size"] = UDim2.new(0.5, 0, 0.5, 0);
G2L["65"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["65"]["BackgroundTransparency"] = 1;
G2L["65"]["Position"] = UDim2.new(0.5, 0, 0.5, 0);


-- StarterGui.Novium.main.windows.editor.exec.act.clear
G2L["66"] = Instance.new("TextButton", G2L["5d"]);
G2L["66"]["SizeConstraint"] = Enum.SizeConstraint.RelativeYY;
G2L["66"]["BorderSizePixel"] = 0;
G2L["66"]["TextTransparency"] = 1;
G2L["66"]["TextSize"] = 14;
G2L["66"]["TextColor3"] = Color3.fromRGB(0, 0, 0);
G2L["66"]["BackgroundColor3"] = Color3.fromRGB(0, 0, 0);
G2L["66"]["FontFace"] = Font.new([[rbxasset://fonts/families/SourceSansPro.json]], Enum.FontWeight.Regular, Enum.FontStyle.Normal);
G2L["66"]["BackgroundTransparency"] = 0.8;
G2L["66"]["Size"] = UDim2.new(0.7, 0, 0.7, 0);
G2L["66"]["LayoutOrder"] = 6;
G2L["66"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["66"]["Name"] = [[clear]];
G2L["66"]["Position"] = UDim2.new(0.48386, 0, 0.14706, 0);


-- StarterGui.Novium.main.windows.editor.exec.act.clear.UICorner
G2L["67"] = Instance.new("UICorner", G2L["66"]);
G2L["67"]["CornerRadius"] = UDim.new(0.4, 0);


-- StarterGui.Novium.main.windows.editor.exec.act.clear.ImageLabel
G2L["68"] = Instance.new("ImageLabel", G2L["66"]);
G2L["68"]["BorderSizePixel"] = 0;
G2L["68"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["68"]["ImageTransparency"] = 0.5;
G2L["68"]["AnchorPoint"] = Vector2.new(0.5, 0.5);
G2L["68"]["Image"] = ic("trash-2", [[rbxassetid://10747362241]]); -- Lucide trash-2
G2L["68"]["Size"] = UDim2.new(0.5, 0, 0.5, 0);
G2L["68"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["68"]["BackgroundTransparency"] = 1;
G2L["68"]["Position"] = UDim2.new(0.5, 0, 0.5, 0);


-- StarterGui.Novium.main.windows.editor.exec.act.console
G2L["69"] = Instance.new("TextButton", G2L["5d"]);
G2L["69"]["SizeConstraint"] = Enum.SizeConstraint.RelativeYY;
G2L["69"]["BorderSizePixel"] = 0;
G2L["69"]["TextTransparency"] = 1;
G2L["69"]["TextSize"] = 14;
G2L["69"]["TextColor3"] = Color3.fromRGB(0, 0, 0);
G2L["69"]["BackgroundColor3"] = Color3.fromRGB(0, 0, 0);
G2L["69"]["FontFace"] = Font.new([[rbxasset://fonts/families/SourceSansPro.json]], Enum.FontWeight.Regular, Enum.FontStyle.Normal);
G2L["69"]["BackgroundTransparency"] = 0.8;
G2L["69"]["Size"] = UDim2.new(0.7, 0, 0.7, 0);
G2L["69"]["LayoutOrder"] = 4;
G2L["69"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["69"]["Name"] = [[console]];
G2L["69"]["Position"] = UDim2.new(0.12168, 0, 0.14706, 0);


-- StarterGui.Novium.main.windows.editor.exec.act.console.UICorner
G2L["6a"] = Instance.new("UICorner", G2L["69"]);
G2L["6a"]["CornerRadius"] = UDim.new(0.4, 0);


-- StarterGui.Novium.main.windows.editor.exec.act.console.ImageLabel
G2L["6b"] = Instance.new("ImageLabel", G2L["69"]);
G2L["6b"]["BorderSizePixel"] = 0;
G2L["6b"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["6b"]["ImageTransparency"] = 0.5;
G2L["6b"]["AnchorPoint"] = Vector2.new(0.5, 0.5);
G2L["6b"]["Image"] = ic("terminal", [[rbxassetid://10734982144]]); -- Lucide terminal
G2L["6b"]["Size"] = UDim2.new(0.5, 0, 0.5, 0);
G2L["6b"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["6b"]["BackgroundTransparency"] = 1;
G2L["6b"]["Position"] = UDim2.new(0.5, 0, 0.5, 0);


-- StarterGui.Novium.main.windows.editor.exec.act.save
G2L["6c"] = Instance.new("TextButton", G2L["5d"]);
G2L["6c"]["SizeConstraint"] = Enum.SizeConstraint.RelativeYY;
G2L["6c"]["BorderSizePixel"] = 0;
G2L["6c"]["TextTransparency"] = 1;
G2L["6c"]["TextSize"] = 14;
G2L["6c"]["TextColor3"] = Color3.fromRGB(0, 0, 0);
G2L["6c"]["BackgroundColor3"] = Color3.fromRGB(0, 0, 0);
G2L["6c"]["FontFace"] = Font.new([[rbxasset://fonts/families/SourceSansPro.json]], Enum.FontWeight.Regular, Enum.FontStyle.Normal);
G2L["6c"]["BackgroundTransparency"] = 0.8;
G2L["6c"]["Size"] = UDim2.new(0.7, 0, 0.7, 0);
G2L["6c"]["LayoutOrder"] = 3;
G2L["6c"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["6c"]["Name"] = [[save]];
G2L["6c"]["Position"] = UDim2.new(0.01912, 0, 0.14706, 0);


-- StarterGui.Novium.main.windows.editor.exec.act.save.UICorner
G2L["6d"] = Instance.new("UICorner", G2L["6c"]);
G2L["6d"]["CornerRadius"] = UDim.new(0.4, 0);


-- StarterGui.Novium.main.windows.editor.exec.act.save.ImageLabel
G2L["6e"] = Instance.new("ImageLabel", G2L["6c"]);
G2L["6e"]["BorderSizePixel"] = 0;
G2L["6e"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["6e"]["ImageTransparency"] = 0.5;
G2L["6e"]["AnchorPoint"] = Vector2.new(0.5, 0.5);
G2L["6e"]["Image"] = ic("save", [[rbxassetid://10734941499]]); -- Lucide save
G2L["6e"]["Size"] = UDim2.new(0.5, 0, 0.5, 0);
G2L["6e"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["6e"]["BackgroundTransparency"] = 1;
G2L["6e"]["Position"] = UDim2.new(0.5, 0, 0.5, 0);


-- StarterGui.Novium.main.windows.editor.exec.act.Frame
G2L["6f"] = Instance.new("Frame", G2L["5d"]);
G2L["6f"]["SizeConstraint"] = Enum.SizeConstraint.RelativeYY;
G2L["6f"]["BorderSizePixel"] = 0;
G2L["6f"]["BackgroundColor3"] = Color3.fromRGB(0, 0, 0);
G2L["6f"]["Size"] = UDim2.new(0.05, 0, 0.6, 0);
G2L["6f"]["Position"] = UDim2.new(0.673, 0, 0.2, 0);
G2L["6f"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["6f"]["LayoutOrder"] = 8;
G2L["6f"]["BackgroundTransparency"] = 0.9;


-- StarterGui.Novium.main.windows.editor.exec.act.Frame.UICorner
G2L["70"] = Instance.new("UICorner", G2L["6f"]);
G2L["70"]["CornerRadius"] = UDim.new(1, 0);


-- StarterGui.Novium.main.windows.editor.exec.act.TextLabel
G2L["71"] = Instance.new("TextLabel", G2L["5d"]);
G2L["71"]["TextWrapped"] = true;
G2L["71"]["BorderSizePixel"] = 0;
G2L["71"]["TextSize"] = 14;
G2L["71"]["TextXAlignment"] = Enum.TextXAlignment.Left;
G2L["71"]["TextTransparency"] = 0.95;
G2L["71"]["TextScaled"] = true;
G2L["71"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["71"]["FontFace"] = Font.new([[rbxasset://fonts/families/Merriweather.json]], Enum.FontWeight.Heavy, Enum.FontStyle.Normal);
G2L["71"]["TextColor3"] = Color3.fromRGB(255, 255, 255);
G2L["71"]["BackgroundTransparency"] = 1;
G2L["71"]["AnchorPoint"] = Vector2.new(0, 0.5);
G2L["71"]["Size"] = UDim2.new(0.253, 0, 0.25, 0);
G2L["71"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["71"]["Text"] = [[Novium]];
G2L["71"]["LayoutOrder"] = 5;
G2L["71"]["Position"] = UDim2.new(0.21981, 0, 0.5, 0);


-- StarterGui.Novium.main.windows.editor.exec.act.UIScale
G2L["72"] = Instance.new("UIScale", G2L["5d"]);
G2L["72"]["Scale"] = 1.06;


-- StarterGui.Novium.main.windows.editor.exec.act.UIListLayout
G2L["73"] = Instance.new("UIListLayout", G2L["5d"]);
G2L["73"]["HorizontalAlignment"] = Enum.HorizontalAlignment.Center;
G2L["73"]["Padding"] = UDim.new(0.01, 0);
G2L["73"]["VerticalAlignment"] = Enum.VerticalAlignment.Center;
G2L["73"]["SortOrder"] = Enum.SortOrder.LayoutOrder;
G2L["73"]["FillDirection"] = Enum.FillDirection.Horizontal;


-- StarterGui.Novium.main.windows.editor.exec.codeScroll
-- ===== Novium editor: header bar, pinned gutter, syntax highlighting, auto-indent, status bar =====
local editorTextSize = tonumber((pcall(readfile, '.novium/textsize') and readfile('.novium/textsize')) or 14) or 14
local EDITOR_FONT = Font.new("rbxasset://fonts/families/Inconsolata.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
local UI_FONT_BOLD = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)

-- Header: title (left) + live status (right)
local edTitle = Instance.new("TextLabel", G2L["5b"])
edTitle.Name = "editorTitle"
edTitle.BackgroundTransparency = 1
edTitle.Position = UDim2.new(0.03, 0, 0.03, 0)
edTitle.Size = UDim2.new(0.3, 0, 0.06, 0)
edTitle.Text = "Editor"
edTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
edTitle.TextTransparency = 0.25
edTitle.TextScaled = true
edTitle.TextXAlignment = Enum.TextXAlignment.Left
edTitle.FontFace = UI_FONT_BOLD

local edStatus = Instance.new("TextLabel", G2L["5b"])
edStatus.Name = "editorStatus"
edStatus.BackgroundTransparency = 1
edStatus.Position = UDim2.new(0.4, 0, 0.037, 0)
edStatus.Size = UDim2.new(0.57, 0, 0.045, 0)
edStatus.Text = "Ln 1, Col 1"
edStatus.TextColor3 = Color3.fromRGB(255, 255, 255)
edStatus.TextTransparency = 0.5
edStatus.TextScaled = true
edStatus.TextXAlignment = Enum.TextXAlignment.Right
edStatus.FontFace = EDITOR_FONT

-- Line number gutter (pinned: does not scroll sideways)
local gutter = Instance.new("Frame", G2L["5b"])
gutter.Name = "gutter"
gutter.BackgroundColor3 = Color3.fromRGB(18, 18, 22)
gutter.BackgroundTransparency = 0.3
gutter.BorderSizePixel = 0
gutter.Position = UDim2.new(0.025, 0, 0.12, 0)
gutter.Size = UDim2.new(0, 40, 0.70, 0)
gutter.ClipsDescendants = true
Instance.new("UICorner", gutter).CornerRadius = UDim.new(0, 8)

local codeScroll = Instance.new("ScrollingFrame", G2L["5b"])
codeScroll.Name = "codeScroll"
codeScroll.BackgroundColor3 = Color3.fromRGB(12, 12, 15)
codeScroll.BackgroundTransparency = 0.15
codeScroll.BorderSizePixel = 0
codeScroll.Size = UDim2.new(0.95, -42, 0.70, 0)
codeScroll.Position = UDim2.new(0.025, 42, 0.12, 0)
codeScroll.ScrollBarThickness = 4
codeScroll.ScrollBarImageColor3 = Color3.fromRGB(120, 120, 120)
codeScroll.ScrollingDirection = Enum.ScrollingDirection.XY
codeScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
codeScroll.AutomaticCanvasSize = Enum.AutomaticSize.XY
Instance.new("UICorner", codeScroll).CornerRadius = UDim.new(0, 8)

local lineNums = Instance.new("TextLabel", gutter)
lineNums.Name = "lineNumbers"
lineNums.BackgroundTransparency = 1
lineNums.BorderSizePixel = 0
lineNums.Size = UDim2.new(1, 0, 0, 200)
lineNums.Position = UDim2.new(0, 0, 0, 6)
lineNums.TextColor3 = Color3.fromRGB(100, 100, 110)
lineNums.TextXAlignment = Enum.TextXAlignment.Right
lineNums.TextYAlignment = Enum.TextYAlignment.Top
lineNums.FontFace = EDITOR_FONT
lineNums.TextSize = editorTextSize
lineNums.Text = "1"
lineNums.TextWrapped = false
lineNums.RichText = false
do
	local pad = Instance.new("UIPadding", lineNums)
	pad.PaddingRight = UDim.new(0, 7)
end
codeScroll:GetPropertyChangedSignal("CanvasPosition"):Connect(function()
	lineNums.Position = UDim2.new(0, 0, 0, 6 - codeScroll.CanvasPosition.Y)
end)

-- Syntax highlight layer (sits behind the transparent TextBox)
local hl = Instance.new("TextLabel", codeScroll)
hl.Name = "highlight"
hl.BackgroundTransparency = 1
hl.BorderSizePixel = 0
hl.Active = false
hl.ZIndex = 1
hl.Position = UDim2.new(0, 8, 0, 6)
hl.Size = UDim2.new(1, -16, 0, 200)
hl.AutomaticSize = Enum.AutomaticSize.XY
hl.TextXAlignment = Enum.TextXAlignment.Left
hl.TextYAlignment = Enum.TextYAlignment.Top
hl.TextColor3 = Color3.fromRGB(212, 212, 212)
hl.FontFace = EDITOR_FONT
hl.TextSize = editorTextSize
hl.TextWrapped = false
hl.RichText = true
hl.Text = ""

-- Code TextBox
G2L["74"] = Instance.new("TextBox", codeScroll);
G2L["74"]["CursorPosition"] = -1;
G2L["74"]["Name"] = [[code]];
G2L["74"]["TextXAlignment"] = Enum.TextXAlignment.Left;
G2L["74"]["PlaceholderColor3"] = Color3.fromRGB(120, 120, 120);
G2L["74"]["BorderSizePixel"] = 0;
G2L["74"]["TextSize"] = editorTextSize
G2L["74"]["TextColor3"] = Color3.fromRGB(212, 212, 212);
G2L["74"]["TextYAlignment"] = Enum.TextYAlignment.Top;
G2L["74"]["BackgroundColor3"] = Color3.fromRGB(12, 12, 15);
G2L["74"]["FontFace"] = EDITOR_FONT;
G2L["74"]["PlaceholderText"] = [[-- Write your Lua code here...]];
G2L["74"]["Size"] = UDim2.new(1, -16, 0, 200);
G2L["74"]["Position"] = UDim2.new(0, 8, 0, 6);
G2L["74"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["74"]["Text"] = [[]];
G2L["74"]["BackgroundTransparency"] = 1;
G2L["74"]["ZIndex"] = 2;
G2L['74'].MultiLine = true
G2L['74'].ClearTextOnFocus = false
G2L['74'].TextWrapped = false
G2L['74'].RichText = false
G2L['74'].AutomaticSize = Enum.AutomaticSize.XY

local codeBox = G2L["74"]

-- Highlighter ------------------------------------------------------------
local COL = {
	kw = "#C586C0", str = "#CE9178", num = "#B5CEA8",
	com = "#6A9955", fn = "#DCDCAA", bi = "#4EC9B0",
}
local KW, BI = {}, {}
for w in ("and break do else elseif end false for function if in local nil not or repeat return then true until while continue"):gmatch("%a+") do KW[w] = true end
for w in ("game workspace script print warn error pcall xpcall loadstring require task wait spawn delay tick os string table math Instance Vector2 Vector3 CFrame Color3 UDim UDim2 Enum Rect Ray BrickColor TweenInfo NumberSequence ColorSequence ipairs pairs next type typeof tostring tonumber setmetatable getmetatable select unpack rawget rawset rawequal assert getgenv getrenv getfenv setfenv shared _G _VERSION self"):gmatch("[%w_]+") do BI[w] = true end

local function esc(s)
	return (s:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;"):gsub('"', "&quot;"):gsub("'", "&apos;"))
end
local function paint(s, c)
	return '<font color="' .. c .. '">' .. esc(s) .. '</font>'
end

local function highlight(src)
	local out, n, i, len = {}, 0, 1, #src
	local lastSig = ""
	local function push(t) n = n + 1; out[n] = t end
	while i <= len do
		local c = src:sub(i, i)
		if c == "-" and src:sub(i + 1, i + 1) == "-" then
			local eq = src:match("^%-%-%[(=*)%[", i)
			local j
			if eq then
				local _, e = src:find("]" .. eq .. "]", i, true)
				j = e or len
			else
				j = (src:find("\n", i, true) or (len + 1)) - 1
			end
			push(paint(src:sub(i, j), COL.com)); i = j + 1; lastSig = "a"
		elseif c == '"' or c == "'" then
			local j = i + 1
			while j <= len do
				local d = src:sub(j, j)
				if d == "\\" then j = j + 2
				elseif d == c then break
				elseif d == "\n" then j = j - 1; break
				else j = j + 1 end
			end
			if j > len then j = len end
			push(paint(src:sub(i, j), COL.str)); i = j + 1; lastSig = "a"
		elseif c == "[" and src:match("^%[=*%[", i) then
			local eq = src:match("^%[(=*)%[", i)
			local _, e = src:find("]" .. eq .. "]", i, true)
			local j = e or len
			push(paint(src:sub(i, j), COL.str)); i = j + 1; lastSig = "a"
		elseif c:match("%d") or (c == "." and src:match("^%.%d", i)) then
			local num = src:match("^0[xX]%x+", i) or src:match("^%d+%.?%d*[eE][%+%-]?%d+", i) or src:match("^%d+%.?%d*", i) or src:match("^%.%d+", i)
			push(paint(num, COL.num)); i = i + #num; lastSig = "a"
		elseif c:match("[%a_]") then
			local word = src:match("^[%a_][%w_]*", i)
			local nxt = src:match("^%s*(.)", i + #word)
			if KW[word] and lastSig ~= "." and lastSig ~= ":" then
				push(paint(word, COL.kw))
			elseif lastSig == "." or lastSig == ":" then
				push(nxt == "(" and paint(word, COL.fn) or esc(word))
			elseif BI[word] then
				push(paint(word, COL.bi))
			elseif nxt == "(" then
				push(paint(word, COL.fn))
			else
				push(esc(word))
			end
			i = i + #word; lastSig = "a"
		else
			push(esc(c))
			if not c:match("%s") then lastSig = c end
			i = i + 1
		end
	end
	return table.concat(out)
end

-- Sync everything with the text -------------------------------------------
local ignoreEdit = false
local lastText = ""

local function updateStatus()
	local text = codeBox.Text
	local cp = codeBox.CursorPosition
	if cp < 1 or cp > #text + 1 then cp = #text + 1 end
	local before = text:sub(1, cp - 1)
	local ln = select(2, before:gsub("\n", "")) + 1
	local lastNl = before:match(".*()\n") or 0
	local col = #before - lastNl + 1
	local lines = select(2, text:gsub("\n", "")) + 1
	edStatus.Text = ("Ln %d, Col %d  |  %d lines  |  %d chars"):format(ln, col, lines, #text)
end

local function refreshEditor()
	if ignoreEdit then return end
	local text = codeBox.Text
	local cp = codeBox.CursorPosition

	-- tabs -> 4 spaces (keeps highlight layer aligned)
	if text:find("\t", 1, true) then
		local before = text:sub(1, math.max(cp - 1, 0))
		local tabsBefore = select(2, before:gsub("\t", ""))
		ignoreEdit = true
		codeBox.Text = (text:gsub("\t", "    "))
		if cp > 0 then codeBox.CursorPosition = cp + tabsBefore * 3 end
		ignoreEdit = false
		text = codeBox.Text
		cp = codeBox.CursorPosition
	-- auto-indent: one char added and it is a newline
	elseif #text == #lastText + 1 and cp > 1 and text:sub(cp - 1, cp - 1) == "\n" then
		local upto = text:sub(1, cp - 2)
		local prevLine = upto:match("([^\n]*)$") or ""
		local indent = prevLine:match("^ *") or ""
		local opener = prevLine:match("%f[%w_]then%s*$") or prevLine:match("%f[%w_]do%s*$")
			or prevLine:match("%f[%w_]else%s*$") or prevLine:match("%f[%w_]repeat%s*$")
			or prevLine:match("function%s*[%w_%.:]*%b()%s*$") or prevLine:match("[{%(]%s*$")
		local extra = opener and "    " or ""
		if indent ~= "" or extra ~= "" then
			ignoreEdit = true
			codeBox.Text = text:sub(1, cp - 1) .. indent .. extra .. text:sub(cp)
			codeBox.CursorPosition = cp + #indent + #extra
			ignoreEdit = false
			text = codeBox.Text
		end
	end
	lastText = text

	-- line numbers + sizes
	local count = select(2, text:gsub("\n", "")) + 1
	local lines = table.create(count)
	for i = 1, count do lines[i] = tostring(i) end
	lineNums.Text = table.concat(lines, "\n")
	local ts = codeBox.TextSize or 14
	local h = math.max(count * (ts + 4) + 20, codeScroll.AbsoluteSize.Y)
	lineNums.Size = UDim2.new(1, 0, 0, h)
	codeBox.Size = UDim2.new(1, -16, 0, h)
	hl.Size = UDim2.new(1, -16, 0, h)

	-- highlight (skipped for very large scripts to stay smooth)
	local okHL = false
	if #text <= 25000 then
		okHL = pcall(function() hl.Text = highlight(text) end)
	end
	if okHL then
		codeBox.TextTransparency = 1
	else
		hl.Text = ""
		codeBox.TextTransparency = 0
	end
	updateStatus()
end

codeBox:GetPropertyChangedSignal("Text"):Connect(refreshEditor)
codeBox:GetPropertyChangedSignal("CursorPosition"):Connect(updateStatus)
codeBox:GetPropertyChangedSignal("TextSize"):Connect(function()
	lineNums.TextSize = codeBox.TextSize
	hl.TextSize = codeBox.TextSize
	refreshEditor()
end)
task.defer(refreshEditor)

-- StarterGui.Novium.main.windows.editor.exec.UIGradient
G2L["75"] = Instance.new("UIGradient", G2L["5b"]);
G2L["75"]["Rotation"] = 53;
G2L["75"]["Color"] = ColorSequence.new{ColorSequenceKeypoint.new(0.000, Color3.fromRGB(255, 255, 255)),ColorSequenceKeypoint.new(1.000, Color3.fromRGB(130, 130, 130))};
G2L['5f'].MouseButton1Click:Connect(function()
	local src = G2L['74'].Text or ""
	-- fix smart quotes (mobile keyboards) and invisible chars
	src = src:gsub("\226\128\156", '"'):gsub("\226\128\157", '"'):gsub("\226\128\152", "'"):gsub("\226\128\153", "'"):gsub("\194\160", " "):gsub("\226\128\139", "")
	if src:match("^%s*$") then return end
	local fn, err = loadstring(src)
	if not fn then
		warn("[Novium] Syntax error: " .. tostring(err))
		return
	end
	local ok, rerr = pcall(fn)
	if not ok then
		warn("[Novium] Runtime error: " .. tostring(rerr))
	end
end)
G2L['69'].MouseButton1Click:Connect(function()
	game:GetService('StarterGui'):SetCore("DevConsoleVisible", true)
end)




-- StarterGui.Novium.main.windows.editor.exec.UIStroke
G2L["76"] = Instance.new("UIStroke", G2L["5b"]);
G2L["76"]["Transparency"] = 0.5;
G2L["76"]["Color"] = Color3.fromRGB(255, 255, 255);
G2L["76"]["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border;
G2L["76"]["BorderStrokePosition"] = Enum.BorderStrokePosition.Inner;


-- StarterGui.Novium.main.windows.editor.exec.UIStroke.UIGradient
G2L["77"] = Instance.new("UIGradient", G2L["76"]);
G2L["77"]["Rotation"] = -106;
G2L["77"]["Transparency"] = NumberSequence.new{NumberSequenceKeypoint.new(0.000, 0.6),NumberSequenceKeypoint.new(1.000, 0.6)};
G2L["77"]["Color"] = ColorSequence.new{ColorSequenceKeypoint.new(0.000, Color3.fromRGB(255, 255, 255)),ColorSequenceKeypoint.new(1.000, Color3.fromRGB(87, 87, 87))};


-- StarterGui.Novium.main.windows.editor.exec.decor
G2L["78"] = Instance.new("ImageLabel", G2L["5b"]);
G2L["78"]["BorderSizePixel"] = 0;
G2L["78"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["78"]["ImageTransparency"] = 0.93;
G2L["78"]["AnchorPoint"] = Vector2.new(0.5, 0.5);
G2L["78"]["Image"] = [[rbxassetid://96722461967569]];
G2L["78"]["Size"] = UDim2.new(1.05, 0, 1, 0);
G2L["78"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["78"]["BackgroundTransparency"] = 1;
G2L["78"]["Name"] = [[decor]];
G2L["78"]["Position"] = UDim2.new(0.5, 0, 0.5, 0);


-- StarterGui.Novium.main.windows.editor.cloud
G2L["79"] = Instance.new("CanvasGroup", G2L["4d"]);
G2L["79"]["BorderSizePixel"] = 0;
G2L["79"]["BackgroundColor3"] = Color3.fromRGB(16, 16, 20);
G2L["79"]["Size"] = UDim2.new(0.30163, 0, 0.94221, 0);
G2L["79"]["Position"] = UDim2.new(1, 0, 0.014, 0);
G2L["79"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["79"]["Name"] = [[cloud]];
G2L["79"]["BackgroundTransparency"] = 0.8;


-- StarterGui.Novium.main.windows.editor.cloud.UICorner
G2L["7a"] = Instance.new("UICorner", G2L["79"]);
G2L["7a"]["CornerRadius"] = UDim.new(0.08, 0);


-- StarterGui.Novium.main.windows.editor.cloud.title
G2L["7b"] = Instance.new("TextLabel", G2L["79"]);
G2L["7b"]["TextWrapped"] = true;
G2L["7b"]["BorderSizePixel"] = 0;
G2L["7b"]["TextSize"] = 14;
G2L["7b"]["TextXAlignment"] = Enum.TextXAlignment.Left;
G2L["7b"]["TextTransparency"] = 0.3;
G2L["7b"]["TextScaled"] = true;
G2L["7b"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["7b"]["FontFace"] = Font.new([[rbxasset://fonts/families/GothamSSm.json]], Enum.FontWeight.Bold, Enum.FontStyle.Normal);
G2L["7b"]["TextColor3"] = Color3.fromRGB(255, 255, 255);
G2L["7b"]["BackgroundTransparency"] = 1;
G2L["7b"]["AnchorPoint"] = Vector2.new(0.5, 0.5);
G2L["7b"]["Size"] = UDim2.new(0.688, 0, 0.06183, 0);
G2L["7b"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["7b"]["Text"] = [[Cloud]];
G2L["7b"]["Name"] = [[title]];
G2L["7b"]["Position"] = UDim2.new(0.43031, 0, 0.07142, 0);


-- StarterGui.Novium.main.windows.editor.cloud.results
G2L["7c"] = Instance.new("ScrollingFrame", G2L["79"]);
G2L["7c"]["Active"] = true;
G2L["7c"]["BorderSizePixel"] = 0;
G2L["7c"]["Name"] = [[results]];
G2L["7c"]["ScrollBarImageTransparency"] = 0.7;
G2L["7c"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["7c"]["VerticalScrollBarPosition"] = Enum.VerticalScrollBarPosition.Left;
G2L["7c"]["Size"] = UDim2.new(0.83058, 0, 0.72993, 0);
G2L["7c"]["Position"] = UDim2.new(0.07576, 0, 0.13722, 0);
G2L["7c"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["7c"]["ScrollBarThickness"] = 5;
G2L["7c"]["BackgroundTransparency"] = 1;


-- StarterGui.Novium.main.windows.editor.cloud.results.UIListLayout
G2L["7d"] = Instance.new("UIListLayout", G2L["7c"]);
G2L["7d"]["Padding"] = UDim.new(0.012, 0);
G2L["7d"]["Padding"] = UDim.new(0.005, 0);


-- StarterGui.Novium.main.windows.editor.cloud.saved
G2L["7e"] = Instance.new("TextButton", G2L["79"]);
G2L["7e"]["BorderSizePixel"] = 0;
G2L["7e"]["TextTransparency"] = 1;
G2L["7e"]["TextSize"] = 14;
G2L["7e"]["TextColor3"] = Color3.fromRGB(0, 0, 0);
G2L["7e"]["BackgroundColor3"] = Color3.fromRGB(0, 0, 0);
G2L["7e"]["FontFace"] = Font.new([[rbxasset://fonts/families/SourceSansPro.json]], Enum.FontWeight.Regular, Enum.FontStyle.Normal);
G2L["7e"]["BackgroundTransparency"] = 0.8;
G2L["7e"]["Size"] = UDim2.new(0.45054, 0, 0.06551, 0);
G2L["7e"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["7e"]["Name"] = [[saved]];
G2L["7e"]["Position"] = UDim2.new(0.48113, 0, 0.03824, 0);


-- StarterGui.Novium.main.windows.editor.cloud.saved.UICorner
G2L["7f"] = Instance.new("UICorner", G2L["7e"]);
G2L["7f"]["CornerRadius"] = UDim.new(0.4, 0);


-- StarterGui.Novium.main.windows.editor.cloud.saved.TextLabel
G2L["80"] = Instance.new("TextLabel", G2L["7e"]);
G2L["80"]["TextWrapped"] = true;
G2L["80"]["BorderSizePixel"] = 0;
G2L["80"]["TextSize"] = 14;
G2L["80"]["TextTransparency"] = 0.5;
G2L["80"]["TextScaled"] = true;
G2L["80"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["80"]["FontFace"] = Font.new([[rbxasset://fonts/families/Ubuntu.json]], Enum.FontWeight.Medium, Enum.FontStyle.Normal);
G2L["80"]["TextColor3"] = Color3.fromRGB(255, 255, 255);
G2L["80"]["BackgroundTransparency"] = 1;
G2L["80"]["AnchorPoint"] = Vector2.new(0, 0.5);
G2L["80"]["Size"] = UDim2.new(0.703, 0, 0.45, 0);
G2L["80"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["80"]["Text"] = [[Local Scripts]];
G2L["80"]["Position"] = UDim2.new(0.21714, 0, 0.5, 0);


-- StarterGui.Novium.main.windows.editor.cloud.saved.ImageLabel
G2L["81"] = Instance.new("ImageLabel", G2L["7e"]);
G2L["81"]["SizeConstraint"] = Enum.SizeConstraint.RelativeYY;
G2L["81"]["BorderSizePixel"] = 0;
G2L["81"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["81"]["ImageTransparency"] = 0.8;
G2L["81"]["AnchorPoint"] = Vector2.new(0.5, 0.5);
G2L["81"]["Image"] = ic("save", [[rbxassetid://10734941499]]); -- Lucide save
G2L["81"]["Size"] = UDim2.new(0.6, 0, 0.6, 0);
G2L["81"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["81"]["BackgroundTransparency"] = 1;
G2L["81"]["Position"] = UDim2.new(0.15, 0, 0.5, 0);


-- StarterGui.Novium.main.windows.editor.cloud.search
G2L["82"] = Instance.new("TextButton", G2L["79"]);
G2L["82"]["BorderSizePixel"] = 0;
G2L["82"]["TextSize"] = 14;
G2L["82"]["TextColor3"] = Color3.fromRGB(0, 0, 0);
G2L["82"]["BackgroundColor3"] = Color3.fromRGB(0, 0, 0);
G2L["82"]["FontFace"] = Font.new([[rbxasset://fonts/families/SourceSansPro.json]], Enum.FontWeight.Regular, Enum.FontStyle.Normal);
G2L["82"]["BackgroundTransparency"] = 0.8;
G2L["82"]["Size"] = UDim2.new(0.9, 0, 0.0835, 0);
G2L["82"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["82"]["Text"] = [[]];
G2L["82"]["Name"] = [[search]];
G2L["82"]["Position"] = UDim2.new(0.05, 0, 0.89, 0);


-- StarterGui.Novium.main.windows.editor.cloud.search.UICorner
G2L["83"] = Instance.new("UICorner", G2L["82"]);
G2L["83"]["CornerRadius"] = UDim.new(1, 0);


-- StarterGui.Novium.main.windows.editor.cloud.search.searchhere
G2L["84"] = Instance.new("TextBox", G2L["82"]);
G2L["84"]["Name"] = [[searchhere]];
G2L["84"]["TextXAlignment"] = Enum.TextXAlignment.Left;
G2L["84"]["PlaceholderColor3"] = Color3.fromRGB(255, 255, 255);
G2L["84"]["BorderSizePixel"] = 0;
G2L["84"]["TextWrapped"] = true;
G2L["84"]["TextTransparency"] = 0.3;
G2L["84"]["TextSize"] = 14;
G2L["84"]["TextColor3"] = Color3.fromRGB(255, 255, 255);
G2L["84"]["TextScaled"] = true;
G2L["84"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["84"]["FontFace"] = Font.new([[rbxasset://fonts/families/Inconsolata.json]], Enum.FontWeight.Regular, Enum.FontStyle.Normal);
G2L["84"]["AnchorPoint"] = Vector2.new(0.5, 0.5);
G2L["84"]["Size"] = UDim2.new(0.71401, 0, 0.4, 0);
G2L["84"]["Position"] = UDim2.new(0.54299, 0, 0.5, 0);
G2L["84"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["84"]["Text"] = [[Search anything]];
G2L["84"]["BackgroundTransparency"] = 1;


-- StarterGui.Novium.main.windows.editor.cloud.search.ImageLabel
G2L["85"] = Instance.new("ImageLabel", G2L["82"]);
G2L["85"]["SizeConstraint"] = Enum.SizeConstraint.RelativeYY;
G2L["85"]["BorderSizePixel"] = 0;
G2L["85"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["85"]["AnchorPoint"] = Vector2.new(0, 0.5);
G2L["85"]["Image"] = ic("search", [[rbxassetid://10734943674]]); -- Lucide search
G2L["85"]["Size"] = UDim2.new(0.65, 0, 0.65, 0);
G2L["85"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["85"]["BackgroundTransparency"] = 1;
G2L["85"]["Position"] = UDim2.new(0.05, 0, 0.5, 0);


-- StarterGui.Novium.main.windows.editor.cloud.search.Frame
G2L["86"] = Instance.new("Frame", G2L["82"]);
G2L["86"]["SizeConstraint"] = Enum.SizeConstraint.RelativeYY;
G2L["86"]["BorderSizePixel"] = 0;
G2L["86"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["86"]["AnchorPoint"] = Vector2.new(0, 0.5);
G2L["86"]["Size"] = UDim2.new(0.02, 0, 0.6, 0);
G2L["86"]["Position"] = UDim2.new(0.16, 0, 0.5, 0);
G2L["86"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["86"]["BackgroundTransparency"] = 0.9;


-- StarterGui.Novium.main.windows.editor.cloud.search.Frame.UICorner
G2L["87"] = Instance.new("UICorner", G2L["86"]);
G2L["87"]["CornerRadius"] = UDim.new(1, 0);


-- StarterGui.Novium.main.windows.editor.cloud.UIGradient
G2L["88"] = Instance.new("UIGradient", G2L["79"]);
G2L["88"]["Rotation"] = 53;
G2L["88"]["Color"] = ColorSequence.new{ColorSequenceKeypoint.new(0.000, Color3.fromRGB(255, 255, 255)),ColorSequenceKeypoint.new(1.000, Color3.fromRGB(130, 130, 130))};


-- StarterGui.Novium.main.windows.editor.cloud.UIStroke
G2L["89"] = Instance.new("UIStroke", G2L["79"]);
G2L["89"]["Transparency"] = 0.5;
G2L["89"]["Color"] = Color3.fromRGB(255, 255, 255);
G2L["89"]["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border;
G2L["89"]["BorderStrokePosition"] = Enum.BorderStrokePosition.Inner;


-- StarterGui.Novium.main.windows.editor.cloud.UIStroke.UIGradient
G2L["8a"] = Instance.new("UIGradient", G2L["89"]);
G2L["8a"]["Rotation"] = -106;
G2L["8a"]["Transparency"] = NumberSequence.new{NumberSequenceKeypoint.new(0.000, 0.6),NumberSequenceKeypoint.new(1.000, 0.6)};
G2L["8a"]["Color"] = ColorSequence.new{ColorSequenceKeypoint.new(0.000, Color3.fromRGB(255, 255, 255)),ColorSequenceKeypoint.new(1.000, Color3.fromRGB(87, 87, 87))};


-- StarterGui.Novium.main.windows.editor.cloud.decor
G2L["8b"] = Instance.new("ImageLabel", G2L["79"]);
G2L["8b"]["BorderSizePixel"] = 0;
G2L["8b"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["8b"]["ImageTransparency"] = 0.93;
G2L["8b"]["AnchorPoint"] = Vector2.new(0.5, 0.5);
G2L["8b"]["Image"] = [[rbxassetid://96722461967569]];
G2L["8b"]["Size"] = UDim2.new(1.05, 0, 1, 0);
G2L["8b"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["8b"]["BackgroundTransparency"] = 1;
G2L["8b"]["Name"] = [[decor]];
G2L["8b"]["Position"] = UDim2.new(0.5, 0, 0.5, 0);


-- StarterGui.Novium.main.windows.editor.nf
G2L["8c"] = Instance.new("CanvasGroup", G2L["4d"]);
G2L["8c"]["Visible"] = false;
G2L["8c"]["BorderSizePixel"] = 0;
G2L["8c"]["BackgroundColor3"] = Color3.fromRGB(0, 0, 0);
G2L["8c"]["AnchorPoint"] = Vector2.new(0.5, 0.5);
G2L["8c"]["Size"] = UDim2.new(0.5, 0, 0.3, 0);
G2L["8c"]["Position"] = UDim2.new(0.5, 0, 0.5, 0);
G2L["8c"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["8c"]["Name"] = [[nf]];
G2L["8c"]["BackgroundTransparency"] = 0.7;


-- StarterGui.Novium.main.windows.editor.nf.UICorner
G2L["8d"] = Instance.new("UICorner", G2L["8c"]);
G2L["8d"]["CornerRadius"] = UDim.new(0.25, 0);


-- StarterGui.Novium.main.windows.editor.nf.TextLabel
G2L["8e"] = Instance.new("TextLabel", G2L["8c"]);
G2L["8e"]["BorderSizePixel"] = 0;
G2L["8e"]["TextSize"] = 14;
G2L["8e"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["8e"]["FontFace"] = Font.new([[rbxasset://fonts/families/GothamSSm.json]], Enum.FontWeight.Regular, Enum.FontStyle.Normal);
G2L["8e"]["TextColor3"] = Color3.fromRGB(255, 255, 255);
G2L["8e"]["BackgroundTransparency"] = 1;
G2L["8e"]["AnchorPoint"] = Vector2.new(0.5, 0);
G2L["8e"]["Size"] = UDim2.new(0.7, 0, 0.1, 0);
G2L["8e"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["8e"]["Text"] = [[Name the script]];
G2L["8e"]["Position"] = UDim2.new(0.49694, 0, 0.29404, 0);


-- StarterGui.Novium.main.windows.editor.nf.textbox
G2L["8f"] = Instance.new("Frame", G2L["8c"]);
G2L["8f"]["Active"] = true;
G2L["8f"]["BorderSizePixel"] = 0;
G2L["8f"]["BackgroundColor3"] = Color3.fromRGB(0, 0, 0);
G2L["8f"]["Selectable"] = true;
G2L["8f"]["AnchorPoint"] = Vector2.new(0.5, 0);
G2L["8f"]["Size"] = UDim2.new(0.85, 0, 0.3, 0);
G2L["8f"]["Position"] = UDim2.new(0.5, 0, 0.5, 0);
G2L["8f"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["8f"]["Name"] = [[textbox]];
G2L["8f"]["BackgroundTransparency"] = 0.8;


-- StarterGui.Novium.main.windows.editor.nf.textbox.UICorner
G2L["90"] = Instance.new("UICorner", G2L["8f"]);
G2L["90"]["CornerRadius"] = UDim.new(0.4, 0);


-- StarterGui.Novium.main.windows.editor.nf.textbox.textarea
G2L["91"] = Instance.new("TextBox", G2L["8f"]);
G2L["91"]["Name"] = [[textarea]];
G2L["91"]["BorderSizePixel"] = 0;
G2L["91"]["TextWrapped"] = true;
G2L["91"]["TextSize"] = 14;
G2L["91"]["TextColor3"] = Color3.fromRGB(255, 255, 255);
G2L["91"]["TextScaled"] = true;
G2L["91"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["91"]["FontFace"] = Font.new([[rbxasset://fonts/families/GothamSSm.json]], Enum.FontWeight.Regular, Enum.FontStyle.Normal);
G2L["91"]["AnchorPoint"] = Vector2.new(0.5, 0.5);
G2L["91"]["PlaceholderText"] = [[My Amazing Script]];
G2L["91"]["Size"] = UDim2.new(0.9, 0, 0.5, 0);
G2L["91"]["Position"] = UDim2.new(0.5, 0, 0.5, 0);
G2L["91"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["91"]["Text"] = [[Script]];
G2L["91"]["BackgroundTransparency"] = 1;


-- StarterGui.Novium.main.windows.utils
G2L["92"] = Instance.new("Frame", G2L["11"]);
G2L["92"]["Visible"] = false;
G2L["92"]["BorderSizePixel"] = 0;
G2L["92"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["92"]["Size"] = UDim2.new(1, 0, 1, 0);
G2L["92"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["92"]["Name"] = [[utils]];
G2L["92"]["BackgroundTransparency"] = 1;


-- StarterGui.Novium.main.windows.utils.window
G2L["93"] = Instance.new("CanvasGroup", G2L["92"]);
G2L["93"]["BorderSizePixel"] = 0;
G2L["93"]["BackgroundColor3"] = Color3.fromRGB(16, 16, 20);
G2L["93"]["Size"] = UDim2.new(0.6, 0, 0.74617, 0);
G2L["93"]["Position"] = UDim2.new(0.06416, 0, 0.01801, 0);
G2L["93"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["93"]["Name"] = [[window]];
G2L["93"]["BackgroundTransparency"] = 0.8;


-- StarterGui.Novium.main.windows.utils.window.UICorner
G2L["94"] = Instance.new("UICorner", G2L["93"]);
G2L["94"]["CornerRadius"] = UDim.new(0.065, 0);


-- StarterGui.Novium.main.windows.utils.window.main
G2L["95"] = Instance.new("CanvasGroup", G2L["93"]);
G2L["95"]["Visible"] = false;
G2L["95"]["BorderSizePixel"] = 0;
G2L["95"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["95"]["Size"] = UDim2.new(1, 0, 1, 0);
G2L["95"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["95"]["Name"] = [[main]];
G2L["95"]["BackgroundTransparency"] = 1;


-- StarterGui.Novium.main.windows.utils.window.main.TextLabel
G2L["96"] = Instance.new("TextLabel", G2L["95"]);
G2L["96"]["TextWrapped"] = true;
G2L["96"]["BorderSizePixel"] = 0;
G2L["96"]["TextSize"] = 14;
G2L["96"]["TextXAlignment"] = Enum.TextXAlignment.Left;
G2L["96"]["TextTransparency"] = 0.5;
G2L["96"]["TextScaled"] = true;
G2L["96"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["96"]["FontFace"] = Font.new([[rbxasset://fonts/families/GothamSSm.json]], Enum.FontWeight.SemiBold, Enum.FontStyle.Normal);
G2L["96"]["TextColor3"] = Color3.fromRGB(255, 255, 255);
G2L["96"]["BackgroundTransparency"] = 1;
G2L["96"]["Size"] = UDim2.new(0.5, 0, 0.04138, 0);
G2L["96"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["96"]["Text"] = [[Novium]];
G2L["96"]["Position"] = UDim2.new(0.04074, 0, 0.06036, 0);


-- StarterGui.Novium.main.windows.utils.window.main.TextLabel
G2L["97"] = Instance.new("TextLabel", G2L["95"]);
G2L["97"]["TextWrapped"] = true;
G2L["97"]["BorderSizePixel"] = 0;
G2L["97"]["TextSize"] = 14;
G2L["97"]["TextXAlignment"] = Enum.TextXAlignment.Left;
G2L["97"]["TextTransparency"] = 0.3;
G2L["97"]["TextScaled"] = true;
G2L["97"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["97"]["FontFace"] = Font.new([[rbxasset://fonts/families/GothamSSm.json]], Enum.FontWeight.Bold, Enum.FontStyle.Normal);
G2L["97"]["TextColor3"] = Color3.fromRGB(255, 255, 255);
G2L["97"]["BackgroundTransparency"] = 1;
G2L["97"]["Size"] = UDim2.new(0.5, 0, 0.07, 0);
G2L["97"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["97"]["Text"] = [[Hot Scripts]];
G2L["97"]["Position"] = UDim2.new(0.04074, 0, 0.1006, 0);


-- StarterGui.Novium.main.windows.utils.window.main.hot
G2L["98"] = Instance.new("ScrollingFrame", G2L["95"]);
G2L["98"]["Active"] = true;
G2L["98"]["ScrollingDirection"] = Enum.ScrollingDirection.X;
G2L["98"]["BorderSizePixel"] = 0;
G2L["98"]["CanvasSize"] = UDim2.new(0, 0, 0, 0);
G2L["98"]["Name"] = [[hot]];
G2L["98"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["98"]["AutomaticCanvasSize"] = Enum.AutomaticSize.X;
G2L["98"]["Size"] = UDim2.new(0.96033, 0, 0.28361, 0);
G2L["98"]["ScrollBarImageColor3"] = Color3.fromRGB(0, 0, 0);
G2L["98"]["Position"] = UDim2.new(0.03967, 0, 0.20483, 0);
G2L["98"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["98"]["ScrollBarThickness"] = 0;
G2L["98"]["BackgroundTransparency"] = 1;


-- StarterGui.Novium.main.windows.utils.window.main.hot.UIListLayout
G2L["99"] = Instance.new("UIListLayout", G2L["98"]);
G2L["99"]["Padding"] = UDim.new(0.02, 0);
G2L["99"]["FillDirection"] = Enum.FillDirection.Horizontal;


-- StarterGui.Novium.main.windows.utils.window.main.TextLabel
G2L["9a"] = Instance.new("TextLabel", G2L["95"]);
G2L["9a"]["TextWrapped"] = true;
G2L["9a"]["BorderSizePixel"] = 0;
G2L["9a"]["TextSize"] = 14;
G2L["9a"]["TextXAlignment"] = Enum.TextXAlignment.Left;
G2L["9a"]["TextTransparency"] = 0.5;
G2L["9a"]["TextScaled"] = true;
G2L["9a"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["9a"]["FontFace"] = Font.new([[rbxasset://fonts/families/GothamSSm.json]], Enum.FontWeight.SemiBold, Enum.FontStyle.Normal);
G2L["9a"]["TextColor3"] = Color3.fromRGB(255, 255, 255);
G2L["9a"]["BackgroundTransparency"] = 1;
G2L["9a"]["Size"] = UDim2.new(0.5, 0, 0.04138, 0);
G2L["9a"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["9a"]["Text"] = [[Novium Windows]];
G2L["9a"]["Position"] = UDim2.new(0.04074, 0, 0.54945, 0);


-- StarterGui.Novium.main.windows.utils.window.main.Frame
G2L["9b"] = Instance.new("Frame", G2L["95"]);
G2L["9b"]["BorderSizePixel"] = 0;
G2L["9b"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["9b"]["Size"] = UDim2.new(0.92593, 0, 0.26897, 0);
G2L["9b"]["Position"] = UDim2.new(0.04, 0, 0.65, 0);
G2L["9b"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["9b"]["BackgroundTransparency"] = 1;


-- StarterGui.Novium.main.windows.utils.window.main.Frame.Frame
G2L["9c"] = Instance.new("Frame", G2L["9b"]);
G2L["9c"]["BorderSizePixel"] = 0;
G2L["9c"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["9c"]["Size"] = UDim2.new(1, 0, 1, 0);
G2L["9c"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["9c"]["BackgroundTransparency"] = 0.7;


-- StarterGui.Novium.main.windows.utils.window.main.Frame.Frame.UICorner
G2L["9d"] = Instance.new("UICorner", G2L["9c"]);
G2L["9d"]["CornerRadius"] = UDim.new(0.15, 0);


-- StarterGui.Novium.main.windows.utils.window.main.Frame.Frame.UIGradient
G2L["9e"] = Instance.new("UIGradient", G2L["9c"]);
G2L["9e"]["Color"] = ColorSequence.new{ColorSequenceKeypoint.new(0.000, Color3.fromRGB(36, 36, 42)),ColorSequenceKeypoint.new(0.277, Color3.fromRGB(24, 24, 28)),ColorSequenceKeypoint.new(1.000, Color3.fromRGB(16, 16, 20))};


-- StarterGui.Novium.main.windows.utils.window.main.Frame.ImageLabel
G2L["9f"] = Instance.new("ImageLabel", G2L["9b"]);
G2L["9f"]["BorderSizePixel"] = 0;
G2L["9f"]["SliceCenter"] = Rect.new(0, 0, 1, 1);
G2L["9f"]["SliceScale"] = 5;
G2L["9f"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["9f"]["ImageTransparency"] = 0.7;
G2L["9f"]["AnchorPoint"] = Vector2.new(0.5, 0.5);
G2L["9f"]["Image"] = [[rbxassetid://96722461967569]];
G2L["9f"]["TileSize"] = UDim2.new(1.5, 0, 1.5, 0);
G2L["9f"]["Size"] = UDim2.new(1, 0, 1, 0);
G2L["9f"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["9f"]["BackgroundTransparency"] = 1;
G2L["9f"]["Position"] = UDim2.new(0.5, 0, 0.5, 0);


-- StarterGui.Novium.main.windows.utils.window.main.Frame.ImageLabel.UIGradient
G2L["a0"] = Instance.new("UIGradient", G2L["9f"]);
G2L["a0"]["Color"] = ColorSequence.new{ColorSequenceKeypoint.new(0.000, Color3.fromRGB(36, 36, 42)),ColorSequenceKeypoint.new(0.277, Color3.fromRGB(24, 24, 28)),ColorSequenceKeypoint.new(1.000, Color3.fromRGB(16, 16, 20))};


-- StarterGui.Novium.main.windows.utils.window.main.Frame.ImageLabel.UICorner
G2L["a1"] = Instance.new("UICorner", G2L["9f"]);
G2L["a1"]["CornerRadius"] = UDim.new(0.15, 0);


-- StarterGui.Novium.main.windows.utils.window.main.Frame.TextLabel
G2L["a2"] = Instance.new("TextLabel", G2L["9b"]);
G2L["a2"]["TextWrapped"] = true;
G2L["a2"]["BorderSizePixel"] = 0;
G2L["a2"]["TextSize"] = 14;
G2L["a2"]["TextXAlignment"] = Enum.TextXAlignment.Left;
G2L["a2"]["TextTransparency"] = 0.2;
G2L["a2"]["TextScaled"] = true;
G2L["a2"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["a2"]["FontFace"] = Font.new([[rbxasset://fonts/families/GothamSSm.json]], Enum.FontWeight.Bold, Enum.FontStyle.Normal);
G2L["a2"]["TextColor3"] = Color3.fromRGB(255, 255, 255);
G2L["a2"]["BackgroundTransparency"] = 1;
G2L["a2"]["Size"] = UDim2.new(0.5, 0, 0.23, 0);
G2L["a2"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["a2"]["Text"] = [[Novium External]];
G2L["a2"]["Position"] = UDim2.new(0.22, 0, 0.30327, 0);


-- StarterGui.Novium.main.windows.utils.window.main.Frame.TextLabel
G2L["a3"] = Instance.new("TextLabel", G2L["9b"]);
G2L["a3"]["TextWrapped"] = true;
G2L["a3"]["BorderSizePixel"] = 0;
G2L["a3"]["TextSize"] = 14;
G2L["a3"]["TextXAlignment"] = Enum.TextXAlignment.Left;
G2L["a3"]["TextTransparency"] = 0.3;
G2L["a3"]["TextScaled"] = true;
G2L["a3"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["a3"]["FontFace"] = Font.new([[rbxasset://fonts/families/GothamSSm.json]], Enum.FontWeight.SemiBold, Enum.FontStyle.Normal);
G2L["a3"]["TextColor3"] = Color3.fromRGB(255, 255, 255);
G2L["a3"]["BackgroundTransparency"] = 1;
G2L["a3"]["Size"] = UDim2.new(0.5, 0, 0.17, 0);
G2L["a3"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["a3"]["Text"] = [[15+ Supported games]];
G2L["a3"]["Position"] = UDim2.new(0.22, 0, 0.55989, 0);


-- StarterGui.Novium.main.windows.utils.window.main.Frame.ImageLabel
G2L["a4"] = Instance.new("ImageLabel", G2L["9b"]);
G2L["a4"]["SizeConstraint"] = Enum.SizeConstraint.RelativeYY;
G2L["a4"]["BorderSizePixel"] = 0;
G2L["a4"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
applyLogo(G2L["a4"])
G2L["a4"]["ImageTransparency"] = 0;
G2L["a4"]["Visible"] = true;
G2L["a4"]["Size"] = UDim2.new(0.55, 0, 0.55, 0);
G2L["a4"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["a4"]["BackgroundTransparency"] = 1;
G2L["a4"]["Position"] = UDim2.new(0.04, 0, 0.25, 0);
G2L["a4"]["ScaleType"] = Enum.ScaleType.Fit;


-- StarterGui.Novium.main.windows.utils.window.main.Frame.ImageLabel.UICorner
G2L["a5"] = Instance.new("UICorner", G2L["a4"]);
G2L["a5"]["CornerRadius"] = UDim.new(0.4, 0);


-- StarterGui.Novium.main.windows.utils.window.main.Frame.copywin
G2L["a6"] = Instance.new("ImageButton", G2L["9b"]);
G2L["a6"]["SizeConstraint"] = Enum.SizeConstraint.RelativeYY;
G2L["a6"]["BorderSizePixel"] = 0;
G2L["a6"]["ImageTransparency"] = 0.3;
G2L["a6"]["BackgroundTransparency"] = 1;
G2L["a6"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["a6"]["Image"] = ic("copy", [[rbxassetid://10709812159]]); -- Lucide copy
G2L["a6"]["Size"] = UDim2.new(0.3, 0, 0.3, 0);
G2L["a6"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["a6"]["Name"] = [[copywin]];
G2L["a6"]["Position"] = UDim2.new(0.87615, 0, 0.34993, 0);


-- StarterGui.Novium.main.windows.utils.window.settings
G2L["a7"] = Instance.new("CanvasGroup", G2L["93"]);
G2L["a7"]["BorderSizePixel"] = 0;
G2L["a7"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["a7"]["Size"] = UDim2.new(1, 0, 1, 0);
G2L["a7"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["a7"]["Name"] = [[settings]];
G2L["a7"]["BackgroundTransparency"] = 1;


-- StarterGui.Novium.main.windows.utils.window.settings.options
G2L["a8"] = Instance.new("ScrollingFrame", G2L["a7"]);
G2L["a8"]["Active"] = true;
G2L["a8"]["BorderSizePixel"] = 0;
G2L["a8"]["ElasticBehavior"] = Enum.ElasticBehavior.Never;
G2L["a8"]["Name"] = [[options]];
G2L["a8"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["a8"]["AutomaticCanvasSize"] = Enum.AutomaticSize.Y;
G2L["a8"]["Size"] = UDim2.new(1, 0, 1, 0);
G2L["a8"]["ScrollBarImageColor3"] = Color3.fromRGB(0, 0, 0);
G2L["a8"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["a8"]["ScrollBarThickness"] = 0;
G2L["a8"]["BackgroundTransparency"] = 1;


-- StarterGui.Novium.main.windows.utils.window.settings.options.playerinfo
G2L["a9"] = Instance.new("LocalScript", G2L["a8"]);
G2L["a9"]["Name"] = [[playerinfo]];


-- StarterGui.Novium.main.windows.utils.window.settings.options.TextLabel
G2L["aa"] = Instance.new("TextLabel", G2L["a8"]);
G2L["aa"]["TextWrapped"] = true;
G2L["aa"]["BorderSizePixel"] = 0;
G2L["aa"]["TextSize"] = 14;
G2L["aa"]["TextXAlignment"] = Enum.TextXAlignment.Left;
G2L["aa"]["TextTransparency"] = 0.5;
G2L["aa"]["TextScaled"] = true;
G2L["aa"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["aa"]["FontFace"] = Font.new([[rbxasset://fonts/families/GothamSSm.json]], Enum.FontWeight.SemiBold, Enum.FontStyle.Normal);
G2L["aa"]["TextColor3"] = Color3.fromRGB(255, 255, 255);
G2L["aa"]["BackgroundTransparency"] = 1;
G2L["aa"]["Size"] = UDim2.new(0.5, 0, 0.04138, 0);
G2L["aa"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["aa"]["Text"] = [[Novium]];
G2L["aa"]["Position"] = UDim2.new(0.04074, 0, 0.06036, 0);


-- StarterGui.Novium.main.windows.utils.window.settings.options.TextLabel
G2L["ab"] = Instance.new("TextLabel", G2L["a8"]);
G2L["ab"]["TextWrapped"] = true;
G2L["ab"]["BorderSizePixel"] = 0;
G2L["ab"]["TextSize"] = 14;
G2L["ab"]["TextXAlignment"] = Enum.TextXAlignment.Left;
G2L["ab"]["TextTransparency"] = 0.3;
G2L["ab"]["TextScaled"] = true;
G2L["ab"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["ab"]["FontFace"] = Font.new([[rbxasset://fonts/families/GothamSSm.json]], Enum.FontWeight.Bold, Enum.FontStyle.Normal);
G2L["ab"]["TextColor3"] = Color3.fromRGB(255, 255, 255);
G2L["ab"]["BackgroundTransparency"] = 1;
G2L["ab"]["Size"] = UDim2.new(0.5, 0, 0.07, 0);
G2L["ab"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["ab"]["Text"] = [[Settings]];
G2L["ab"]["Position"] = UDim2.new(0.04074, 0, 0.1006, 0);


-- StarterGui.Novium.main.windows.utils.window.settings.options.settings
G2L["ac"] = Instance.new("Frame", G2L["a8"]);
G2L["ac"]["BorderSizePixel"] = 0;
G2L["ac"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["ac"]["Size"] = UDim2.new(0.95, 0, 1, 0);
G2L["ac"]["Position"] = UDim2.new(0.025, 0, 0.2, 0);
G2L["ac"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["ac"]["Name"] = [[settings]];
G2L["ac"]["BackgroundTransparency"] = 1;


-- StarterGui.Novium.main.windows.utils.window.settings.options.settings.UIListLayout
G2L["ad"] = Instance.new("UIListLayout", G2L["ac"]);
G2L["ad"]["Padding"] = UDim.new(0.02, 0);


-- StarterGui.Novium.main.windows.utils.window.about
G2L["ae"] = Instance.new("CanvasGroup", G2L["93"]);
G2L["ae"]["Visible"] = false;
G2L["ae"]["BorderSizePixel"] = 0;
G2L["ae"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["ae"]["Size"] = UDim2.new(1, 0, 1, 0);
G2L["ae"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["ae"]["Name"] = [[about]];
G2L["ae"]["BackgroundTransparency"] = 1;


-- StarterGui.Novium.main.windows.utils.window.about.ScrollingFrame
G2L["af"] = Instance.new("ScrollingFrame", G2L["ae"]);
G2L["af"]["Active"] = true;
G2L["af"]["ScrollingDirection"] = Enum.ScrollingDirection.Y;
G2L["af"]["BorderSizePixel"] = 0;
G2L["af"]["CanvasSize"] = UDim2.new(0, 0, 1.27, 0);
G2L["af"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["af"]["AutomaticCanvasSize"] = Enum.AutomaticSize.Y;
G2L["af"]["Size"] = UDim2.new(1, 0, 1, 0);
G2L["af"]["ScrollBarImageColor3"] = Color3.fromRGB(0, 0, 0);
G2L["af"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["af"]["ScrollBarThickness"] = 0;
G2L["af"]["BackgroundTransparency"] = 1;


-- StarterGui.Novium.main.windows.utils.window.about.ScrollingFrame.logo
G2L["b0"] = Instance.new("ImageLabel", G2L["af"]);
G2L["b0"]["SizeConstraint"] = Enum.SizeConstraint.RelativeYY;
G2L["b0"]["BorderSizePixel"] = 0;
G2L["b0"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["b0"]["ImageTransparency"] = 1;
G2L["b0"]["ImageColor3"] = Color3.fromRGB(152, 77, 255);
G2L["b0"]["AnchorPoint"] = Vector2.new(0.5, 0.5);
G2L["b0"]["Image"] = [[]];
G2L["b0"]["Size"] = UDim2.new(0.33, 0, 0.3, 0);
G2L["b0"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["b0"]["BackgroundTransparency"] = 1;
G2L["b0"]["Visible"] = false;
G2L["b0"]["Name"] = [[logo]];
G2L["b0"]["Position"] = UDim2.new(0.5, 0, 0.4, 0);


-- StarterGui.Novium.main.windows.utils.window.about.ScrollingFrame.Frame
G2L["b1"] = Instance.new("Frame", G2L["af"]);
G2L["b1"]["BorderSizePixel"] = 0;
G2L["b1"]["BackgroundColor3"] = Color3.fromRGB(6767, 6767, 6767);
G2L["b1"]["Size"] = UDim2.new(0.47, 0, 0.17, 0);
G2L["b1"]["Position"] = UDim2.new(0.02382, 0, 0.84919, 0);
G2L["b1"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["b1"]["BackgroundTransparency"] = 0.6;


-- StarterGui.Novium.main.windows.utils.window.about.ScrollingFrame.Frame.UICorner
G2L["b2"] = Instance.new("UICorner", G2L["b1"]);
G2L["b2"]["CornerRadius"] = UDim.new(0.065, 0);


-- StarterGui.Novium.main.windows.utils.window.about.ScrollingFrame.Frame.UIGradient
G2L["b3"] = Instance.new("UIGradient", G2L["b1"]);
G2L["b3"]["Color"] = ColorSequence.new{ColorSequenceKeypoint.new(0.000, Color3.fromRGB(36, 36, 42)),ColorSequenceKeypoint.new(0.277, Color3.fromRGB(24, 24, 28)),ColorSequenceKeypoint.new(1.000, Color3.fromRGB(16, 16, 20))};


-- StarterGui.Novium.main.windows.utils.window.about.ScrollingFrame.Frame.ImageLabel
-- Miller profile picture (Founder)
G2L["b4"] = Instance.new("ImageLabel", G2L["b1"]);
G2L["b4"]["Name"] = [[Miller_PFP]];
G2L["b4"]["SizeConstraint"] = Enum.SizeConstraint.RelativeYY;
G2L["b4"]["BorderSizePixel"] = 0;
G2L["b4"]["BackgroundTransparency"] = 1;
G2L["b4"]["ImageTransparency"] = 0;
G2L["b4"]["ScaleType"] = Enum.ScaleType.Crop;
G2L["b4"]["Image"] = [[https://cdn.discordapp.com/avatars/1534960165869195416/63a5d3b6a5189dbc902884719eaa82f1.webp?size=3072]];
G2L["b4"]["Size"] = UDim2.new(0.58, 0, 0.58, 0);
G2L["b4"]["Position"] = UDim2.new(0.045, 0, 0.21, 0);
G2L["b4"]["ZIndex"] = 5;

-- Circular crop for Miller's profile picture
G2L["b5"] = Instance.new("UICorner", G2L["b4"]);
G2L["b5"]["CornerRadius"] = UDim.new(1, 0);


-- StarterGui.Novium.main.windows.utils.window.about.ScrollingFrame.Frame.TextLabel
G2L["b6"] = Instance.new("TextLabel", G2L["b1"]);
G2L["b6"]["TextWrapped"] = true;
G2L["b6"]["BorderSizePixel"] = 0;
G2L["b6"]["TextSize"] = 14;
G2L["b6"]["TextXAlignment"] = Enum.TextXAlignment.Left;
G2L["b6"]["TextScaled"] = true;
G2L["b6"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["b6"]["FontFace"] = Font.new([[rbxasset://fonts/families/GothamSSm.json]], Enum.FontWeight.Bold, Enum.FontStyle.Normal);
G2L["b6"]["TextColor3"] = Color3.fromRGB(255, 255, 255);
G2L["b6"]["BackgroundTransparency"] = 1;
G2L["b6"]["Size"] = UDim2.new(0.5, 0, 0.35, 0);
G2L["b6"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["b6"]["Text"] = [[Miller]];
G2L["b6"]["Position"] = UDim2.new(0.214, 0, 0.45523, 0);


-- StarterGui.Novium.main.windows.utils.window.about.ScrollingFrame.Frame.TextLabel
G2L["b7"] = Instance.new("TextLabel", G2L["b1"]);
G2L["b7"]["TextWrapped"] = true;
G2L["b7"]["BorderSizePixel"] = 0;
G2L["b7"]["TextSize"] = 14;
G2L["b7"]["TextXAlignment"] = Enum.TextXAlignment.Left;
G2L["b7"]["TextTransparency"] = 0.3;
G2L["b7"]["TextScaled"] = true;
G2L["b7"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["b7"]["FontFace"] = Font.new([[rbxasset://fonts/families/GothamSSm.json]], Enum.FontWeight.Bold, Enum.FontStyle.Normal);
G2L["b7"]["TextColor3"] = Color3.fromRGB(255, 255, 255);
G2L["b7"]["BackgroundTransparency"] = 1;
G2L["b7"]["Size"] = UDim2.new(0.5, 0, 0.23377, 0);
G2L["b7"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["b7"]["Text"] = [[Founder]];
G2L["b7"]["Position"] = UDim2.new(0.21681, 0, 0.22146, 0);


-- StarterGui.Novium.main.windows.utils.window.about.ScrollingFrame.Frame
G2L["b8"] = Instance.new("Frame", G2L["af"]);
G2L["b8"]["BorderSizePixel"] = 0;
G2L["b8"]["BackgroundColor3"] = Color3.fromRGB(6767, 6767, 6767);
G2L["b8"]["Size"] = UDim2.new(0.47, 0, 0.17, 0);
G2L["b8"]["Position"] = UDim2.new(0.504, 0, 0.849, 0);
G2L["b8"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["b8"]["BackgroundTransparency"] = 0.6;


-- StarterGui.Novium.main.windows.utils.window.about.ScrollingFrame.Frame.UICorner
G2L["b9"] = Instance.new("UICorner", G2L["b8"]);
G2L["b9"]["CornerRadius"] = UDim.new(0.065, 0);


-- StarterGui.Novium.main.windows.utils.window.about.ScrollingFrame.Frame.UIGradient
G2L["ba"] = Instance.new("UIGradient", G2L["b8"]);
G2L["ba"]["Color"] = ColorSequence.new{ColorSequenceKeypoint.new(0.000, Color3.fromRGB(24, 24, 28)),ColorSequenceKeypoint.new(0.303, Color3.fromRGB(20, 20, 24)),ColorSequenceKeypoint.new(1.000, Color3.fromRGB(14, 14, 17))};


-- StarterGui.Novium.main.windows.utils.window.about.ScrollingFrame.Frame.TextLabel
G2L["bb"] = Instance.new("TextLabel", G2L["b8"]);
G2L["bb"]["TextWrapped"] = true;
G2L["bb"]["BorderSizePixel"] = 0;
G2L["bb"]["TextSize"] = 14;
G2L["bb"]["TextXAlignment"] = Enum.TextXAlignment.Left;
G2L["bb"]["TextTransparency"] = 0.3;
G2L["bb"]["TextScaled"] = true;
G2L["bb"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["bb"]["FontFace"] = Font.new([[rbxasset://fonts/families/GothamSSm.json]], Enum.FontWeight.Bold, Enum.FontStyle.Normal);
G2L["bb"]["TextColor3"] = Color3.fromRGB(255, 255, 255);
G2L["bb"]["BackgroundTransparency"] = 1;
G2L["bb"]["Size"] = UDim2.new(0.5, 0, 0.23377, 0);
G2L["bb"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["bb"]["Text"] = [[UI Designer]];
G2L["bb"]["Position"] = UDim2.new(0.21681, 0, 0.22146, 0);


-- StarterGui.Novium.main.windows.utils.window.about.ScrollingFrame.Frame.TextLabel
G2L["bc"] = Instance.new("TextLabel", G2L["b8"]);
G2L["bc"]["TextWrapped"] = true;
G2L["bc"]["BorderSizePixel"] = 0;
G2L["bc"]["TextSize"] = 14;
G2L["bc"]["TextXAlignment"] = Enum.TextXAlignment.Left;
G2L["bc"]["TextScaled"] = true;
G2L["bc"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["bc"]["FontFace"] = Font.new([[rbxasset://fonts/families/GothamSSm.json]], Enum.FontWeight.Bold, Enum.FontStyle.Normal);
G2L["bc"]["TextColor3"] = Color3.fromRGB(255, 255, 255);
G2L["bc"]["BackgroundTransparency"] = 1;
G2L["bc"]["Size"] = UDim2.new(0.5, 0, 0.35, 0);
G2L["bc"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["bc"]["Text"] = [[Shahsy]];
G2L["bc"]["Position"] = UDim2.new(0.214, 0, 0.45523, 0);


-- StarterGui.Novium.main.windows.utils.window.about.ScrollingFrame.Frame.ImageLabel
-- Shahsy profile picture (UI Designer)
G2L["bd"] = Instance.new("ImageLabel", G2L["b8"]);
G2L["bd"]["Name"] = [[Shahsy_PFP]];
G2L["bd"]["SizeConstraint"] = Enum.SizeConstraint.RelativeYY;
G2L["bd"]["BorderSizePixel"] = 0;
G2L["bd"]["BackgroundTransparency"] = 1;
G2L["bd"]["ImageTransparency"] = 0;
G2L["bd"]["ScaleType"] = Enum.ScaleType.Crop;
G2L["bd"]["Image"] = [[https://cdn.discordapp.com/avatars/1422292740796059728/33e5555258db59946a23764d49fb482a.webp?size=3072]];
G2L["bd"]["Size"] = UDim2.new(0.58, 0, 0.58, 0);
G2L["bd"]["Position"] = UDim2.new(0.045, 0, 0.21, 0);
G2L["bd"]["ZIndex"] = 5;

-- Circular crop for Shahsy's profile picture
G2L["be"] = Instance.new("UICorner", G2L["bd"]);
G2L["be"]["CornerRadius"] = UDim.new(1, 0);


-- Load Discord avatars as local custom assets (executor environments that support file APIs)
local function NoviumLoadAvatar(imageLabel, imageUrl, fileName)
    task.spawn(function()
        local success, asset = pcall(function()
            local assetGetter = getcustomasset or getsynasset
            assert(type(writefile) == "function", "writefile is unavailable")
            assert(type(assetGetter) == "function", "custom asset loader is unavailable")

            if type(isfile) ~= "function" or not isfile(fileName) then
                local imageData = game:HttpGet(imageUrl)
                assert(type(imageData) == "string" and #imageData > 0, "avatar download returned no data")
                writefile(fileName, imageData)
            end

            return assetGetter(fileName)
        end)

        if success and asset then
            imageLabel.Image = asset
        else
            warn("[Novium] Could not load avatar " .. fileName .. ": " .. tostring(asset))
        end
    end)
end

NoviumLoadAvatar(G2L["b4"], [[https://cdn.discordapp.com/avatars/1534960165869195416/63a5d3b6a5189dbc902884719eaa82f1.webp?size=3072]], "novium_miller_avatar.webp")
NoviumLoadAvatar(G2L["bd"], [[https://cdn.discordapp.com/avatars/1422292740796059728/33e5555258db59946a23764d49fb482a.webp?size=3072]], "novium_shahsy_avatar.webp")


-- StarterGui.Novium.main.windows.utils.window.about.ScrollingFrame.Frame.ImageLabel
G2L["bf"] = Instance.new("ImageLabel", G2L["b8"]);
G2L["bf"]["SizeConstraint"] = Enum.SizeConstraint.RelativeXX;
G2L["bf"]["BorderSizePixel"] = 0;
G2L["bf"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["bf"]["Image"] = [[]];
G2L["bf"]["ImageTransparency"] = 1;
G2L["bf"]["Size"] = UDim2.new(0.05, 0, 0.05, 0);
G2L["bf"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["bf"]["BackgroundTransparency"] = 1;
G2L["bf"]["Position"] = UDim2.new(0.03952, 0, 0.20991, 0);


-- StarterGui.Novium.main.windows.utils.window.about.ScrollingFrame.Frame
G2L["c0"] = Instance.new("ImageButton", G2L["af"]);
G2L["c0"]["Active"] = false;
G2L["c0"]["BorderSizePixel"] = 0;
G2L["c0"]["ScaleType"] = Enum.ScaleType.Crop;
G2L["c0"]["ImageTransparency"] = 0.5;
G2L["c0"]["BackgroundTransparency"] = 0.6;
G2L["c0"]["BackgroundColor3"] = Color3.fromRGB(6767, 6767, 6767);
G2L["c0"]["Selectable"] = false;
G2L["c0"]["Image"] = [[]];
G2L["c0"]["ImageTransparency"] = 1;
G2L["c0"]["Size"] = UDim2.new(0.47, 0, 0.5, 0);
G2L["c0"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["c0"]["Name"] = [[Frame]];
G2L["c0"]["Position"] = UDim2.new(0.024, 0, 1.04, 0);


-- StarterGui.Novium.main.windows.utils.window.about.ScrollingFrame.Frame.UICorner
G2L["c1"] = Instance.new("UICorner", G2L["c0"]);
G2L["c1"]["CornerRadius"] = UDim.new(0.03, 0);


-- StarterGui.Novium.main.windows.utils.window.about.ScrollingFrame.Frame.UIGradient
G2L["c2"] = Instance.new("UIGradient", G2L["c0"]);
G2L["c2"]["Color"] = ColorSequence.new{ColorSequenceKeypoint.new(0.000, Color3.fromRGB(40, 40, 46)),ColorSequenceKeypoint.new(1.000, Color3.fromRGB(16, 16, 20))};


-- StarterGui.Novium.main.windows.utils.window.about.ScrollingFrame.Frame.TextLabel
G2L["c3"] = Instance.new("TextLabel", G2L["c0"]);
G2L["c3"]["TextWrapped"] = true;
G2L["c3"]["BorderSizePixel"] = 0;
G2L["c3"]["TextSize"] = 14;
G2L["c3"]["TextXAlignment"] = Enum.TextXAlignment.Left;
G2L["c3"]["TextTransparency"] = 0.3;
G2L["c3"]["TextScaled"] = true;
G2L["c3"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["c3"]["FontFace"] = Font.new([[rbxasset://fonts/families/GothamSSm.json]], Enum.FontWeight.Bold, Enum.FontStyle.Normal);
G2L["c3"]["TextColor3"] = Color3.fromRGB(255, 255, 255);
G2L["c3"]["BackgroundTransparency"] = 1;
G2L["c3"]["Size"] = UDim2.new(0.5, 0, 0.10827, 0);
G2L["c3"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["c3"]["Text"] = [[Discord]];
G2L["c3"]["Position"] = UDim2.new(0.04224, 0, 0.07923, 0);


-- StarterGui.Novium.main.windows.utils.window.about.ScrollingFrame.Frame.TextLabel
G2L["c4"] = Instance.new("TextLabel", G2L["c0"]);
G2L["c4"]["TextWrapped"] = true;
G2L["c4"]["BorderSizePixel"] = 0;
G2L["c4"]["TextSize"] = 14;
G2L["c4"]["TextXAlignment"] = Enum.TextXAlignment.Left;
G2L["c4"]["TextTransparency"] = 0.1;
G2L["c4"]["TextScaled"] = true;
G2L["c4"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["c4"]["FontFace"] = Font.new([[rbxasset://fonts/families/GothamSSm.json]], Enum.FontWeight.Bold, Enum.FontStyle.Normal);
G2L["c4"]["TextColor3"] = Color3.fromRGB(255, 255, 255);
G2L["c4"]["BackgroundTransparency"] = 1;
G2L["c4"]["Size"] = UDim2.new(0.57039, 0, 0.13755, 0);
G2L["c4"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["c4"]["Text"] = [[Novium]];
G2L["c4"]["Position"] = UDim2.new(0.04224, 0, 0.71508, 0);


-- StarterGui.Novium.main.windows.utils.window.about.ScrollingFrame.Frame.TextLabel
G2L["c5"] = Instance.new("TextLabel", G2L["c0"]);
G2L["c5"]["TextWrapped"] = true;
G2L["c5"]["BorderSizePixel"] = 0;
G2L["c5"]["TextSize"] = 14;
G2L["c5"]["TextXAlignment"] = Enum.TextXAlignment.Left;
G2L["c5"]["TextTransparency"] = 0.3;
G2L["c5"]["TextScaled"] = true;
G2L["c5"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["c5"]["FontFace"] = Font.new([[rbxasset://fonts/families/GothamSSm.json]], Enum.FontWeight.Bold, Enum.FontStyle.Normal);
G2L["c5"]["TextColor3"] = Color3.fromRGB(255, 255, 255);
G2L["c5"]["BackgroundTransparency"] = 1;
G2L["c5"]["Size"] = UDim2.new(0.517, 0, 0.065, 0);
G2L["c5"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["c5"]["Text"] = [[.gg/AgME4JQdxB]];
G2L["c5"]["Position"] = UDim2.new(0.04224, 0, 0.84895, 0);


-- StarterGui.Novium.main.windows.utils.window.about.ScrollingFrame.Frame.copydiscord
G2L["c6"] = Instance.new("ImageButton", G2L["c0"]);
G2L["c6"]["SizeConstraint"] = Enum.SizeConstraint.RelativeYY;
G2L["c6"]["BorderSizePixel"] = 0;
G2L["c6"]["ImageTransparency"] = 0.7;
G2L["c6"]["BackgroundTransparency"] = 1;
G2L["c6"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["c6"]["Image"] = ic("copy", [[rbxassetid://10709812159]]); -- Lucide copy
G2L["c6"]["Size"] = UDim2.new(0.1, 0, 0.1, 0);
G2L["c6"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["c6"]["Name"] = [[copydiscord]];
G2L["c6"]["Position"] = UDim2.new(0.86163, 0, 0.07948, 0);


-- StarterGui.Novium.main.windows.utils.window.about.ScrollingFrame.Frame
G2L["c7"] = Instance.new("Frame", G2L["af"]);
G2L["c7"]["BorderSizePixel"] = 0;
G2L["c7"]["BackgroundColor3"] = Color3.fromRGB(101, 101, 101);
G2L["c7"]["ClipsDescendants"] = true;
G2L["c7"]["Size"] = UDim2.new(0.47, 0, 0.5, 0);
G2L["c7"]["Position"] = UDim2.new(0.504, 0, 1.04, 0);
G2L["c7"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["c7"]["BackgroundTransparency"] = 0.55;


-- StarterGui.Novium.main.windows.utils.window.about.ScrollingFrame.Frame.ImageLabel
G2L["c8"] = Instance.new("ImageLabel", G2L["c7"]);
G2L["c8"]["BorderSizePixel"] = 0;
G2L["c8"]["ScaleType"] = Enum.ScaleType.Crop;
G2L["c8"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["c8"]["ResampleMode"] = Enum.ResamplerMode.Pixelated;
G2L["c8"]["Image"] = [[]];
G2L["c8"]["Size"] = UDim2.new(1, 0, 1, 0);
G2L["c8"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["c8"]["BackgroundTransparency"] = 1;


-- StarterGui.Novium.main.windows.utils.window.about.ScrollingFrame.Frame.ImageLabel.UIGradient
G2L["c9"] = Instance.new("UIGradient", G2L["c7"]);
G2L["c9"]["Rotation"] = 90;
G2L["c9"]["Transparency"] = NumberSequence.new{NumberSequenceKeypoint.new(0.000, 0.65),NumberSequenceKeypoint.new(1.000, 0.65)};
G2L["c9"]["Color"] = ColorSequence.new{ColorSequenceKeypoint.new(0.000, Color3.fromRGB(40, 40, 46)),ColorSequenceKeypoint.new(1.000, Color3.fromRGB(16, 16, 20))};


-- StarterGui.Novium.main.windows.utils.window.about.ScrollingFrame.Frame.ImageLabel.UICorner
G2L["ca"] = Instance.new("UICorner", G2L["c7"]);
G2L["ca"]["CornerRadius"] = UDim.new(0.03, 0);


-- StarterGui.Novium.main.windows.utils.window.about.ScrollingFrame.Frame.TextLabel
G2L["cb"] = Instance.new("TextLabel", G2L["c7"]);
G2L["cb"]["TextWrapped"] = true;
G2L["cb"]["BorderSizePixel"] = 0;
G2L["cb"]["TextSize"] = 14;
G2L["cb"]["TextXAlignment"] = Enum.TextXAlignment.Left;
G2L["cb"]["TextTransparency"] = 0.3;
G2L["cb"]["TextScaled"] = true;
G2L["cb"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["cb"]["FontFace"] = Font.new([[rbxasset://fonts/families/GothamSSm.json]], Enum.FontWeight.Bold, Enum.FontStyle.Normal);
G2L["cb"]["TextColor3"] = Color3.fromRGB(255, 255, 255);
G2L["cb"]["BackgroundTransparency"] = 1;
G2L["cb"]["Size"] = UDim2.new(0.5, 0, 0.10827, 0);
G2L["cb"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["cb"]["Text"] = [[Youtube]];
G2L["cb"]["Position"] = UDim2.new(0.04224, 0, 0.07923, 0);


-- StarterGui.Novium.main.windows.utils.window.about.ScrollingFrame.Frame.TextLabel
G2L["cc"] = Instance.new("TextLabel", G2L["c7"]);
G2L["cc"]["TextWrapped"] = true;
G2L["cc"]["BorderSizePixel"] = 0;
G2L["cc"]["TextSize"] = 14;
G2L["cc"]["TextXAlignment"] = Enum.TextXAlignment.Left;
G2L["cc"]["TextTransparency"] = 0.1;
G2L["cc"]["TextScaled"] = true;
G2L["cc"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["cc"]["FontFace"] = Font.new([[rbxasset://fonts/families/GothamSSm.json]], Enum.FontWeight.Bold, Enum.FontStyle.Normal);
G2L["cc"]["TextColor3"] = Color3.fromRGB(255, 255, 255);
G2L["cc"]["BackgroundTransparency"] = 1;
G2L["cc"]["Size"] = UDim2.new(0.51689, 0, 0.13755, 0);
G2L["cc"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["cc"]["Text"] = [[Novium - Team dev]];
G2L["cc"]["Position"] = UDim2.new(0.04224, 0, 0.71508, 0);


-- StarterGui.Novium.main.windows.utils.window.about.ScrollingFrame.Frame.TextLabel
G2L["cd"] = Instance.new("TextLabel", G2L["c7"]);
G2L["cd"]["TextWrapped"] = true;
G2L["cd"]["BorderSizePixel"] = 0;
G2L["cd"]["TextSize"] = 14;
G2L["cd"]["TextXAlignment"] = Enum.TextXAlignment.Left;
G2L["cd"]["TextTransparency"] = 0.3;
G2L["cd"]["TextScaled"] = true;
G2L["cd"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["cd"]["FontFace"] = Font.new([[rbxasset://fonts/families/GothamSSm.json]], Enum.FontWeight.Bold, Enum.FontStyle.Normal);
G2L["cd"]["TextColor3"] = Color3.fromRGB(255, 255, 255);
G2L["cd"]["BackgroundTransparency"] = 1;
G2L["cd"]["Size"] = UDim2.new(0.517, 0, 0.065, 0);
G2L["cd"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["cd"]["Text"] = [[@Miller]];
G2L["cd"]["Position"] = UDim2.new(0.04224, 0, 0.84895, 0);


-- StarterGui.Novium.main.windows.utils.window.about.ScrollingFrame.Frame.robloxicon
G2L["ce"] = Instance.new("ImageButton", G2L["c7"]);
G2L["ce"]["SizeConstraint"] = Enum.SizeConstraint.RelativeYY;
G2L["ce"]["BorderSizePixel"] = 0;
G2L["ce"]["ImageTransparency"] = 1;
G2L["ce"]["BackgroundTransparency"] = 1;
G2L["ce"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["ce"]["Image"] = [[]];
G2L["ce"]["Size"] = UDim2.new(0.1, 0, 0.1, 0);
G2L["ce"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["ce"]["Name"] = [[youtubeIconButton]];
G2L["ce"]["Position"] = UDim2.new(0.86163, 0, 0.07948, 0);


-- YouTube mark (native Roblox UI, no external image/background)
G2L["youtubeMark"] = Instance.new("Frame", G2L["c7"]);
G2L["youtubeMark"]["Name"] = [[youtubeMark]];
G2L["youtubeMark"]["AnchorPoint"] = Vector2.new(0.5, 0.5);
G2L["youtubeMark"]["Position"] = UDim2.new(0.87, 0, 0.15, 0);
G2L["youtubeMark"]["Size"] = UDim2.new(0.12, 0, 0.12, 0);
G2L["youtubeMark"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["youtubeMark"]["BackgroundTransparency"] = 0.08;
G2L["youtubeMark"]["BorderSizePixel"] = 0;
G2L["youtubeMark"]["ZIndex"] = 5;
G2L["youtubeMarkCorner"] = Instance.new("UICorner", G2L["youtubeMark"]);
G2L["youtubeMarkCorner"]["CornerRadius"] = UDim.new(0.35, 0);

G2L["youtubePlay"] = Instance.new("TextLabel", G2L["youtubeMark"]);
G2L["youtubePlay"]["BackgroundTransparency"] = 1;
G2L["youtubePlay"]["Size"] = UDim2.new(1, 0, 1, 0);
G2L["youtubePlay"]["Position"] = UDim2.new(0, 0, 0, 0);
G2L["youtubePlay"]["Text"] = [[▶]];
G2L["youtubePlay"]["TextColor3"] = Color3.fromRGB(83, 62, 130);
G2L["youtubePlay"]["Font"] = Enum.Font.GothamBold;
G2L["youtubePlay"]["TextScaled"] = true;
G2L["youtubePlay"]["ZIndex"] = 6;

-- StarterGui.Novium.main.windows.utils.window.UIGradient
G2L["cf"] = Instance.new("UIGradient", G2L["93"]);
G2L["cf"]["Rotation"] = 53;
G2L["cf"]["Color"] = ColorSequence.new{ColorSequenceKeypoint.new(0.000, Color3.fromRGB(255, 255, 255)),ColorSequenceKeypoint.new(1.000, Color3.fromRGB(130, 130, 130))};


-- StarterGui.Novium.main.windows.utils.window.UIStroke
G2L["d0"] = Instance.new("UIStroke", G2L["93"]);
G2L["d0"]["Transparency"] = 0.5;
G2L["d0"]["Color"] = Color3.fromRGB(255, 255, 255);
G2L["d0"]["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border;
G2L["d0"]["BorderStrokePosition"] = Enum.BorderStrokePosition.Inner;


-- StarterGui.Novium.main.windows.utils.window.UIStroke.UIGradient
G2L["d1"] = Instance.new("UIGradient", G2L["d0"]);
G2L["d1"]["Rotation"] = -106;
G2L["d1"]["Transparency"] = NumberSequence.new{NumberSequenceKeypoint.new(0.000, 0.6),NumberSequenceKeypoint.new(1.000, 0.6)};
G2L["d1"]["Color"] = ColorSequence.new{ColorSequenceKeypoint.new(0.000, Color3.fromRGB(255, 255, 255)),ColorSequenceKeypoint.new(1.000, Color3.fromRGB(87, 87, 87))};


-- StarterGui.Novium.main.windows.utils.window.decor
G2L["d2"] = Instance.new("ImageLabel", G2L["93"]);
G2L["d2"]["ZIndex"] = 0;
G2L["d2"]["BorderSizePixel"] = 0;
G2L["d2"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["d2"]["ImageTransparency"] = 0.93;
G2L["d2"]["AnchorPoint"] = Vector2.new(0.5, 0.5);
G2L["d2"]["Image"] = [[rbxassetid://96722461967569]];
G2L["d2"]["Size"] = UDim2.new(1.05, 0, 1, 0);
G2L["d2"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["d2"]["BackgroundTransparency"] = 1;
G2L["d2"]["Name"] = [[decor]];
G2L["d2"]["Position"] = UDim2.new(0.5, 0, 0.5, 0);


-- StarterGui.Novium.main.windows.utils.songlist
G2L["d3"] = Instance.new("CanvasGroup", G2L["92"]);
G2L["d3"]["BorderSizePixel"] = 0;
G2L["d3"]["BackgroundColor3"] = Color3.fromRGB(16, 16, 20);
G2L["d3"]["Size"] = UDim2.new(0.3172, 0, 0.74617, 0);
G2L["d3"]["Position"] = UDim2.new(0.68, 0, 0.018, 0);
G2L["d3"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["d3"]["Name"] = [[songlist]];
G2L["d3"]["BackgroundTransparency"] = 0.8;


-- StarterGui.Novium.main.windows.utils.songlist.UICorner
G2L["d4"] = Instance.new("UICorner", G2L["d3"]);
G2L["d4"]["CornerRadius"] = UDim.new(0.08, 0);


-- StarterGui.Novium.main.windows.utils.songlist.TextLabel
G2L["d5"] = Instance.new("TextLabel", G2L["d3"]);
G2L["d5"]["TextWrapped"] = true;
G2L["d5"]["BorderSizePixel"] = 0;
G2L["d5"]["TextSize"] = 14;
G2L["d5"]["TextXAlignment"] = Enum.TextXAlignment.Left;
G2L["d5"]["TextTransparency"] = 0.5;
G2L["d5"]["TextScaled"] = true;
G2L["d5"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["d5"]["FontFace"] = Font.new([[rbxasset://fonts/families/GothamSSm.json]], Enum.FontWeight.SemiBold, Enum.FontStyle.Normal);
G2L["d5"]["TextColor3"] = Color3.fromRGB(255, 255, 255);
G2L["d5"]["BackgroundTransparency"] = 1;
G2L["d5"]["Size"] = UDim2.new(0.5, 0, 0.04138, 0);
G2L["d5"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["d5"]["Text"] = [[Music Player]];
G2L["d5"]["Position"] = UDim2.new(0.07926, 0, 0.05633, 0);


-- StarterGui.Novium.main.windows.utils.songlist.TextLabel
G2L["d6"] = Instance.new("TextLabel", G2L["d3"]);
G2L["d6"]["TextWrapped"] = true;
G2L["d6"]["BorderSizePixel"] = 0;
G2L["d6"]["TextSize"] = 14;
G2L["d6"]["TextXAlignment"] = Enum.TextXAlignment.Left;
G2L["d6"]["TextTransparency"] = 0.3;
G2L["d6"]["TextScaled"] = true;
G2L["d6"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["d6"]["FontFace"] = Font.new([[rbxasset://fonts/families/GothamSSm.json]], Enum.FontWeight.Bold, Enum.FontStyle.Normal);
G2L["d6"]["TextColor3"] = Color3.fromRGB(255, 255, 255);
G2L["d6"]["BackgroundTransparency"] = 1;
G2L["d6"]["Size"] = UDim2.new(0.5, 0, 0.07, 0);
G2L["d6"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["d6"]["Text"] = [[Your Songs]];
G2L["d6"]["Position"] = UDim2.new(0.07926, 0, 0.1006, 0);


-- StarterGui.Novium.main.windows.utils.songlist.songs
G2L["d7"] = Instance.new("ScrollingFrame", G2L["d3"]);
G2L["d7"]["Active"] = true;
G2L["d7"]["BorderSizePixel"] = 0;
G2L["d7"]["Name"] = [[songs]];
G2L["d7"]["ScrollBarImageTransparency"] = 0.5;
G2L["d7"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["d7"]["Size"] = UDim2.new(0.88074, 0, 0.8, 0);
G2L["d7"]["ScrollBarImageColor3"] = Color3.fromRGB(16, 16, 20);
G2L["d7"]["Position"] = UDim2.new(0.07926, 0, 0.2, 0);
G2L["d7"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["d7"]["BackgroundTransparency"] = 1;
G2L['d7'].VerticalScrollBarPosition=Enum.VerticalScrollBarPosition.Right

-- StarterGui.Novium.main.windows.utils.songlist.songs.songslayout
G2L["d8"] = Instance.new("UIListLayout", G2L["d7"]);
G2L["d8"]["Padding"] = UDim.new(0.02, 0);
G2L["d8"]["Name"] = [[songslayout]];


-- StarterGui.Novium.main.windows.utils.songlist.UIStroke
G2L["d9"] = Instance.new("UIStroke", G2L["d3"]);
G2L["d9"]["Transparency"] = 0.5;
G2L["d9"]["Color"] = Color3.fromRGB(255, 255, 255);
G2L["d9"]["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border;
G2L["d9"]["BorderStrokePosition"] = Enum.BorderStrokePosition.Inner;


-- StarterGui.Novium.main.windows.utils.songlist.UIStroke.UIGradient
G2L["da"] = Instance.new("UIGradient", G2L["d9"]);
G2L["da"]["Rotation"] = -106;
G2L["da"]["Transparency"] = NumberSequence.new{NumberSequenceKeypoint.new(0.000, 0.6),NumberSequenceKeypoint.new(1.000, 0.6)};
G2L["da"]["Color"] = ColorSequence.new{ColorSequenceKeypoint.new(0.000, Color3.fromRGB(255, 255, 255)),ColorSequenceKeypoint.new(1.000, Color3.fromRGB(87, 87, 87))};


-- StarterGui.Novium.main.windows.utils.songlist.UIGradient
G2L["db"] = Instance.new("UIGradient", G2L["d3"]);
G2L["db"]["Rotation"] = 53;
G2L["db"]["Color"] = ColorSequence.new{ColorSequenceKeypoint.new(0.000, Color3.fromRGB(255, 255, 255)),ColorSequenceKeypoint.new(1.000, Color3.fromRGB(130, 130, 130))};


-- StarterGui.Novium.main.windows.utils.songlist.decor
G2L["dc"] = Instance.new("ImageLabel", G2L["d3"]);
G2L["dc"]["ZIndex"] = 0;
G2L["dc"]["BorderSizePixel"] = 0;
G2L["dc"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["dc"]["ImageTransparency"] = 0.93;
G2L["dc"]["AnchorPoint"] = Vector2.new(0.5, 0.5);
G2L["dc"]["Image"] = [[rbxassetid://96722461967569]];
G2L["dc"]["Size"] = UDim2.new(1.05, 0, 1, 0);
G2L["dc"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["dc"]["BackgroundTransparency"] = 1;
G2L["dc"]["Name"] = [[decor]];
G2L["dc"]["Position"] = UDim2.new(0.5, 0, 0.5, 0);


-- StarterGui.Novium.main.windows.utils.songlist.TextLabel
G2L["dd"] = Instance.new("TextLabel", G2L["d3"]);
G2L["dd"]["TextWrapped"] = true;
G2L["dd"]["BorderSizePixel"] = 0;
G2L["dd"]["TextSize"] = 14;
G2L["dd"]["TextXAlignment"] = Enum.TextXAlignment.Right;
G2L["dd"]["TextTransparency"] = 0.3;
G2L["dd"]["TextScaled"] = true;
G2L["dd"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["dd"]["FontFace"] = Font.new([[rbxasset://fonts/families/GothamSSm.json]], Enum.FontWeight.Regular, Enum.FontStyle.Normal);
G2L["dd"]["TextColor3"] = Color3.fromRGB(255, 255, 255);
G2L["dd"]["BackgroundTransparency"] = 1;
G2L["dd"]["Size"] = UDim2.new(0.5, 0, 0.03, 0);
G2L["dd"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["dd"]["Text"] = [[Workspace/songs]];
G2L["dd"]["Position"] = UDim2.new(0.44563, 0, 0.0484, 0);


-- StarterGui.Novium.main.windows.utils.music
G2L["de"] = Instance.new("CanvasGroup", G2L["92"]);
G2L["de"]["BorderSizePixel"] = 0;
G2L["de"]["BackgroundColor3"] = Color3.fromRGB(16, 16, 20);
G2L["de"]["Size"] = UDim2.new(0.3172, 0, 0.17156, 0);
G2L["de"]["Position"] = UDim2.new(0.68, 0, 0.802, 0);
G2L["de"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["de"]["Name"] = [[music]];
G2L["de"]["BackgroundTransparency"] = 0.8;


-- StarterGui.Novium.main.windows.utils.music.UICorner
G2L["df"] = Instance.new("UICorner", G2L["de"]);
G2L["df"]["CornerRadius"] = UDim.new(0.29, 0);


-- StarterGui.Novium.main.windows.utils.music.songname
G2L["e0"] = Instance.new("TextLabel", G2L["de"]);
G2L["e0"]["TextWrapped"] = true;
G2L["e0"]["BorderSizePixel"] = 0;
G2L["e0"]["TextSize"] = 14;
G2L["e0"]["TextXAlignment"] = Enum.TextXAlignment.Left;
G2L["e0"]["TextTransparency"] = 0.3;
G2L["e0"]["TextScaled"] = true;
G2L["e0"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["e0"]["FontFace"] = Font.new([[rbxasset://fonts/families/GothamSSm.json]], Enum.FontWeight.Bold, Enum.FontStyle.Normal);
G2L["e0"]["TextColor3"] = Color3.fromRGB(255, 255, 255);
G2L["e0"]["BackgroundTransparency"] = 1;
G2L["e0"]["AnchorPoint"] = Vector2.new(0.5, 0.5);
G2L["e0"]["Size"] = UDim2.new(0.7034, 0, 0.35, 0);
G2L["e0"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["e0"]["Text"] = [[None Playing]];
G2L["e0"]["Name"] = [[songname]];
G2L["e0"]["Position"] = UDim2.new(0.42639, 0, 0.59532, 0);


-- StarterGui.Novium.main.windows.utils.music.TextLabel
G2L["e1"] = Instance.new("TextLabel", G2L["de"]);
G2L["e1"]["TextWrapped"] = true;
G2L["e1"]["BorderSizePixel"] = 0;
G2L["e1"]["TextSize"] = 14;
G2L["e1"]["TextXAlignment"] = Enum.TextXAlignment.Left;
G2L["e1"]["TextTransparency"] = 0.6;
G2L["e1"]["TextScaled"] = true;
G2L["e1"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["e1"]["FontFace"] = Font.new([[rbxasset://fonts/families/GothamSSm.json]], Enum.FontWeight.SemiBold, Enum.FontStyle.Normal);
G2L["e1"]["TextColor3"] = Color3.fromRGB(255, 255, 255);
G2L["e1"]["BackgroundTransparency"] = 1;
G2L["e1"]["AnchorPoint"] = Vector2.new(0.5, 0.5);
G2L["e1"]["Size"] = UDim2.new(0.703, 0, 0.2, 0);
G2L["e1"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["e1"]["Text"] = [[Playing]];
G2L["e1"]["Position"] = UDim2.new(0.42639, 0, 0.3153, 0);


-- StarterGui.Novium.main.windows.utils.music.musicplay
G2L["e2"] = Instance.new("ImageButton", G2L["de"]);
G2L["e2"]["SizeConstraint"] = Enum.SizeConstraint.RelativeYY;
G2L["e2"]["BorderSizePixel"] = 0;
G2L["e2"]["ImageTransparency"] = 0.5;
G2L["e2"]["BackgroundTransparency"] = 1;
G2L["e2"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["e2"]["AnchorPoint"] = Vector2.new(0, 0.5);
G2L["e2"]["Image"] = ic("play", [[rbxassetid://10734923549]]); -- Lucide play
G2L["e2"]["Size"] = UDim2.new(0.3, 0, 0.35, 0);
G2L["e2"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["e2"]["Name"] = [[musicplay]];
G2L["e2"]["Position"] = UDim2.new(0.824, 0, 0.5, 0);


-- StarterGui.Novium.main.windows.utils.music.UIGradient
G2L["e3"] = Instance.new("UIGradient", G2L["de"]);
G2L["e3"]["Rotation"] = 53;
G2L["e3"]["Color"] = ColorSequence.new{ColorSequenceKeypoint.new(0.000, Color3.fromRGB(255, 255, 255)),ColorSequenceKeypoint.new(1.000, Color3.fromRGB(130, 130, 130))};


-- StarterGui.Novium.main.windows.utils.music.UIStroke
G2L["e4"] = Instance.new("UIStroke", G2L["de"]);
G2L["e4"]["Transparency"] = 0.5;
G2L["e4"]["Color"] = Color3.fromRGB(255, 255, 255);
G2L["e4"]["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border;
G2L["e4"]["BorderStrokePosition"] = Enum.BorderStrokePosition.Inner;


-- StarterGui.Novium.main.windows.utils.music.UIStroke.UIGradient
G2L["e5"] = Instance.new("UIGradient", G2L["e4"]);
G2L["e5"]["Rotation"] = -106;
G2L["e5"]["Transparency"] = NumberSequence.new{NumberSequenceKeypoint.new(0.000, 0.6),NumberSequenceKeypoint.new(1.000, 0.6)};
G2L["e5"]["Color"] = ColorSequence.new{ColorSequenceKeypoint.new(0.000, Color3.fromRGB(255, 255, 255)),ColorSequenceKeypoint.new(1.000, Color3.fromRGB(87, 87, 87))};


-- StarterGui.Novium.main.windows.utils.music.decor
G2L["e6"] = Instance.new("ImageLabel", G2L["de"]);
G2L["e6"]["BorderSizePixel"] = 0;
G2L["e6"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["e6"]["ImageTransparency"] = 0.93;
G2L["e6"]["AnchorPoint"] = Vector2.new(0.5, 0.5);
G2L["e6"]["Image"] = [[rbxassetid://96722461967569]];
G2L["e6"]["Size"] = UDim2.new(1.05, 0, 1, 0);
G2L["e6"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["e6"]["BackgroundTransparency"] = 1;
G2L["e6"]["Name"] = [[decor]];
G2L["e6"]["Position"] = UDim2.new(0.5, 0, 0.5, 0);


-- StarterGui.Novium.main.windows.utils.utilities
G2L["e7"] = Instance.new("CanvasGroup", G2L["92"]);
G2L["e7"]["BorderSizePixel"] = 0;
G2L["e7"]["BackgroundColor3"] = Color3.fromRGB(24, 24, 28);
G2L["e7"]["Size"] = UDim2.new(0.6, 0, 0.17156, 0);
G2L["e7"]["Position"] = UDim2.new(0.06416, 0, 0.80166, 0);
G2L["e7"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["e7"]["Name"] = [[utilities]];
G2L["e7"]["BackgroundTransparency"] = 0.8;


-- StarterGui.Novium.main.windows.utils.utilities.UICorner
G2L["e8"] = Instance.new("UICorner", G2L["e7"]);
G2L["e8"]["CornerRadius"] = UDim.new(0.29, 0);


-- StarterGui.Novium.main.windows.utils.utilities.main
G2L["e9"] = Instance.new("TextButton", G2L["e7"]);
G2L["e9"]["BorderSizePixel"] = 0;
G2L["e9"]["TextSize"] = 14;
G2L["e9"]["TextColor3"] = Color3.fromRGB(0, 0, 0);
G2L["e9"]["BackgroundColor3"] = Color3.fromRGB(0, 0, 0);
G2L["e9"]["FontFace"] = Font.new([[rbxasset://fonts/families/SourceSansPro.json]], Enum.FontWeight.Regular, Enum.FontStyle.Normal);
G2L["e9"]["AnchorPoint"] = Vector2.new(0, 0.5);
G2L["e9"]["BackgroundTransparency"] = 0.8;
G2L["e9"]["Size"] = UDim2.new(0.4, 0, 0.6, 0);
G2L["e9"]["LayoutOrder"] = 1;
G2L["e9"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["e9"]["Text"] = [[]];
G2L["e9"]["Name"] = [[main]];
G2L["e9"]["Position"] = UDim2.new(0.03005, 0, 0.51413, 0);


-- StarterGui.Novium.main.windows.utils.utilities.main.UICorner
G2L["ea"] = Instance.new("UICorner", G2L["e9"]);
G2L["ea"]["CornerRadius"] = UDim.new(0.29, 0);


-- StarterGui.Novium.main.windows.utils.utilities.main.ImageLabel
G2L["eb"] = Instance.new("ImageLabel", G2L["e9"]);
G2L["eb"]["SizeConstraint"] = Enum.SizeConstraint.RelativeYY;
G2L["eb"]["BorderSizePixel"] = 0;
G2L["eb"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["eb"]["ImageTransparency"] = 0.3;
G2L["eb"]["AnchorPoint"] = Vector2.new(0, 0.5);
G2L["eb"]["Image"] = ic("house", [[rbxassetid://10723407389]]); -- Lucide home
G2L["eb"]["Size"] = UDim2.new(0.45, 0, 0.45, 0);
G2L["eb"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["eb"]["BackgroundTransparency"] = 1;
G2L["eb"]["Position"] = UDim2.new(0.06, 0, 0.5, 0);
G2L["eb"]["ScaleType"] = Enum.ScaleType.Fit;


-- StarterGui.Novium.main.windows.utils.utilities.main.TextLabel
G2L["ec"] = Instance.new("TextLabel", G2L["e9"]);
G2L["ec"]["TextWrapped"] = true;
G2L["ec"]["BorderSizePixel"] = 0;
G2L["ec"]["TextSize"] = 14;
G2L["ec"]["TextTransparency"] = 0.5;
G2L["ec"]["TextScaled"] = true;
G2L["ec"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["ec"]["FontFace"] = Font.new([[rbxasset://fonts/families/GothamSSm.json]], Enum.FontWeight.Medium, Enum.FontStyle.Normal);
G2L["ec"]["TextColor3"] = Color3.fromRGB(255, 255, 255);
G2L["ec"]["BackgroundTransparency"] = 1;
G2L["ec"]["Size"] = UDim2.new(0.7, 0, 0.4, 0);
G2L["ec"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["ec"]["Text"] = [[Main]];
G2L["ec"]["Position"] = UDim2.new(0.20368, 0, 0.3182, 0);


-- StarterGui.Novium.main.windows.utils.utilities.settings
G2L["ed"] = Instance.new("TextButton", G2L["e7"]);
G2L["ed"]["BorderSizePixel"] = 0;
G2L["ed"]["TextSize"] = 14;
G2L["ed"]["TextColor3"] = Color3.fromRGB(0, 0, 0);
G2L["ed"]["BackgroundColor3"] = Color3.fromRGB(0, 0, 0);
G2L["ed"]["FontFace"] = Font.new([[rbxasset://fonts/families/SourceSansPro.json]], Enum.FontWeight.Regular, Enum.FontStyle.Normal);
G2L["ed"]["AnchorPoint"] = Vector2.new(0, 0.5);
G2L["ed"]["BackgroundTransparency"] = 0.8;
G2L["ed"]["Size"] = UDim2.new(0.4, 0, 0.6, 0);
G2L["ed"]["LayoutOrder"] = 2;
G2L["ed"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["ed"]["Text"] = [[]];
G2L["ed"]["Name"] = [[settings]];
G2L["ed"]["Position"] = UDim2.new(0.44494, 0, 0.5, 0);


-- StarterGui.Novium.main.windows.utils.utilities.settings.UICorner
G2L["ee"] = Instance.new("UICorner", G2L["ed"]);
G2L["ee"]["CornerRadius"] = UDim.new(0.29, 0);


-- StarterGui.Novium.main.windows.utils.utilities.settings.ImageLabel
G2L["ef"] = Instance.new("ImageLabel", G2L["ed"]);
G2L["ef"]["SizeConstraint"] = Enum.SizeConstraint.RelativeYY;
G2L["ef"]["BorderSizePixel"] = 0;
G2L["ef"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["ef"]["ImageTransparency"] = 0.5;
G2L["ef"]["AnchorPoint"] = Vector2.new(0, 0.5);
G2L["ef"]["Image"] = ic("settings", [[rbxassetid://10734950309]]); -- Lucide settings
G2L["ef"]["Size"] = UDim2.new(0.45, 0, 0.45, 0);
G2L["ef"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["ef"]["BackgroundTransparency"] = 1;
G2L["ef"]["Position"] = UDim2.new(0.06, 0, 0.5, 0);


-- StarterGui.Novium.main.windows.utils.utilities.settings.TextLabel
G2L["f0"] = Instance.new("TextLabel", G2L["ed"]);
G2L["f0"]["TextWrapped"] = true;
G2L["f0"]["BorderSizePixel"] = 0;
G2L["f0"]["TextSize"] = 14;
G2L["f0"]["TextScaled"] = true;
G2L["f0"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["f0"]["FontFace"] = Font.new([[rbxasset://fonts/families/GothamSSm.json]], Enum.FontWeight.Medium, Enum.FontStyle.Normal);
G2L["f0"]["TextColor3"] = Color3.fromRGB(255, 255, 255);
G2L["f0"]["BackgroundTransparency"] = 1;
G2L["f0"]["Size"] = UDim2.new(0.7, 0, 0.4, 0);
G2L["f0"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["f0"]["Text"] = [[Settings]];
G2L["f0"]["Position"] = UDim2.new(0.20368, 0, 0.3182, 0);


-- StarterGui.Novium.main.windows.utils.utilities.about
G2L["f1"] = Instance.new("TextButton", G2L["e7"]);
G2L["f1"]["SizeConstraint"] = Enum.SizeConstraint.RelativeYY;
G2L["f1"]["BorderSizePixel"] = 0;
G2L["f1"]["TextSize"] = 14;
G2L["f1"]["TextColor3"] = Color3.fromRGB(0, 0, 0);
G2L["f1"]["BackgroundColor3"] = Color3.fromRGB(0, 0, 0);
G2L["f1"]["FontFace"] = Font.new([[rbxasset://fonts/families/SourceSansPro.json]], Enum.FontWeight.Regular, Enum.FontStyle.Normal);
G2L["f1"]["AnchorPoint"] = Vector2.new(0, 0.5);
G2L["f1"]["BackgroundTransparency"] = 0.8;
G2L["f1"]["Size"] = UDim2.new(0.6, 0, 0.6, 0);
G2L["f1"]["LayoutOrder"] = 3;
G2L["f1"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["f1"]["Text"] = [[]];
G2L["f1"]["Name"] = [[about]];
G2L["f1"]["Position"] = UDim2.new(0.85351, 0, 0.5, 0);


-- StarterGui.Novium.main.windows.utils.utilities.about.UICorner
G2L["f2"] = Instance.new("UICorner", G2L["f1"]);
G2L["f2"]["CornerRadius"] = UDim.new(0.29, 0);


-- StarterGui.Novium.main.windows.utils.utilities.about.ImageLabel
G2L["f3"] = Instance.new("ImageLabel", G2L["f1"]);
G2L["f3"]["SizeConstraint"] = Enum.SizeConstraint.RelativeYY;
G2L["f3"]["BorderSizePixel"] = 0;
G2L["f3"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["f3"]["AnchorPoint"] = Vector2.new(0.5, 0.5);
G2L["f3"]["Image"] = ic("info", [[rbxassetid://10723415903]]); -- Lucide info
G2L["f3"]["Size"] = UDim2.new(0.45, 0, 0.45, 0);
G2L["f3"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["f3"]["BackgroundTransparency"] = 1;
G2L["f3"]["Position"] = UDim2.new(0.5, 0, 0.5, 0);


-- StarterGui.Novium.main.windows.utils.utilities.UIGradient
G2L["f4"] = Instance.new("UIGradient", G2L["e7"]);
G2L["f4"]["Rotation"] = 53;
G2L["f4"]["Color"] = ColorSequence.new{ColorSequenceKeypoint.new(0.000, Color3.fromRGB(255, 255, 255)),ColorSequenceKeypoint.new(1.000, Color3.fromRGB(130, 130, 130))};


-- StarterGui.Novium.main.windows.utils.utilities.UIStroke
G2L["f5"] = Instance.new("UIStroke", G2L["e7"]);
G2L["f5"]["Transparency"] = 0.5;
G2L["f5"]["Color"] = Color3.fromRGB(255, 255, 255);
G2L["f5"]["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border;
G2L["f5"]["BorderStrokePosition"] = Enum.BorderStrokePosition.Inner;


-- StarterGui.Novium.main.windows.utils.utilities.UIStroke.UIGradient
G2L["f6"] = Instance.new("UIGradient", G2L["f5"]);
G2L["f6"]["Rotation"] = -106;
G2L["f6"]["Transparency"] = NumberSequence.new{NumberSequenceKeypoint.new(0.000, 0.6),NumberSequenceKeypoint.new(1.000, 0.6)};
G2L["f6"]["Color"] = ColorSequence.new{ColorSequenceKeypoint.new(0.000, Color3.fromRGB(255, 255, 255)),ColorSequenceKeypoint.new(1.000, Color3.fromRGB(87, 87, 87))};


-- StarterGui.Novium.main.windows.utils.utilities.UIListLayout
G2L["f7"] = Instance.new("UIListLayout", G2L["e7"]);
G2L["f7"]["HorizontalAlignment"] = Enum.HorizontalAlignment.Center;
G2L["f7"]["Padding"] = UDim.new(0.02, 0);
G2L["f7"]["VerticalAlignment"] = Enum.VerticalAlignment.Center;
G2L["f7"]["SortOrder"] = Enum.SortOrder.LayoutOrder;
G2L["f7"]["FillDirection"] = Enum.FillDirection.Horizontal;


-- StarterGui.Novium.main.exit
G2L["f8"] = Instance.new("TextButton", G2L["3"]);
G2L["f8"]["SizeConstraint"] = Enum.SizeConstraint.RelativeXX;
G2L["f8"]["BorderSizePixel"] = 0;
G2L["f8"]["TextTransparency"] = 1;
G2L["f8"]["TextSize"] = 14;
G2L["f8"]["TextColor3"] = Color3.fromRGB(0, 0, 0);
G2L["f8"]["BackgroundColor3"] = Color3.fromRGB(20, 20, 24);
G2L["f8"]["FontFace"] = Font.new([[rbxasset://fonts/families/SourceSansPro.json]], Enum.FontWeight.Regular, Enum.FontStyle.Normal);
G2L["f8"]["ZIndex"] = 5;
G2L["f8"]["BackgroundTransparency"] = 0.9;
G2L["f8"]["Size"] = UDim2.new(0.07, 0, 0.07, 0);
G2L["f8"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["f8"]["Name"] = [[exit]];
G2L["f8"]["Position"] = UDim2.new(0.03532, 0, 0.80696, 0);


-- StarterGui.Novium.main.exit.UICorner
G2L["f9"] = Instance.new("UICorner", G2L["f8"]);
G2L["f9"]["CornerRadius"] = UDim.new(0.45, 0);


-- StarterGui.Novium.main.exit.UIStroke
G2L["fa"] = Instance.new("UIStroke", G2L["f8"]);
G2L["fa"]["Transparency"] = 0.99;
G2L["fa"]["Thickness"] = 2;
G2L["fa"]["Color"] = Color3.fromRGB(255, 255, 255);
G2L["fa"]["ApplyStrokeMode"] = Enum.ApplyStrokeMode.Border;
G2L["fa"]["BorderStrokePosition"] = Enum.BorderStrokePosition.Inner;


-- StarterGui.Novium.main.exit.TextLabel
G2L["fb"] = Instance.new("TextLabel", G2L["f8"]);
G2L["fb"]["TextWrapped"] = true;
G2L["fb"]["BorderSizePixel"] = 0;
G2L["fb"]["TextSize"] = 14;
G2L["fb"]["TextTransparency"] = 0.2;
G2L["fb"]["TextScaled"] = true;
G2L["fb"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["fb"]["FontFace"] = Font.new([[rbxasset://fonts/families/FredokaOne.json]], Enum.FontWeight.Regular, Enum.FontStyle.Normal);
G2L["fb"]["TextColor3"] = Color3.fromRGB(255, 255, 255);
G2L["fb"]["BackgroundTransparency"] = 1;
G2L["fb"]["AnchorPoint"] = Vector2.new(0.5, 0.5);
G2L["fb"]["Size"] = UDim2.new(0.35, 0, 0.35, 0);
G2L["fb"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["fb"]["Text"] = [[X]];
G2L["fb"]["Position"] = UDim2.new(0.5, 0, 0.5, 0);


-- StarterGui.Novium.main.text
G2L["fc"] = Instance.new("TextLabel", G2L["3"]);
G2L["fc"]["TextWrapped"] = true;
G2L["fc"]["BorderSizePixel"] = 0;
G2L["fc"]["TextSize"] = 14;
G2L["fc"]["TextXAlignment"] = Enum.TextXAlignment.Right;
G2L["fc"]["TextTransparency"] = 0.3;
G2L["fc"]["TextScaled"] = true;
G2L["fc"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["fc"]["FontFace"] = Font.new([[rbxasset://fonts/families/Ubuntu.json]], Enum.FontWeight.Bold, Enum.FontStyle.Normal);
G2L["fc"]["TextColor3"] = Color3.fromRGB(255, 255, 255);
G2L["fc"]["BackgroundTransparency"] = 1;
G2L["fc"]["AnchorPoint"] = Vector2.new(1, 0.5);
G2L["fc"]["Size"] = UDim2.new(0.3, 0, 0.075, 0);
G2L["fc"]["Visible"] = false;
G2L["fc"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["fc"]["Text"] = [[Utilities]];
G2L["fc"]["Name"] = [[text]];
G2L["fc"]["Position"] = UDim2.new(1, 0, 0.5, 0);


-- StarterGui.Novium.main.ImageLabel
G2L["fd"] = Instance.new("ImageLabel", G2L["3"]);
G2L["fd"]["BorderSizePixel"] = 0;
G2L["fd"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["fd"]["ImageTransparency"] = 1;
G2L["fd"]["ImageColor3"] = Color3.fromRGB(255, 255, 255);
G2L["fd"]["Image"] = [[]];
G2L["fd"]["Size"] = UDim2.new(0.12034, 0, 0.24631, 0);
G2L["fd"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["fd"]["BackgroundTransparency"] = 1;
G2L["fd"]["Position"] = UDim2.new(0.00963, 0, 0.75369, 0);
G2L["fd"]["Visible"] = false;


-- StarterGui.Novium.main.scale
G2L["fe"] = Instance.new("UIScale", G2L["3"]);
G2L["fe"]["Name"] = [[scale]];


-- StarterGui.Novium.glowing
G2L["ff"] = Instance.new("ImageLabel", G2L["1"]);
G2L["ff"]["BorderSizePixel"] = 0;
G2L["ff"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["ff"]["ImageTransparency"] = 1;
G2L["ff"]["ImageColor3"] = Color3.fromRGB(20, 20, 24);
G2L["ff"]["Image"] = [[]];
G2L["ff"]["Size"] = UDim2.new(1, 0, 1, 0);
G2L["ff"]["Visible"] = false;
G2L["ff"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["ff"]["BackgroundTransparency"] = 1;
G2L["ff"]["Name"] = [[glowing]];


-- StarterGui.Novium.Frame
G2L["100"] = Instance.new("Frame", G2L["1"]);
G2L["100"]["ZIndex"] = 0;
G2L["100"]["BorderSizePixel"] = 0;
G2L["100"]["BackgroundColor3"] = Color3.fromRGB(51, 51, 51);
G2L["100"]["Size"] = UDim2.new(1, 0, 1, 0);
G2L["100"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["100"]["BackgroundTransparency"] = 1;


-- StarterGui.Novium.Frame.LocalScript
G2L["101"] = Instance.new("LocalScript", G2L["100"]);



-- StarterGui.Novium.Frame.UIGradient
G2L["102"] = Instance.new("UIGradient", G2L["100"]);
G2L["102"]["Color"] = ColorSequence.new{ColorSequenceKeypoint.new(0.000, Color3.fromRGB(20, 20, 24)),ColorSequenceKeypoint.new(1.000, Color3.fromRGB(40, 40, 46))};


-- StarterGui.Novium.open
G2L["103"] = Instance.new("TextButton", G2L["1"]);
G2L["103"]["SizeConstraint"] = Enum.SizeConstraint.RelativeXX;
G2L["103"]["BorderSizePixel"] = 0;
G2L["103"]["BackgroundColor3"] = Color3.fromRGB(16, 16, 20);
G2L["103"]["AnchorPoint"] = Vector2.new(0.5, 0.5);
G2L["103"]["BackgroundTransparency"] = 0.5;
G2L["103"]["Size"] = UDim2.new(0.05, 0, 0.05, 0);
G2L["103"]["ClipsDescendants"] = true;
G2L["103"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["103"]["Text"] = [[]];
G2L["103"]["Name"] = [[open]];
G2L["103"]["Position"] = UDim2.new(0.5, 0, 0.2, 0);


-- StarterGui.Novium.open.corner
G2L["104"] = Instance.new("UICorner", G2L["103"]);
G2L["104"]["Name"] = [[corner]];
G2L["104"]["CornerRadius"] = UDim.new(0.3, 0);


-- StarterGui.Novium.open.ImageLabel
G2L["105"] = Instance.new("ImageLabel", G2L["103"]);
G2L["105"]["BorderSizePixel"] = 0;
G2L["105"]["BackgroundColor3"] = Color3.fromRGB(255, 255, 255);
G2L["105"]["AnchorPoint"] = Vector2.new(0.5, 0.5);
applyLogo(G2L["105"])
G2L["105"]["ImageTransparency"] = 0;
G2L["105"]["Visible"] = true;
G2L["105"]["Size"] = UDim2.new(0.7, 0, 0.7, 0);
G2L["105"]["BorderColor3"] = Color3.fromRGB(0, 0, 0);
G2L["105"]["BackgroundTransparency"] = 1;
G2L["105"]["Position"] = UDim2.new(0.5, 0, 0.5, 0);
G2L["105"]["ScaleType"] = Enum.ScaleType.Fit;


-- StarterGui.Novium.open.UIScale
G2L["106"] = Instance.new("UIScale", G2L["103"]);



-- StarterGui.Novium.status
G2L["107"] = Instance.new("StringValue", G2L["1"]);
G2L["107"]["Name"] = [[status]];
G2L["107"]["Value"] = [[closed]];


-- StarterGui.Novium.opening
local function C_2()
local script = G2L["2"];
	local holding = false
	local ok = "yes"
	local noviumblur=Instance.new('BlurEffect',game.Lighting)
	noviumblur.Size=0
	noviumblur.Name='noviumblur'
	script.Parent.open.MouseButton1Click:Connect(function()
		if ok == "yes" and script.Parent.status.Value=='closed' then
			local ts = game:GetService('TweenService')
			if readfile('.novium/blur')=='true'then
				-- blur disabled
			-- game:GetService('TweenService'):Create(noviumblur,TweenInfo.new(0.5),{Size=20}):Play()
			end
			script.Parent.main.side.Interactable=false
			for _, tab in pairs(script.Parent.main.windows:GetChildren()) do
				if tab:IsA('Frame') and tab.Position ~= UDim2.new(0, 0, 0, 0) then
					tab.Visible = false
					task.delay(1, function()
						tab.Visible = true
					end)
				end
			end
			ts:Create(script.Parent.open, TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Size = UDim2.new(0, 0, 0), BackgroundTransparency = 1}):Play()
			local main = script.Parent.main
			main.Visible = true
			main.GroupTransparency = 1
			main.scale.Scale=3
			ts:Create(main, TweenInfo.new(0.6, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {GroupTransparency = 0}):Play()
			ts:Create(main.scale, TweenInfo.new(0.6, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {Scale=1}):Play()
			ts:Create(script.Parent.Frame, TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {BackgroundTransparency = 0.3}):Play()
			
			for _, child in pairs(main:GetDescendants()) do
				if child:IsA('GuiObject') and child.Name~='decor' then
					local origY = child.Position.Y.Scale
					child.Position = UDim2.new(child.Position.X.Scale, child.Position.X.Offset, origY + 1, child.Position.Y.Offset)
	
					task.delay(origY * 0.3, function()
						ts:Create(child, TweenInfo.new(0.7, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Position = UDim2.new(child.Position.X.Scale, child.Position.X.Offset, origY, child.Position.Y.Offset)}):Play()
					end)
				end
			end
			task.wait(0.5)
			script.Parent.status.Value = 'opened'
			script.Parent.main.side.Interactable=true
		end
	end)
	script.Parent.main.exit.MouseButton1Click:Connect(function()
		if script.Parent.status.Value=='opened' then
			game:GetService('TweenService'):Create(script.Parent.main.scale,TweenInfo.new(0.3,Enum.EasingStyle.Exponential,Enum.EasingDirection.Out),{Scale=0}):Play()
			game:GetService('TweenService'):Create(script.Parent.Frame,TweenInfo.new(0.7,Enum.EasingStyle.Exponential,Enum.EasingDirection.In),{BackgroundTransparency=1}):Play()
			game:GetService('TweenService'):Create(script.Parent.open,TweenInfo.new(1,Enum.EasingStyle.Exponential,Enum.EasingDirection.Out),{Size=UDim2.new(0.05,0,0.05),BackgroundTransparency=0.5}):Play()
			
			game:GetService('TweenService'):Create(noviumblur,TweenInfo.new(0.7,Enum.EasingStyle.Exponential,Enum.EasingDirection.In),{Size=0}):Play()
			
			script.Parent.status.Value = 'closed'
		end
	end)
	do
		script.Parent.open.InputBegan:Connect(function(input)
			if (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) and not game:GetService("UserInputService"):GetFocusedTextBox() then
				script.Parent.open:SetAttribute("DragStart", input.Position)
				script.Parent.open:SetAttribute("StartPos", Vector2.new(script.Parent.open.Position.X.Scale, script.Parent.open.Position.Y.Scale))
				script.Parent.open:SetAttribute("IsDragging", true)
	
				input.Changed:Connect(function()
					if input.UserInputState == Enum.UserInputState.End then 
						script.Parent.open:SetAttribute("IsDragging", false) 
					end
				end)
			end
		end)
		game:GetService("UserInputService").InputChanged:Connect(function(input)
			if (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) and script.Parent.open:GetAttribute("IsDragging") then
				local parentSize = script.Parent.open.Parent.AbsoluteSize
				local delta = input.Position - script.Parent.open:GetAttribute("DragStart")
				local startPos = script.Parent.open:GetAttribute("StartPos")
				game:GetService("TweenService"):Create(script.Parent.open, TweenInfo.new(0.2, Enum.EasingStyle.Back), {
					Position = UDim2.new(
						startPos.X + (delta.X / parentSize.X), 0, 
						startPos.Y + (delta.Y / parentSize.Y), 0
					)
				}):Play()
			end
		end)
	end
	--Size x boob anims
	script.Parent.open.MouseButton1Down:Connect(function()
		task.wait(.02)
		if script.Parent.status.Value=='closed' then
			game:GetService("TweenService"):Create(script.Parent.open.UIScale, TweenInfo.new(0.5, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {Scale = 0.75}):Play()
			game:GetService("TweenService"):Create(script.Parent.open.corner, TweenInfo.new(1, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {CornerRadius = UDim.new(0.45, 0)}):Play()
		end		
	end)
	
	script.Parent.open.MouseLeave:Connect(function()
		task.wait(.02)
		if script.Parent.status.Value=='closed' then
			game:GetService("TweenService"):Create(script.Parent.open.UIScale, TweenInfo.new(0.5, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {Scale = 1}):Play()
			game:GetService("TweenService"):Create(script.Parent.open.corner, TweenInfo.new(.5, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {CornerRadius = UDim.new(0.3, 0)}):Play()
		end		
	end)
	
	script.Parent.open.MouseButton1Up:Connect(function()
		task.wait(.02)
		if script.Parent.status.Value=='closed' then
			game:GetService("TweenService"):Create(script.Parent.open.UIScale, TweenInfo.new(0.5, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {Scale = 1}):Play()
			wait(0.05)
			game:GetService("TweenService"):Create(script.Parent.open.corner, TweenInfo.new(1, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out), {CornerRadius = UDim.new(0.3, 0)}):Play()
		end		
	end)
	
	-- Hold detection
	script.Parent.open.MouseButton1Down:Connect(function()
		holding = true
		local t = tick()
	
		while holding do
			if tick() - t >= 0.3 then
				ok = "no"
				break
			end
			task.wait()
		end
	end)
	script.Parent.open.MouseButton1Up:Connect(function()
		holding = false
		if ok == "no" then
			task.wait(0.1)
			ok = "yes"
		end
	end)
	script.Parent.open.MouseLeave:Connect(function()
		if holding then
			task.wait(0.05)
			ok = "yes"
		end
	end)
	
	--safezone
	script.Parent.open:GetPropertyChangedSignal("Position"):Connect(function()
		if script.Parent.open.Position.X.Scale > 0.97 then
			game:GetService('TweenService'):Create(script.Parent.open, TweenInfo.new(0.6, Enum.EasingStyle.Back), {Position = UDim2.new(0.97, 0, script.Parent.open.Position.Y.Scale, 0)}):Play()
		end
		if script.Parent.open.Position.X.Scale < 0.03 then
			game:GetService('TweenService'):Create(script.Parent.open, TweenInfo.new(0.6, Enum.EasingStyle.Back), {Position = UDim2.new(0.03, 0, script.Parent.open.Position.Y.Scale, 0)}):Play()
		end
	end)
end;
task.spawn(C_2);
-- StarterGui.Novium.main.side.tabs.Tab Animations / Transitions
local function C_6()
local script = G2L["6"];
	local ts = game:GetService("TweenService")
	local windows = script.Parent.Parent.Parent.windows
	local text = script.Parent.Parent.Parent.text
	
	windows.editor.Position = UDim2.new(0, 0, 1)
	windows.utils.Position = UDim2.new(0, 0, 2)
	windows.home.Visible = true
	windows.editor.Visible = true
	windows.utils.Visible = true
	
	script.Parent.editor.MouseEnter:Connect(function()
		ts:Create(windows.editor, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), {Position = UDim2.new(0, 0, 0)}):Play()
		ts:Create(windows.home, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), {Position = UDim2.new(0, 0, -1)}):Play()
		ts:Create(windows.utils, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), {Position = UDim2.new(0, 0, 1)}):Play()
		ts:Create(script.Parent.editor.ImageLabel, TweenInfo.new(0.5, Enum.EasingStyle.Quint), {Size = UDim2.new(1, 0, 1), Position = UDim2.new(0.7, 0, 0.5), ImageTransparency = 0}):Play()
		ts:Create(script.Parent.home.ImageLabel, TweenInfo.new(0.5, Enum.EasingStyle.Quint), {ImageTransparency = 0.6}):Play()
		ts:Create(script.Parent.utils.ImageLabel, TweenInfo.new(0.5, Enum.EasingStyle.Quint), {ImageTransparency = 0.6}):Play()
		ts:Create(windows, TweenInfo.new(0.3), {GroupTransparency = 0.7}):Play()
		text.Visible = true
		text.TextTransparency = 1
		ts:Create(text, TweenInfo.new(0.2), {TextTransparency = 0.25}):Play()
		text.Text = "Editor"
	end)
	
	script.Parent.editor.MouseLeave:Connect(function()
		ts:Create(script.Parent.editor.ImageLabel, TweenInfo.new(0.5, Enum.EasingStyle.Quint), {Size = UDim2.new(0.7, 0, 0.7), Position = UDim2.new(0.2, 0, 0.5), ImageTransparency = 0}):Play()
		ts:Create(script.Parent.home.ImageLabel, TweenInfo.new(0.5, Enum.EasingStyle.Quint), {ImageTransparency = 0.6}):Play()
		ts:Create(script.Parent.utils.ImageLabel, TweenInfo.new(0.5, Enum.EasingStyle.Quint), {ImageTransparency = 0.6}):Play()
		ts:Create(windows, TweenInfo.new(0.3), {GroupTransparency = 0}):Play()
		text.Visible = false	
	end)
	
	script.Parent.home.MouseEnter:Connect(function()
		ts:Create(windows.editor, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), {Position = UDim2.new(0, 0, 1)}):Play()
		ts:Create(windows.home, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), {Position = UDim2.new(0, 0, 0)}):Play()
		ts:Create(windows.utils, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), {Position = UDim2.new(0, 0, 2)}):Play()
		ts:Create(script.Parent.home.ImageLabel, TweenInfo.new(0.5, Enum.EasingStyle.Quint), {Size = UDim2.new(1, 0, 1), Position = UDim2.new(0.7, 0, 0.5), ImageTransparency = 0}):Play()
		ts:Create(script.Parent.editor.ImageLabel, TweenInfo.new(0.5, Enum.EasingStyle.Quint), {ImageTransparency = 0.6}):Play()
		ts:Create(script.Parent.utils.ImageLabel, TweenInfo.new(0.5, Enum.EasingStyle.Quint), {ImageTransparency = 0.6}):Play()
		text.Visible = true
		text.TextTransparency = 1
		ts:Create(text, TweenInfo.new(0.2), {TextTransparency = 0.25}):Play()
		text.Text = "Main"
		ts:Create(windows, TweenInfo.new(0.3), {GroupTransparency = 0.7}):Play()	
	end)
	
	script.Parent.home.MouseLeave:Connect(function()
		ts:Create(script.Parent.home.ImageLabel, TweenInfo.new(0.5, Enum.EasingStyle.Quint), {Size = UDim2.new(0.7, 0, 0.7), Position = UDim2.new(0.2, 0, 0.5), ImageTransparency = 0}):Play()
		ts:Create(script.Parent.editor.ImageLabel, TweenInfo.new(0.5, Enum.EasingStyle.Quint), {ImageTransparency = 0.6}):Play()
		ts:Create(script.Parent.utils.ImageLabel, TweenInfo.new(0.5, Enum.EasingStyle.Quint), {ImageTransparency = 0.6}):Play()
		ts:Create(windows, TweenInfo.new(0.3), {GroupTransparency = 0}):Play()
		text.Visible = false	
	end)
	
	script.Parent.utils.MouseEnter:Connect(function()
		ts:Create(windows.editor, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), {Position = UDim2.new(0, 0, -1)}):Play()
		ts:Create(windows.home, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), {Position = UDim2.new(0, 0, -2)}):Play()
		ts:Create(windows.utils, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), {Position = UDim2.new(0, 0, 0)}):Play()
		ts:Create(script.Parent.utils.ImageLabel, TweenInfo.new(0.5, Enum.EasingStyle.Quint), {Size = UDim2.new(1.1, 0, 1.1), Position = UDim2.new(0.7, 0, 0.5), ImageTransparency = 0}):Play()
		ts:Create(script.Parent.editor.ImageLabel, TweenInfo.new(0.5, Enum.EasingStyle.Quint), {ImageTransparency = 0.6}):Play()
		ts:Create(script.Parent.home.ImageLabel, TweenInfo.new(0.5, Enum.EasingStyle.Quint), {ImageTransparency = 0.6}):Play()
		text.Visible = true
		text.TextTransparency = 1
		ts:Create(text, TweenInfo.new(0.2), {TextTransparency = 0.25}):Play()
		text.Text = "Utilities"	
		ts:Create(windows, TweenInfo.new(0.3), {GroupTransparency = 0.7}):Play()
	end)
	
	script.Parent.utils.MouseLeave:Connect(function()
		ts:Create(script.Parent.utils.ImageLabel, TweenInfo.new(0.5, Enum.EasingStyle.Quint), {Size = UDim2.new(.8, 0, .8), Position = UDim2.new(0.2, 0, 0.5), ImageTransparency = 0}):Play()
		ts:Create(script.Parent.editor.ImageLabel, TweenInfo.new(0.5, Enum.EasingStyle.Quint), {ImageTransparency = 0.6}):Play()
		ts:Create(script.Parent.home.ImageLabel, TweenInfo.new(0.5, Enum.EasingStyle.Quint), {ImageTransparency = 0.6}):Play()
		ts:Create(windows, TweenInfo.new(0.3), {GroupTransparency = 0}):Play()
		text.Visible = false		
	end)
end;
task.spawn(C_6);
-- StarterGui.Novium.main.windows.pages
local function C_12()
local script = G2L["12"];
	--editor
	script.Parent.editor.exec.act.copy.MouseButton1Click:Connect(function()
		if setclipboard then
			setclipboard(G2L["74"].Text)
		end
	end)
	script.Parent.editor.exec.act.clear.MouseButton1Click:Connect(function()
		G2L["74"].Text=""
	end)
	script.Parent.editor.exec.act.save.MouseButton1Click:Connect(function()
		script.Parent.editor.nf.Visible=true
		script.Parent.editor.nf.textbox.textarea:CaptureFocus()
	end)
	script.Parent.editor.nf.textbox.textarea.FocusLost:Connect(function()
		script.Parent.editor.nf.Visible=false
	end)
	script.Parent.editor.saved.cloud.MouseButton1Click:Connect(function()
		game:GetService('TweenService'):Create(script.Parent.editor.saved,TweenInfo.new(0.3),{Position=UDim2.new(1,0,0.014)}):Play()
		game:GetService('TweenService'):Create(script.Parent.editor.cloud,TweenInfo.new(0.7,Enum.EasingStyle.Back),{Position=UDim2.new(0.698,0,0.014)}):Play()
	end)
	script.Parent.editor.cloud.saved.MouseButton1Click:Connect(function()
		game:GetService('TweenService'):Create(script.Parent.editor.cloud,TweenInfo.new(0.3),{Position=UDim2.new(1,0,0.014)}):Play()
		game:GetService('TweenService'):Create(script.Parent.editor.saved,TweenInfo.new(0.7,Enum.EasingStyle.Back),{Position=UDim2.new(0.698,0,0.014)}):Play()
	end)
	--utilities
	script.Parent.utils.window.main.Visible=true;script.Parent.utils.window.main.Position=UDim2.new(0,0,0)
	script.Parent.utils.window.settings.Visible=true;script.Parent.utils.window.settings.Position=UDim2.new(1,0,0)
	script.Parent.utils.window.about.Visible=true;script.Parent.utils.window.about.Position=UDim2.new(2,0,0)
	script.Parent.utils.utilities.main.MouseButton1Click:Connect(function()
		game:GetService('TweenService'):Create(script.Parent.utils.window.main,TweenInfo.new(0.5,Enum.EasingStyle.Exponential),{Position=UDim2.new(0,0,0)}):Play()
		game:GetService('TweenService'):Create(script.Parent.utils.window.settings,TweenInfo.new(0.5,Enum.EasingStyle.Exponential),{Position=UDim2.new(1,0,0)}):Play()
		game:GetService('TweenService'):Create(script.Parent.utils.window.about,TweenInfo.new(0.5,Enum.EasingStyle.Exponential),{Position=UDim2.new(2,0,0)}):Play()
	end)
	script.Parent.utils.utilities.settings.MouseButton1Click:Connect(function()
		game:GetService('TweenService'):Create(script.Parent.utils.window.main,TweenInfo.new(0.5,Enum.EasingStyle.Exponential),{Position=UDim2.new(-1,0,0)}):Play()
		game:GetService('TweenService'):Create(script.Parent.utils.window.settings,TweenInfo.new(0.5,Enum.EasingStyle.Exponential),{Position=UDim2.new(0,0,0)}):Play()
		game:GetService('TweenService'):Create(script.Parent.utils.window.about,TweenInfo.new(0.5,Enum.EasingStyle.Exponential),{Position=UDim2.new(1,0,0)}):Play()
	end)
	script.Parent.utils.utilities.about.MouseButton1Click:Connect(function()
		game:GetService('TweenService'):Create(script.Parent.utils.window.main,TweenInfo.new(0.5,Enum.EasingStyle.Exponential),{Position=UDim2.new(-2,0,0)}):Play()
		game:GetService('TweenService'):Create(script.Parent.utils.window.settings,TweenInfo.new(0.5,Enum.EasingStyle.Exponential),{Position=UDim2.new(-1,0,0)}):Play()
		game:GetService('TweenService'):Create(script.Parent.utils.window.about,TweenInfo.new(0.5,Enum.EasingStyle.Exponential),{Position=UDim2.new(0,0,0)}):Play()
	end)
	--home
	script.Parent.home.profile.playername.Text=game:GetService("Players").LocalPlayer.DisplayName
	script.Parent.home.profile.avatar.Image=game:GetService("Players"):GetUserThumbnailAsync(game:GetService("Players").LocalPlayer.UserId,Enum.ThumbnailType.AvatarBust,Enum.ThumbnailSize.Size420x420)
	script.Parent.home.game.gamename.Text=game:GetService("MarketplaceService"):GetProductInfo(game.PlaceId).Name
	script.Parent.home.game.creator.Text='By '..game:GetService("MarketplaceService"):GetProductInfo(game.PlaceId).Creator.Name
	script.Parent.home.game.icon.Image='rbxthumb://type=Asset&id='..game.PlaceId..'&w=768&h=432'
end;
task.spawn(C_12);
-- StarterGui.Novium.main.windows.home.clog.clogs.announce
local function C_25()
local script = G2L["25"];
	local function announce(titl,subtitle)
		local anno = Instance.new("Frame",script.Parent)
		anno.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		anno.BackgroundTransparency = 0.9
		anno.BorderColor = BrickColor.new("Really black")
		anno.BorderColor3 = Color3.fromRGB(0, 0, 0)
		anno.BorderSizePixel = 0
		anno.Size = UDim2.new(1, -9, 0.7, 0)
		anno.Transparency = 0.9
		anno.Name = "anno"
		Instance.new('UICorner',anno).CornerRadius=UDim.new(0.1)
		local title = Instance.new("TextLabel")
		title.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
		title.Text = titl
		title.TextColor = BrickColor.new("Institutional white")
		title.TextColor3 = Color3.fromRGB(255, 255, 255)
		title.TextScaled = true
		title.TextSize = 14
		title.TextWrapped = true
		title.TextXAlignment = Enum.TextXAlignment.Left
		title.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		title.BackgroundTransparency = 1
		title.BorderColor = BrickColor.new("Really black")
		title.BorderColor3 = Color3.fromRGB(0, 0, 0)
		title.BorderSizePixel = 0
		title.Position = UDim2.new(0.05, 0, 0.12, 0)
		title.Size = UDim2.new(0.9, 0, 0.16, 0)
		title.Name = "title"
		local desk = Instance.new("TextLabel")
		desk.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
		desk.Text = subtitle
		desk.TextColor = BrickColor.new("Institutional white")
		desk.TextColor3 = Color3.fromRGB(255, 255, 255)
		desk.TextSize = 12
		desk.TextWrapped = true
		desk.TextXAlignment = Enum.TextXAlignment.Left
		desk.TextYAlignment = Enum.TextYAlignment.Top
		desk.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		desk.BackgroundTransparency = 1
		desk.BorderColor = BrickColor.new("Really black")
		desk.BorderColor3 = Color3.fromRGB(0, 0, 0)
		desk.BorderSizePixel = 0
		desk.Position = UDim2.new(0.05, 0, 0.34, 0)
		desk.Size = UDim2.new(0.9, 0, 0.54, 0)
		desk.Name = "desk"
		title.Parent = anno
		desk.Parent = anno
	end
	announce('Release','Proudly introducing the official release of our Android Executor! Experience top-tier script execution right on your mobile device!')
	
end;
task.spawn(C_25);
-- StarterGui.Novium.main.windows.utils.window.settings.options.playerinfo
local function C_a9()
local script = G2L["a9"];
	local plr = game:GetService("Players").LocalPlayer
	pcall(function()
		script.Parent.displayname.Text = plr.DisplayName
		script.Parent.playerinfo.username.Text = "@"..plr.Name
		script.Parent.playerinfo.userID.Text = tostring(plr.UserId)
		script.Parent.playerinfo.accage.Text = plr.AccountAge.." days"
	end)
	pcall(function()
		script.Parent.playerimage.Image = (game:GetService("Players"):GetUserThumbnailAsync(plr.UserId, Enum.ThumbnailType.AvatarBust, Enum.ThumbnailSize.Size420x420))
	end)
end;
task.spawn(C_a9);
-- StarterGui.Novium.Frame.LocalScript
local function C_101()
local script = G2L["101"];
	game:GetService('TweenService'):Create(script.Parent.UIGradient,TweenInfo.new(15,Enum.EasingStyle.Exponential,Enum.EasingDirection.InOut,-1,true,0),{Rotation=360}):Play()
	while true do
		for i=1,math.random(100,300) do
			local p=Instance.new('Frame',script.Parent)
			p.Size=UDim2.new(0.005,0,0.005,0)
			p.SizeConstraint=Enum.SizeConstraint.RelativeYY
			p.Position=UDim2.new(math.random(0,100)/100,0,math.random(0,100)/100,0)
			p.AnchorPoint=Vector2.new(0.5,0.5)
			p.BackgroundColor3=script.Parent.BackgroundColor3
			p.BackgroundTransparency=0.9
	
			local c=Instance.new('UICorner',p)
			c.CornerRadius=UDim.new(1,0)
	
			game:GetService('TweenService'):Create(p,TweenInfo.new(2,Enum.EasingStyle.Exponential,Enum.EasingDirection.Out),{BackgroundTransparency=1}):Play()
			task.delay(1,function()p:Destroy()end)
	
			task.wait(0.01)
		end
		task.wait(0.2)
	end
end;

local function newtoggle(title,subtitle,enabled,disabled,isenabled)
    local module = Instance.new("Frame",G2L['ac'])
    module.BackgroundColor3 = Color3.fromRGB(16, 16, 20)
    module.BackgroundTransparency = 0.8
    module.BorderColor3 = Color3.fromRGB(0, 0, 0)
    module.BorderSizePixel = 0
    module.Position = UDim2.new(0.06, 0, -0, 0)
    module.Size = UDim2.new(1, -19, 0.3, 0)
    module.Name = "module"
    Instance.new("UICorner", module).CornerRadius = UDim.new(0.2, 0)
    local titl = Instance.new("TextLabel")
    titl.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
    titl.Text = title
    titl.TextColor3 = Color3.fromRGB(255, 255, 255)
    titl.TextScaled = true
    titl.TextSize = 14
    titl.TextWrapped = true
    titl.TextXAlignment = Enum.TextXAlignment.Left
    titl.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    titl.BackgroundTransparency = 1
    titl.BorderColor3 = Color3.fromRGB(0, 0, 0)
    titl.BorderSizePixel = 0
    titl.Position = UDim2.new(0.03, 0, 0.3, 0)
    titl.Size = UDim2.new(0.41, 0, 0.25, 0)
    local subtitl = Instance.new("TextLabel")
    subtitl.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
    subtitl.Text = subtitle
    subtitl.TextColor3 = Color3.fromRGB(255, 255, 255)
    subtitl.TextScaled = true
    subtitl.TextSize = 14
    subtitl.TextWrapped = true
    subtitl.TextXAlignment = Enum.TextXAlignment.Left
    subtitl.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    subtitl.BackgroundTransparency = 1
    subtitl.BorderColor3 = Color3.fromRGB(0, 0, 0)
    subtitl.BorderSizePixel = 0
    subtitl.Position = UDim2.new(0.03, 0, 0.57, 0)
    subtitl.Size = UDim2.new(0.41, 0, 0.23, 0)
    subtitl.Name = "subtitle"
    local toggle = Instance.new("TextButton")
    toggle.FontFace = Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
    toggle.Text = ""
    toggle.TextColor3 = Color3.fromRGB(0, 0, 0)
    toggle.TextSize = 14
    toggle.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    toggle.BackgroundTransparency = 0.5
    toggle.BorderColor3 = Color3.fromRGB(0, 0, 0)
    toggle.BorderSizePixel = 0
    toggle.Position = UDim2.new(0.86, 0, 0.19, 0)
    toggle.Size = UDim2.new(0.118, 0,0.311, 0)
    toggle.Name = "toggle"
    Instance.new("UICorner",toggle).CornerRadius = UDim.new(1, 0)
    local toggleIcon = Instance.new("ImageLabel")
    toggleIcon.Name = "NoviumToggleIcon"
    toggleIcon.Image = ""
    toggleIcon.BackgroundTransparency = 1
    toggleIcon.ImageTransparency = 0
    toggleIcon.ScaleType = Enum.ScaleType.Fit
    toggleIcon.AnchorPoint = Vector2.new(0.5, 0.5)
    toggleIcon.Position = UDim2.new(0.5, 0, 0.5, 0)
    toggleIcon.Size = UDim2.new(0.72, 0, 0.72, 0)
    toggleIcon.ZIndex = 2
    local circle = Instance.new("Frame")
    circle.AnchorPoint = Vector2.new(0, 0.5)
    circle.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    circle.BorderColor3 = Color3.fromRGB(0, 0, 0)
    circle.BorderSizePixel = 0
    circle.Position = UDim2.new(0.03, 0, 0.5, 0)
    circle.Size = UDim2.new(0.45, 0, 0.8, 0)
    circle.Name = "circle"
    Instance.new("UICorner",circle).CornerRadius = UDim.new(1, 0)
    titl.Parent = module
    subtitl.Parent = module
    toggle.Parent = module
    toggleIcon.Parent = toggle
    circle.ZIndex = 3
    circle.Parent = toggle
    local isOn = isenabled==true
    if isOn then
        enabled()
        circle.Position=UDim2.new(0.525,0,0.5,0)
        circle.BackgroundColor3 = Color3.fromRGB(220, 220, 225)
    end
    toggle.MouseButton1Click:Connect(function()
        if isOn then
            isOn = false
            game:GetService('TweenService'):Create(circle,TweenInfo.new(0.1,Enum.EasingStyle.Linear,Enum.EasingDirection.Out,0,false,0),{Position=UDim2.new(0.025,0,0.5,0), BackgroundColor3=Color3.fromRGB(255, 255, 255)}):Play()
            disabled()
        else
            isOn = true
            game:GetService('TweenService'):Create(circle,TweenInfo.new(0.1,Enum.EasingStyle.Linear,Enum.EasingDirection.Out,0,false,0),{Position=UDim2.new(0.525,0,0.5,0), BackgroundColor3=Color3.fromRGB(220, 220, 225)}):Play()
            enabled()
        end
    end)
end
local function newtextbox(title,subtitle,focuslost)
    local module = Instance.new("Frame",G2L['ac'])
    module.BackgroundColor3 = Color3.fromRGB(16, 16, 20)
    module.BackgroundTransparency = 0.8
    module.BorderColor3 = Color3.fromRGB(0, 0, 0)
    module.BorderSizePixel = 0
    module.Position = UDim2.new(0.06, 0, -0, 0)
    module.Size = UDim2.new(1, -19, 0.3, 0)
    module.Name = "module"
    Instance.new("UICorner", module).CornerRadius = UDim.new(0.2, 0)
    local titl = Instance.new("TextLabel")
    titl.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
    titl.Text = title
    titl.TextColor3 = Color3.fromRGB(255, 255, 255)
    titl.TextScaled = true
    titl.TextSize = 14
    titl.TextWrapped = true
    titl.TextXAlignment = Enum.TextXAlignment.Left
    titl.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    titl.BackgroundTransparency = 1
    titl.BorderColor3 = Color3.fromRGB(0, 0, 0)
    titl.BorderSizePixel = 0
    titl.Position = UDim2.new(0.03, 0, 0.3, 0)
    titl.Size = UDim2.new(0.41, 0, 0.25, 0)
    local subtitl = Instance.new("TextLabel")
    subtitl.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
    subtitl.Text = subtitle
    subtitl.TextColor3 = Color3.fromRGB(255, 255, 255)
    subtitl.TextScaled = true
    subtitl.TextSize = 14
    subtitl.TextWrapped = true
    subtitl.TextXAlignment = Enum.TextXAlignment.Left
    subtitl.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    subtitl.BackgroundTransparency = 1
    subtitl.BorderColor3 = Color3.fromRGB(0, 0, 0)
    subtitl.BorderSizePixel = 0
    subtitl.Position = UDim2.new(0.03, 0, 0.57, 0)
    subtitl.Size = UDim2.new(0.41, 0, 0.23, 0)
    subtitl.Name = "subtitle"
    local textarea = Instance.new("TextBox")
    textarea.FontFace = Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
    textarea.Text = ""
    textarea.PlaceholderText='     ...     '
    textarea.TextColor3=Color3.fromRGB(255, 255, 255)
    textarea.PlaceholderColor3=Color3.fromRGB(150, 150, 150)
    textarea.TextScaled=true
    textarea.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    textarea.BackgroundTransparency = 0.5
    textarea.BorderColor3 = Color3.fromRGB(0, 0, 0)
    textarea.BorderSizePixel = 0
    textarea.Position = UDim2.new(0.86, 0, 0.19, 0)
    textarea.Size = UDim2.new(0.118, 0,0.311, 0)
    textarea.Name = "textarea"
    Instance.new("UICorner",textarea).CornerRadius = UDim.new(1, 0)
    titl.Parent = module
    subtitl.Parent = module
    textarea.Parent = module
    textarea.FocusLost:Connect(function()
        focuslost(textarea)
    end)
end
local function newbutton(title,subtitle,clicked)
    local module = Instance.new("Frame",G2L['ac'])
    module.BackgroundColor3 = Color3.fromRGB(16, 16, 20)
    module.BackgroundTransparency = 0.8
    module.BorderColor3 = Color3.fromRGB(0, 0, 0)
    module.BorderSizePixel = 0
    module.Position = UDim2.new(0.06, 0, -0, 0)
    module.Size = UDim2.new(1, -19, 0.3, 0)
    module.Name = "module"
    Instance.new("UICorner", module).CornerRadius = UDim.new(0.2, 0)
    local titl = Instance.new("TextLabel")
    titl.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
    titl.Text = title
    titl.TextColor3 = Color3.fromRGB(255, 255, 255)
    titl.TextScaled = true
    titl.TextSize = 14
    titl.TextWrapped = true
    titl.TextXAlignment = Enum.TextXAlignment.Left
    titl.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    titl.BackgroundTransparency = 1
    titl.BorderColor3 = Color3.fromRGB(0, 0, 0)
    titl.BorderSizePixel = 0
    titl.Position = UDim2.new(0.03, 0, 0.3, 0)
    titl.Size = UDim2.new(0.41, 0, 0.25, 0)
    local subtitl = Instance.new("TextLabel")
    subtitl.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
    subtitl.Text = subtitle
    subtitl.TextColor3 = Color3.fromRGB(255, 255, 255)
    subtitl.TextScaled = true
    subtitl.TextSize = 14
    subtitl.TextWrapped = true
    subtitl.TextXAlignment = Enum.TextXAlignment.Left
    subtitl.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    subtitl.BackgroundTransparency = 1
    subtitl.BorderColor3 = Color3.fromRGB(0, 0, 0)
    subtitl.BorderSizePixel = 0
    subtitl.Position = UDim2.new(0.03, 0, 0.57, 0)
    subtitl.Size = UDim2.new(0.41, 0, 0.23, 0)
    subtitl.Name = "subtitle"
    local btn = Instance.new("TextButton")
    btn.FontFace = Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
    btn.Text = "     Click!     "
    btn.TextColor3=Color3.fromRGB(255, 255, 255)
    btn.TextScaled=true
    btn.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    btn.BackgroundTransparency = 0.5
    btn.BorderColor3 = Color3.fromRGB(0, 0, 0)
    btn.BorderSizePixel = 0
    btn.Position = UDim2.new(0.86, 0, 0.19, 0)
    btn.Size = UDim2.new(0.118, 0,0.311, 0)
    btn.Name = "btn"
    Instance.new("UICorner",btn).CornerRadius = UDim.new(1, 0)
    titl.Parent = module
    subtitl.Parent = module
    btn.Parent = module
    btn.MouseButton1Click:Connect(function()
        clicked()   
    end)
end

if readfile('.novium/blur')=='true'then
	newtoggle('Blur','Toggle background blur effect',function()
		writefile('.novium/blur','true')
		if G2L['107'].Value=='opened'then
			game.Lighting.noviumblur.Size=0
		end
	end,function()
		writefile('.novium/blur','false')
		game.Lighting.noviumblur.Size=0
	end,true)
else
	newtoggle('Blur','Toggle background blur effect',function()
		writefile('.novium/blur','true')
		game.Lighting.noviumblur.Size=0 -- blur disabled
	end,function()
		writefile('.novium/blur','false')
		game.Lighting.noviumblur.Size=0
	end,false)
end
newtextbox('Font Size',"Change Editor's text size",function(textarea)
	G2L['74'].TextSize=tonumber(textarea.Text) or 14
	writefile('.novium/textsize',textarea.Text)
end)
G2L['74'].TextSize=tonumber((pcall(readfile,'.novium/textsize') and readfile('.novium/textsize')) or 14) or 14
newtextbox('Volume','Change Music volume(default-0.3)',function(textarea)
	writefile('.novium/volume',textarea.Text)
end)
newtextbox('Playbackspeed','Change Music pitch(default-1)',function(textarea)
	writefile('.novium/pitch',textarea.Text)
end)
newbutton('Rejoin','Rejoin current server',function()
game:GetService("TeleportService"):Teleport(game.PlaceId, game.Players.LocalPlayer)
end)
newbutton('Server Hop','Join other server',function()
	local servers,token={},nil
repeat
	local url="https://games.roblox.com/v1/games/"..game.PlaceId.."/servers/Public?sortOrder=Desc&limit=100&excludeFullGames=true"..(token and "&cursor="..token or "")
	local body=game:GetService("HttpService"):JSONDecode(game:HttpGet(url))
	for _,v in next,body.data or{} do
		if v.playing<v.maxPlayers and v.id~=game.JobId then
			servers[#servers+1]=v.id
		end
	end
	token=body.nextPageCursor
until not token

if #servers>0 then
	game:GetService("TeleportService"):TeleportToPlaceInstance(game.PlaceId,servers[math.random(1,#servers)],game.Players.LocalPlayer)
end
end)
newbutton('Console','Open developer console',function()
	game:GetService('StarterGui'):SetCore("DevConsoleVisible", true)
end)
LOGOS = {
    scriptblox = "rbxassetid://117094404420446",
    wearedevs  = "rbxassetid://72207054198561",
    rscripts   = "rbxassetid://92995265754379"
}
function newcscript(parent, data, logo, source)
    frame = Instance.new("Frame")
    frame.BackgroundColor3 = o(0,0,0)
    frame.BackgroundTransparency = 0.82
    frame.Size = p(1, -6, 0.095) -- upscaled rows
    frame.Parent = parent
    Instance.new("UICorner", frame).CornerRadius = UDim.new(0.12)
    -- Prefer ScriptBlox game/script thumbnail
    local thumb = logo
    if data.image and typeof(data.image) == "string" and data.image ~= "" then
        if data.image:match("^https?://") then
            thumb = data.image
        else
            thumb = "https://scriptblox.com" .. data.image
        end
    elseif type(data.game) == "table" and data.game.imageUrl then
        local iu = data.game.imageUrl
        if typeof(iu) == "string" and iu ~= "" then
            if iu:match("^https?://") then
                thumb = iu
            else
                thumb = "https://scriptblox.com" .. iu
            end
        end
    end
    img = Instance.new("ImageLabel", frame)
    img.Image = thumb
    img.Size = p(0.12, 0, 0.78)
    img.Position = p(0.03, 0, 0.5)
    img.AnchorPoint = Vector2.new(0, 0.5)
    img.BackgroundTransparency = 1
    img.ScaleType = Enum.ScaleType.Fit
    local imgc = Instance.new("UICorner", img)
    imgc.CornerRadius = UDim.new(0.15, 0)
    title = Instance.new("TextLabel", frame)
    title.Text = data.title or data.name or "Unknown"
    title.Size = p(0.52, 0, 0.42)
    title.Position = p(0.17, 0, 0.12)
    title.TextColor3 = o(1,1,1)
    title.TextScaled = true
    title.BackgroundTransparency = 1
    title.TextXAlignment = Enum.TextXAlignment.Left
    title.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold)
    gameText = data.game
    if type(gameText) == "table" then
        gameText = gameText.name or gameText.title or tostring(gameText)
    elseif type(gameText) ~= "string" then
        gameText = nil
    end
    desc = Instance.new("TextLabel", frame)
    desc.Text = gameText or data.description or source
    desc.Size = p(0.55, 0, 0.32)
    desc.Position = p(0.17, 0, 0.58)
    desc.TextColor3 = o(0.75, 0.75, 0.75)
    desc.TextScaled = true
    desc.BackgroundTransparency = 1
    desc.TextXAlignment = Enum.TextXAlignment.Left
    desc.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Medium)
    copy = Instance.new("ImageButton", frame)
    copy.Size = p(0.09, 0, 0.45)
    copy.Position = p(0.76, 0, 0.5)
    copy.AnchorPoint = Vector2.new(0, 0.5)
    copy.ScaleType = Enum.ScaleType.Fit
    copy.Image = ic("copy", "rbxassetid://10709812159") -- Lucide copy
    copy.BackgroundTransparency = 1
    run = Instance.new("ImageButton", frame)
    run.Size = p(0.1, 0, 0.7)
    run.Position = p(0.87, 0, 0.15)
    run.ScaleType = Enum.ScaleType.Fit
    run.Image = ic("play", "rbxassetid://10734923549") -- Lucide play
    run.BackgroundTransparency = 1
    copy.MouseButton1Click:Connect(function()
        if data.script or data.raw then setclipboard(data.script or data.raw) end
    end)
    run.MouseButton1Click:Connect(function()
        code = data.script or data.raw
        if code then loadstring(code)() end
    end)
end
function clearResults()
    for _, child in pairs(G2L['7c']:GetChildren()) do
        if child:IsA("Frame") then child:Destroy() end
    end
end
G2L['84'].FocusLost:Connect(function(enterPressed)
	G2L['7c'].CanvasPosition=Vector2.new(0, 0)
    if not enterPressed then return end
    clearResults()
    local query = G2L['84'].Text
    if query == "" then return end
    local HttpService = game:GetService("HttpService")
    local encoded = HttpService:UrlEncode(query)
    local completed = 0
    local function checkComplete()
        completed = completed + 1
        if completed >= 4 then
            local layout = G2L['7c']:FindFirstChildOfClass("UIListLayout")
            if layout then 
                G2L['7c'].CanvasSize = UDim2.new(0, 0, 0, layout.AbsoluteContentSize.Y + 20) 
            end
        end
    end
    -- ScriptBlox
    task.spawn(function()
        local s, r = pcall(function()
            return HttpService:JSONDecode(game:HttpGet("https://scriptblox.com/api/script/search?q=" .. encoded))
        end)
        if s and r and r.result and r.result.scripts then
            for _, script in ipairs(r.result.scripts) do
                newcscript(G2L['7c'], {
                    title = script.title,
                    game = script.game,
                    script = script.script,
                    image = script.image or (script.game and script.game.imageUrl)
                }, LOGOS.scriptblox, "ScriptBlox")
            end
        end
        checkComplete()
    end)
    -- WeAreDevs
    task.spawn(function()
        local s, r = pcall(function()
            return HttpService:JSONDecode(game:HttpGet("https://wearedevs.net/api/scripts/search?s=" .. encoded))
        end)
        if s and r and r.scripts then
            for _, script in ipairs(r.scripts) do
                newcscript(G2L['7c'], {
                    title = script.name,
                    description = script.description,
                    raw = 'loadstring(game:HttpGet("'..script.raw..'"))()'
                }, LOGOS.wearedevs, "WeAreDevs")
            end
        end
        checkComplete()
    end)
	-- Rscripts.net
	task.spawn(function()
		local s, r = pcall(function()
			local url = "https://rscripts.net/api/v2/scripts?page=1&orderBy=views&sort=desc&q=" .. encoded
			return HttpService:JSONDecode(game:HttpGet(url))
		end)
		if s and r and r.scripts then
			for _, script in ipairs(r.scripts) do
				local rawUrl = script.rawScript
				local finalCode
				if rawUrl and typeof(rawUrl) == "string" and rawUrl:match("^https?://") then
					finalCode = 'loadstring(game:HttpGet("' .. rawUrl .. '", true))()'
				end
				newcscript(G2L['7c'], {
					title       = script.title or script.name or "no name",
					game        = script.game or {name = 'nil'},
					description = script.description or "",
					script      = finalCode,
					id          = script._id
				}, LOGOS.rscripts, "Rscripts")
			end
		end
		checkComplete()
	end)
end)
local function addfile(name,srs)
	local fileframe = Instance.new("TextButton",G2L['51'])
	fileframe.FontFace = Font.new("rbxasset://fonts/families/SourceSansPro.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
	fileframe.Text = ""
	fileframe.TextColor = BrickColor.new("Really black")
	fileframe.TextColor3 = Color3.fromRGB(0, 0, 0)
	fileframe.TextSize = 14
	fileframe.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
	fileframe.BackgroundTransparency = 0.75
	fileframe.BorderColor = BrickColor.new("Really black")
	fileframe.BorderColor3 = Color3.fromRGB(0, 0, 0)
	fileframe.BorderSizePixel = 0
	fileframe.Size = UDim2.new(1, -7, 0.035, 0)
	fileframe.Transparency = 0.75
	fileframe.Name = "fileframe"

	local UICorner = Instance.new("UICorner",fileframe)
	UICorner.CornerRadius = UDim.new(0.2, 0)

	local filename = Instance.new("TextLabel",fileframe)
	filename.FontFace = Font.new("rbxassetid://12187365977", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
	filename.TextColor = BrickColor.new("Institutional white")
	filename.TextColor3 = Color3.fromRGB(255, 255, 255)
	filename.TextScaled = true
	filename.TextSize = 14
	filename.TextWrapped = true
	filename.TextXAlignment = Enum.TextXAlignment.Left
	filename.TextYAlignment = Enum.TextYAlignment.Top
	filename.AnchorPoint = Vector2.new(0, 0.5)
	filename.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	filename.BackgroundTransparency = 1
	filename.BorderColor = BrickColor.new("Really black")
	filename.BorderColor3 = Color3.fromRGB(0, 0, 0)
	filename.BorderSizePixel = 0
	filename.Position = UDim2.new(0.11, 0, 0.5, 0)
	filename.Size = UDim2.new(0.76, 0, 0.45, 0)
	filename.Name = "filename"
	filename.Text=name
	local del = Instance.new("ImageButton",fileframe)
	del.Image = ic("trash-2", "rbxassetid://10747362241") -- Lucide trash-2
	--[[ Unsupported Type: Content For : ImageContent ]]
	del.ScaleType = Enum.ScaleType.Fit
	del.AnchorPoint = Vector2.new(1, 0.5)
	del.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	del.BackgroundTransparency = 1
	del.BorderColor = BrickColor.new("Really black")
	del.BorderColor3 = Color3.fromRGB(0, 0, 0)
	del.BorderSizePixel = 0
	del.Position = UDim2.new(0.97, 0, 0.5, 0)
	del.Size = UDim2.new(0.6, 0, 0.6, 0)
	del.SizeConstraint = Enum.SizeConstraint.RelativeYY
	del.Transparency = 1
	del.Name = "del"
	del.MouseButton1Click:Connect(function()
		delfile('.novium/SavedScripts/'..name)
		fileframe:Destroy()
	end)
	local ImageLabel = Instance.new("ImageLabel",fileframe)
	ImageLabel.Image = ic("folder", "rbxassetid://10723387563") -- Lucide folder
	--[[ Unsupported Type: Content For : ImageContent ]]
	ImageLabel.AnchorPoint = Vector2.new(0, 0.5)
	ImageLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	ImageLabel.BackgroundTransparency = 1
	ImageLabel.BorderColor = BrickColor.new("Really black")
	ImageLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
	ImageLabel.BorderSizePixel = 0
	ImageLabel.Position = UDim2.new(0.03, 0, 0.5, 0)
	ImageLabel.Size = UDim2.new(0.5, 0, 0.5, 0)
	ImageLabel.SizeConstraint = Enum.SizeConstraint.RelativeYY
	ImageLabel.Transparency = 1
	fileframe.MouseButton1Click:Connect(function()
		G2L['74'].Text=srs
	end)
end
for _,f in ipairs(listfiles(".novium/SavedScripts"))do
	local fname=f:match("[^/\\]+$")
	addfile(fname,readfile(f))
end
G2L['91'].FocusLost:Connect(function()
	if G2L['91'].Text~=''then
		addfile(G2L['91'].Text,G2L['74'].Text)
		writefile('.novium/SavedScripts/'..G2L['91'].Text,G2L['74'].Text)
	end
end)
local currentSound=nil
local playing=false
local songButtons={}
local currentIndex=nil
local function playSong(path, name, index)
    if currentSound then currentSound:Stop() currentSound:Destroy() end
    local sound = Instance.new("Sound", game.Workspace)
    local assetId = (getsynasset or getcustomasset or function(f) return f end)(path)
    sound.SoundId = assetId
    sound.Volume = tonumber(readfile('.novium/volume'))
    sound.PlaybackSpeed = 1
    pcall(function()
        if isfile('.novium/pitch') then
            sound.PlaybackSpeed = tonumber(readfile('.novium/pitch')) or 1
        end
    end)
    
    sound:Play()
    currentSound = sound
    G2L['e0'].Text = name
    playing = true
    currentIndex = index
    sound.Ended:Connect(function()
        if #songButtons > 0 then
            local nextIndex = currentIndex + 1
            if nextIndex > #songButtons then nextIndex = 1 end
            local nextButton = songButtons[nextIndex]
            playSong("songs/" .. nextButton.Text, nextButton.Text, nextIndex)
        end
    end)
end
for i, f in ipairs(listfiles("songs")) do
    if f:match("%.mp3$") or f:match("%.wav$") or f:match("%.ogg$") then
        local filename = f:match("[^/\\]+$") 
        local b = Instance.new("TextButton", G2L['d7'])
        b.Size = UDim2.new(1, -8, 0.06)
        b.BackgroundTransparency = 1
        b.TextXAlignment = Enum.TextXAlignment.Left
        b.TextColor3 = Color3.fromRGB(200, 200, 200)
        b.TextScaled = true
        b.Font = Enum.Font.ArialBold
        b.Text = filename
        table.insert(songButtons, b)
        b.MouseButton1Click:Connect(function()
            playSong(f, filename, i)
        end)
    end
end
G2L['e2'].MouseButton1Click:Connect(function()
	if currentSound then
		if playing then
			currentSound:Pause()
			playing=false
		else
			currentSound:Resume()
			playing=true
		end
	end
end)

-- ===== Novium: Local / Script Hub segmented switch (top of the editor side panel) =====
do
	local TS = game:GetService("TweenService")
	local function buildSwitch(panel, switchBtn, activeOnRight, activeText, switchText, activeIcon)
		for _, d in ipairs(panel:GetChildren()) do
			if d.Name == "title" then d.Visible = false end
		end
		local leftX, rightX, w, y, h = 0.075, 0.5, 0.425, 0.0345, 0.066

		local bar = Instance.new("Frame")
		bar.Name = "NoviumSwitchBar"
		bar.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
		bar.BackgroundTransparency = 0.6
		bar.BorderSizePixel = 0
		bar.Position = UDim2.new(0.07, 0, 0.03, 0)
		bar.Size = UDim2.new(0.86, 0, 0.075, 0)
		bar.ZIndex = 1
		Instance.new("UICorner", bar).CornerRadius = UDim.new(1, 0)
		local barStroke = Instance.new("UIStroke", bar)
		barStroke.Color = Color3.fromRGB(255, 255, 255)
		barStroke.Transparency = 0.85
		barStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		bar.Parent = panel

		-- the existing button becomes the inactive half
		local lbl = switchBtn:FindFirstChildOfClass("TextLabel")
		local ico = switchBtn:FindFirstChildOfClass("ImageLabel")
		if lbl then lbl.Text = switchText end
		switchBtn.Position = UDim2.new(activeOnRight and leftX or rightX, 0, y, 0)
		switchBtn.Size = UDim2.new(w, 0, h, 0)
		switchBtn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		switchBtn.BackgroundTransparency = 1
		switchBtn.ZIndex = 3
		local corner = switchBtn:FindFirstChildOfClass("UICorner")
		if corner then corner.CornerRadius = UDim.new(1, 0) end
		switchBtn.MouseEnter:Connect(function()
			TS:Create(switchBtn, TweenInfo.new(0.2), {BackgroundTransparency = 0.92}):Play()
			if lbl then TS:Create(lbl, TweenInfo.new(0.2), {TextTransparency = 0.25}):Play() end
			if ico then TS:Create(ico, TweenInfo.new(0.2), {ImageTransparency = 0.2}):Play() end
		end)
		switchBtn.MouseLeave:Connect(function()
			TS:Create(switchBtn, TweenInfo.new(0.2), {BackgroundTransparency = 1}):Play()
			if lbl then TS:Create(lbl, TweenInfo.new(0.2), {TextTransparency = 0.5}):Play() end
			if ico then TS:Create(ico, TweenInfo.new(0.2), {ImageTransparency = 0.8}):Play() end
		end)
		if ico then ico.ImageTransparency = 0.8 end

		-- highlighted pill for the tab you're on
		local pill = Instance.new("Frame")
		pill.Name = "NoviumActivePill"
		pill.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		pill.BackgroundTransparency = 0.86
		pill.BorderSizePixel = 0
		pill.Position = UDim2.new(activeOnRight and rightX or leftX, 0, y, 0)
		pill.Size = UDim2.new(w, 0, h, 0)
		pill.ZIndex = 2
		Instance.new("UICorner", pill).CornerRadius = UDim.new(1, 0)
		if lbl then
			local pl = lbl:Clone()
			pl.Text = activeText
			pl.TextTransparency = 0.1
			pl.Parent = pill
		end
		if ico then
			local pi = ico:Clone()
			pi.Image = activeIcon
			pi.ImageTransparency = 0.15
			pi.Parent = pill
		end
		pill.Parent = panel
	end
	-- Local panel: Local active (left), Script Hub is the button (right)
	buildSwitch(G2L["4e"], G2L["53"], false, "Local", "Script Hub", G2L["81"].Image)
	-- Hub panel: Script Hub active (right), Local is the button (left)
	buildSwitch(G2L["79"], G2L["7e"], true, "Script Hub", "Local", G2L["56"].Image)
end

-- ===== Novium: "Scripter" credit card in About =====
do
	for _, id in ipairs({"c0", "c7"}) do
		local f = G2L[id]
		f.Position = UDim2.new(f.Position.X.Scale, f.Position.X.Offset, f.Position.Y.Scale + 0.19, f.Position.Y.Offset)
	end
	local card = G2L["b1"]:Clone()
	card.Name = "ScripterCard"
	card.Position = UDim2.new(0.02382, 0, 0.849 + 0.19, 0)
	card.Size = UDim2.new(0.9522, 0, 0.17, 0)
	for _, d in ipairs(card:GetChildren()) do
		if d:IsA("TextLabel") then
			if d.Text == "Miller" then d.Text = CREDIT_NAME
			elseif d.Text == "Founder" then d.Text = "Scripter" end
		elseif d:IsA("ImageLabel") then
			d.Name = "Scripter_PFP"
			d.Image = ""
			NoviumLoadAvatar(d, [[https://cdn.discordapp.com/avatars/1149740153850581054/d01ab01f8631c7efb10b44b3a1bfd038.webp?size=3072]], "novium_scripter_avatar.webp")
		end
	end
	card.Parent = G2L["af"]
end

task.spawn(C_101);

return G2L["1"], require;