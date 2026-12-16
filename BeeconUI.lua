--[[
    ========================================================================
    BEECON UI - Branded Fluent Fork for Beecon Hub
    Official Theme: Obsidian Charcoal + Honey Gold (#FAC424) + Bacon Amber (#F97316)
    Features:
      - O(1) theme registration + zero AcrylicBlur GPU overhead by default
      - Collapsible Section cards with live active toggle count badges
      - Global Cross-Tab Search overlay with one-click jump & highlight
      - Upgraded Dropdowns: lazy build, search, All/Clear, Ordered [1][2][3] badges
      - Full compatibility with FluentPlus Options API & BeeconHub ToggleUI
    ========================================================================
]]

local Lighting = game:GetService("Lighting")
local RunService = game:GetService("RunService")
local LocalPlayer = game:GetService("Players").LocalPlayer
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local TextService = game:GetService("TextService")
local Camera = game:GetService("Workspace").CurrentCamera
local Mouse = LocalPlayer:GetMouse()
local httpService = game:GetService("HttpService")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

local Mobile = not RunService:IsStudio() and table.find({Enum.Platform.IOS, Enum.Platform.Android}, UserInputService:GetPlatform()) ~= nil

local fischbypass

if game.GameId == 5750914919 then
	fischbypass = true
end

local RenderStepped = RunService.RenderStepped

local ProtectGui = protectgui or (syn and syn.protect_gui) or function() end

local Themes = {
	Names = {
		"Beecon",
		"Dark",
		"Darker", 
		"AMOLED",
		"Light",
		"Balloon",
		"SoftCream",
		"Aqua", 
		"Amethyst",
		"Rose",
		"Midnight",
		"Forest",
		"Sunset", 
		"Ocean",
		"Emerald",
		"Sapphire",
		"Cloud",
		"Grape",
		"Bloody",
		"Arctic"
	},
	Beecon = {
		Name = "Beecon",
		Accent = Color3.fromRGB(250, 196, 36),
		SecondaryAccent = Color3.fromRGB(249, 115, 22),
		AcrylicMain = Color3.fromRGB(16, 18, 25),
		AcrylicBorder = Color3.fromRGB(220, 165, 42),
		AcrylicGradient = ColorSequence.new(Color3.fromRGB(24, 27, 37), Color3.fromRGB(12, 14, 20)),
		AcrylicNoise = 0.96,
		TitleBarLine = Color3.fromRGB(52, 46, 34),
		SidebarBg = Color3.fromRGB(12, 14, 20),
		Tab = Color3.fromRGB(250, 196, 36),
		Element = Color3.fromRGB(25, 28, 39),
		ElementBorder = Color3.fromRGB(48, 52, 68),
		InElementBorder = Color3.fromRGB(68, 72, 92),
		ElementTransparency = 0.14,
		SectionHeaderBg = Color3.fromRGB(20, 23, 33),
		ToggleSlider = Color3.fromRGB(145, 152, 170),
		ToggleTrackOff = Color3.fromRGB(36, 40, 54),
		ToggleToggled = Color3.fromRGB(15, 17, 24),
		SliderRail = Color3.fromRGB(115, 122, 140),
		DropdownFrame = Color3.fromRGB(19, 22, 31),
		DropdownHolder = Color3.fromRGB(16, 18, 26),
		DropdownBorder = Color3.fromRGB(120, 92, 38),
		DropdownOption = Color3.fromRGB(40, 44, 60),
		Keybind = Color3.fromRGB(32, 36, 50),
		Input = Color3.fromRGB(19, 22, 31),
		InputFocused = Color3.fromRGB(13, 15, 22),
		InputIndicator = Color3.fromRGB(250, 196, 36),
		InputIndicatorFocus = Color3.fromRGB(250, 196, 36),
		Dialog = Color3.fromRGB(20, 23, 32),
		DialogHolder = Color3.fromRGB(14, 16, 23),
		DialogHolderLine = Color3.fromRGB(44, 48, 64),
		DialogButton = Color3.fromRGB(28, 32, 45),
		DialogButtonBorder = Color3.fromRGB(78, 82, 102),
		DialogBorder = Color3.fromRGB(110, 86, 38),
		DialogInput = Color3.fromRGB(18, 21, 30),
		DialogInputLine = Color3.fromRGB(250, 196, 36),
		Text = Color3.fromRGB(246, 247, 251),
		SubText = Color3.fromRGB(158, 166, 186),
		Hover = Color3.fromRGB(42, 46, 64),
		HoverChange = 0.06,
	},
	Dark = {
		Name = "Dark",
		Accent = Color3.fromRGB(96, 205, 255),
		AcrylicMain = Color3.fromRGB(60, 60, 60),
		AcrylicBorder = Color3.fromRGB(90, 90, 90),
		AcrylicGradient = ColorSequence.new(Color3.fromRGB(40, 40, 40), Color3.fromRGB(40, 40, 40)),
		AcrylicNoise = 0.9,
		TitleBarLine = Color3.fromRGB(75, 75, 75),
		Tab = Color3.fromRGB(120, 120, 120),
		Element = Color3.fromRGB(120, 120, 120),
		ElementBorder = Color3.fromRGB(35, 35, 35),
		InElementBorder = Color3.fromRGB(90, 90, 90),
		ElementTransparency = 0.87,
		ToggleSlider = Color3.fromRGB(120, 120, 120),
		ToggleToggled = Color3.fromRGB(42, 42, 42),
		SliderRail = Color3.fromRGB(120, 120, 120),
		DropdownFrame = Color3.fromRGB(160, 160, 160),
		DropdownHolder = Color3.fromRGB(45, 45, 45),
		DropdownBorder = Color3.fromRGB(35, 35, 35),
		DropdownOption = Color3.fromRGB(120, 120, 120),
		Keybind = Color3.fromRGB(120, 120, 120),
		Input = Color3.fromRGB(160, 160, 160),
		InputFocused = Color3.fromRGB(10, 10, 10),
		InputIndicator = Color3.fromRGB(150, 150, 150),
		Dialog = Color3.fromRGB(45, 45, 45),
		DialogHolder = Color3.fromRGB(35, 35, 35),
		DialogHolderLine = Color3.fromRGB(30, 30, 30),
		DialogButton = Color3.fromRGB(45, 45, 45),
		DialogButtonBorder = Color3.fromRGB(80, 80, 80),
		DialogBorder = Color3.fromRGB(70, 70, 70),
		DialogInput = Color3.fromRGB(55, 55, 55),
		DialogInputLine = Color3.fromRGB(160, 160, 160),
		Text = Color3.fromRGB(240, 240, 240),
		SubText = Color3.fromRGB(170, 170, 170),
		Hover = Color3.fromRGB(120, 120, 120),
		HoverChange = 0.07,
	},
	Darker = {
		Name = "Darker",
		Accent = Color3.fromRGB(56, 109, 223),
		AcrylicMain = Color3.fromRGB(30, 30, 30),
		AcrylicBorder = Color3.fromRGB(60, 60, 60),
		AcrylicGradient = ColorSequence.new(Color3.fromRGB(17, 17, 17), Color3.fromRGB(18, 18, 18)),
		AcrylicNoise = 0.94,
		TitleBarLine = Color3.fromRGB(65, 65, 65),
		Tab = Color3.fromRGB(100, 100, 100),
		Element = Color3.fromRGB(70, 70, 70),
		ElementBorder = Color3.fromRGB(25, 25, 25),
		InElementBorder = Color3.fromRGB(55, 55, 55),
		ElementTransparency = 0.82,
		DropdownFrame = Color3.fromRGB(120, 120, 120),
		DropdownHolder = Color3.fromRGB(35, 35, 35),
		DropdownBorder = Color3.fromRGB(25, 25, 25),
		Dialog = Color3.fromRGB(35, 35, 35),
		DialogHolder = Color3.fromRGB(25, 25, 25),
		DialogHolderLine = Color3.fromRGB(20, 20, 20),
		DialogButton = Color3.fromRGB(35, 35, 35),
		DialogButtonBorder = Color3.fromRGB(55, 55, 55),
		DialogBorder = Color3.fromRGB(50, 50, 50),
		DialogInput = Color3.fromRGB(45, 45, 45),
		DialogInputLine = Color3.fromRGB(120, 120, 120),
	},
	AMOLED = {
		Name = "AMOLED",
		Accent = Color3.fromRGB(255, 255, 255),
		AcrylicMain = Color3.fromRGB(0, 0, 0),
		AcrylicBorder = Color3.fromRGB(20, 20, 20),
		AcrylicGradient = ColorSequence.new(Color3.fromRGB(0, 0, 0), Color3.fromRGB(0, 0, 0)),
		AcrylicNoise = 1,
		TitleBarLine = Color3.fromRGB(25, 25, 25),
		Tab = Color3.fromRGB(40, 40, 40),
		Element = Color3.fromRGB(15, 15, 15),
		ElementBorder = Color3.fromRGB(0, 0, 0),
		InElementBorder = Color3.fromRGB(40, 40, 40),
		ElementTransparency = 0.95,
		ToggleSlider = Color3.fromRGB(40, 40, 40),
		ToggleToggled = Color3.fromRGB(255, 255, 255),
		SliderRail = Color3.fromRGB(40, 40, 40),
		DropdownFrame = Color3.fromRGB(20, 20, 20),
		DropdownHolder = Color3.fromRGB(0, 0, 0),
		DropdownBorder = Color3.fromRGB(0, 0, 0),
		DropdownOption = Color3.fromRGB(40, 40, 40),
		Keybind = Color3.fromRGB(40, 40, 40),
		Input = Color3.fromRGB(40, 40, 40),
		InputFocused = Color3.fromRGB(0, 0, 0),
		InputIndicator = Color3.fromRGB(60, 60, 60),
		InputIndicatorFocus = Color3.fromRGB(255, 255, 255),
		Dialog = Color3.fromRGB(0, 0, 0),
		DialogHolder = Color3.fromRGB(0, 0, 0),
		DialogHolderLine = Color3.fromRGB(20, 20, 20),
		DialogButton = Color3.fromRGB(15, 15, 15),
		DialogButtonBorder = Color3.fromRGB(30, 30, 30),
		DialogBorder = Color3.fromRGB(27, 27, 27),
		DialogInput = Color3.fromRGB(15, 15, 15),
		DialogInputLine = Color3.fromRGB(60, 60, 60),
		Text = Color3.fromRGB(255, 255, 255),
		SubText = Color3.fromRGB(170, 170, 170),
		Hover = Color3.fromRGB(40, 40, 40),
		HoverChange = 0.04
	},
	Light = {
		Name = "Light",
		Accent = Color3.fromRGB(0, 103, 192),
		AcrylicMain = Color3.fromRGB(200, 200, 200),
		AcrylicBorder = Color3.fromRGB(120, 120, 120),
		AcrylicGradient = ColorSequence.new(Color3.fromRGB(255, 255, 255), Color3.fromRGB(255, 255, 255)),
		AcrylicNoise = 0.96,
		TitleBarLine = Color3.fromRGB(160, 160, 160),
		Tab = Color3.fromRGB(90, 90, 90),
		Element = Color3.fromRGB(255, 255, 255),
		ElementBorder = Color3.fromRGB(180, 180, 180),
		InElementBorder = Color3.fromRGB(150, 150, 150),
		ElementTransparency = 0.65,
		ToggleSlider = Color3.fromRGB(40, 40, 40),
		ToggleToggled = Color3.fromRGB(255, 255, 255),
		SliderRail = Color3.fromRGB(40, 40, 40),
		DropdownFrame = Color3.fromRGB(200, 200, 200),
		DropdownHolder = Color3.fromRGB(240, 240, 240),
		DropdownBorder = Color3.fromRGB(200, 200, 200),
		DropdownOption = Color3.fromRGB(150, 150, 150),
		Keybind = Color3.fromRGB(120, 120, 120),
		Input = Color3.fromRGB(200, 200, 200),
		InputFocused = Color3.fromRGB(100, 100, 100),
		InputIndicator = Color3.fromRGB(80, 80, 80),
		InputIndicatorFocus = Color3.fromRGB(0, 103, 192),
		Dialog = Color3.fromRGB(255, 255, 255),
		DialogHolder = Color3.fromRGB(240, 240, 240),
		DialogHolderLine = Color3.fromRGB(228, 228, 228),
		DialogButton = Color3.fromRGB(255, 255, 255),
		DialogButtonBorder = Color3.fromRGB(190, 190, 190),
		DialogBorder = Color3.fromRGB(140, 140, 140),
		DialogInput = Color3.fromRGB(250, 250, 250),
		DialogInputLine = Color3.fromRGB(160, 160, 160),
		Text = Color3.fromRGB(0, 0, 0),
		SubText = Color3.fromRGB(40, 40, 40),
		Hover = Color3.fromRGB(50, 50, 50),
		HoverChange = 0.16,
	},
	Balloon = {
		Name = "Balloon",
		Accent = Color3.fromRGB(100, 170, 255),
		AcrylicMain = Color3.fromRGB(189, 224, 255),
		AcrylicBorder = Color3.fromRGB(160, 227, 255),
		AcrylicGradient = ColorSequence.new(Color3.fromRGB(240, 250, 255), Color3.fromRGB(210, 235, 250)),
		AcrylicNoise = 1,
		TitleBarLine = Color3.fromRGB(150, 200, 255),
		Tab = Color3.fromRGB(153, 185, 255),
		Element = Color3.fromRGB(160, 200, 255),
		ElementBorder = Color3.fromRGB(130, 170, 230),
		InElementBorder = Color3.fromRGB(120, 174, 240),
		ElementTransparency = 0.80,
		ToggleSlider = Color3.fromRGB(93, 163, 255),
		ToggleToggled = Color3.fromRGB(60, 112, 180),
		SliderRail = Color3.fromRGB(170, 220, 255),
		DropdownFrame = Color3.fromRGB(175, 235, 255),
		DropdownHolder = Color3.fromRGB(200, 220, 240),
		DropdownBorder = Color3.fromRGB(130, 170, 230),
		DropdownOption = Color3.fromRGB(146, 202, 255),
		Keybind = Color3.fromRGB(170, 220, 255),
		Input = Color3.fromRGB(170, 220, 255),
		InputFocused = Color3.fromRGB(75, 95, 140),
		InputIndicator = Color3.fromRGB(190, 250, 255),
		InputIndicatorFocus = Color3.fromRGB(100, 170, 255),
		Dialog = Color3.fromRGB(189, 230, 255),
		DialogHolder = Color3.fromRGB(201, 239, 255),
		DialogHolderLine = Color3.fromRGB(197, 236, 250),
		DialogButton = Color3.fromRGB(219, 252, 255),
		DialogButtonBorder = Color3.fromRGB(160, 200, 255),
		DialogBorder = Color3.fromRGB(175, 220, 255),
		DialogInput = Color3.fromRGB(160, 200, 255),
		DialogInputLine = Color3.fromRGB(185, 230, 255),
		Text = Color3.fromRGB(30, 30, 30),
		SubText = Color3.fromRGB(90, 90, 90),
		Hover = Color3.fromRGB(170, 220, 255),
		HoverChange = 0.03
	},
	SoftCream = {
		Name = "SoftCream",
		Accent = Color3.fromRGB(206, 163, 90),
		AcrylicMain = Color3.fromRGB(255, 245, 220),
		AcrylicBorder = Color3.fromRGB(255, 230, 200),
		AcrylicGradient = ColorSequence.new(Color3.fromRGB(255, 245, 220), Color3.fromRGB(255, 235, 210)),
		AcrylicNoise = 0.93,
		TitleBarLine = Color3.fromRGB(255, 220, 190),
		Tab = Color3.fromRGB(199, 165, 112),
		Element = Color3.fromRGB(255, 216, 161),
		ElementBorder = Color3.fromRGB(234, 193, 111),
		InElementBorder = Color3.fromRGB(255, 212, 143),
		ElementTransparency = 0.80,
		ToggleSlider = Color3.fromRGB(214, 175, 97),
		ToggleToggled = Color3.fromRGB(200, 160, 100),
		SliderRail = Color3.fromRGB(255, 220, 190),
		DropdownFrame = Color3.fromRGB(255, 228, 164),
		DropdownHolder = Color3.fromRGB(250, 240, 225),
		DropdownBorder = Color3.fromRGB(255, 210, 180),
		DropdownOption = Color3.fromRGB(255, 190, 115),
		Keybind = Color3.fromRGB(255, 220, 190),
		Input = Color3.fromRGB(255, 220, 190),
		InputFocused = Color3.fromRGB(180, 140, 80),
		InputIndicator = Color3.fromRGB(255, 250, 205),
		InputIndicatorFocus = Color3.fromRGB(255, 236, 158),
		Dialog = Color3.fromRGB(255, 255, 240),
		DialogHolder = Color3.fromRGB(255, 245, 220),
		DialogHolderLine = Color3.fromRGB(255, 240, 210),
		DialogButton = Color3.fromRGB(255, 255, 240),
		DialogButtonBorder = Color3.fromRGB(255, 210, 180),
		DialogBorder = Color3.fromRGB(255, 220, 190),
		DialogInput = Color3.fromRGB(255, 210, 180),
		DialogInputLine = Color3.fromRGB(255, 225, 205),
		Text = Color3.fromRGB(30, 30, 30),
		SubText = Color3.fromRGB(90, 90, 90),
		Hover = Color3.fromRGB(255, 220, 190),
		HoverChange = 0.03
	},
	Aqua = {
		Name = "Aqua",
		Accent = Color3.fromRGB(38, 166, 178),
		AcrylicMain = Color3.fromRGB(18, 54, 61),
		AcrylicBorder = Color3.fromRGB(80, 118, 130),
		AcrylicGradient = ColorSequence.new(Color3.fromRGB(41, 101, 139), Color3.fromRGB(11, 132, 128)),
		AcrylicNoise = 0.92,
		TitleBarLine = Color3.fromRGB(68, 135, 136),
		Tab = Color3.fromRGB(126, 175, 180),
		Element = Color3.fromRGB(66, 130, 160),
		ElementBorder = Color3.fromRGB(40, 100, 122),
		InElementBorder = Color3.fromRGB(75, 109, 110),
		ElementTransparency = 0.87,
		ToggleSlider = Color3.fromRGB(100, 152, 160),
		ToggleToggled = Color3.fromRGB(25, 70, 95),
		SliderRail = Color3.fromRGB(115, 150, 160),
		DropdownFrame = Color3.fromRGB(158, 194, 200),
		DropdownHolder = Color3.fromRGB(39, 99, 116),
		DropdownBorder = Color3.fromRGB(33, 119, 120),
		DropdownOption = Color3.fromRGB(121, 152, 160),
		Keybind = Color3.fromRGB(108, 153, 160),
		Input = Color3.fromRGB(112, 156, 160),
		InputFocused = Color3.fromRGB(14, 35, 40),
		InputIndicator = Color3.fromRGB(137, 181, 190),
		Dialog = Color3.fromRGB(27, 113, 130),
		DialogHolder = Color3.fromRGB(33, 99, 109),
		DialogHolderLine = Color3.fromRGB(34, 81, 86),
		DialogButton = Color3.fromRGB(27, 128, 130),
		DialogButtonBorder = Color3.fromRGB(62, 100, 110),
		DialogBorder = Color3.fromRGB(26, 86, 100),
		DialogInput = Color3.fromRGB(36, 107, 105),
		DialogInputLine = Color3.fromRGB(70, 120, 130),
		Text = Color3.fromRGB(240, 240, 240),
		SubText = Color3.fromRGB(170, 170, 170),
		Hover = Color3.fromRGB(112, 155, 160),
		HoverChange = 0.04,
	},
	Amethyst = {
		Name = "Amethyst",
		Accent = Color3.fromRGB(126, 44, 182),
		AcrylicMain = Color3.fromRGB(40, 12, 71),
		AcrylicBorder = Color3.fromRGB(85, 45, 120),
		AcrylicGradient = ColorSequence.new(Color3.fromRGB(34, 19, 49), Color3.fromRGB(41, 24, 57)),
		AcrylicNoise = 0.92,
		TitleBarLine = Color3.fromRGB(95, 55, 130),
		Tab = Color3.fromRGB(135, 75, 170),
		Element = Color3.fromRGB(115, 55, 150),
		ElementBorder = Color3.fromRGB(60, 35, 85),
		InElementBorder = Color3.fromRGB(85, 45, 110),
		ElementTransparency = 0.87,
		ToggleSlider = Color3.fromRGB(135, 65, 160),
		ToggleToggled = Color3.fromRGB(59, 30, 79),
		SliderRail = Color3.fromRGB(135, 65, 160),
		DropdownFrame = Color3.fromRGB(145, 85, 170),
		DropdownHolder = Color3.fromRGB(50, 30, 70),
		DropdownBorder = Color3.fromRGB(60, 35, 85),
		DropdownOption = Color3.fromRGB(135, 65, 160),
		Keybind = Color3.fromRGB(135, 65, 160),
		Input = Color3.fromRGB(135, 65, 160),
		InputFocused = Color3.fromRGB(25, 15, 35),
		InputIndicator = Color3.fromRGB(155, 85, 180),
		InputIndicatorFocus = Color3.fromRGB(126, 44, 182),
		Dialog = Color3.fromRGB(50, 30, 70),
		DialogHolder = Color3.fromRGB(40, 25, 60),
		DialogHolderLine = Color3.fromRGB(35, 20, 55),
		DialogButton = Color3.fromRGB(50, 30, 70),
		DialogButtonBorder = Color3.fromRGB(90, 50, 120),
		DialogBorder = Color3.fromRGB(80, 45, 110),
		DialogInput = Color3.fromRGB(60, 35, 80),
		DialogInputLine = Color3.fromRGB(145, 75, 170),
		Text = Color3.fromRGB(240, 240, 240),
		SubText = Color3.fromRGB(170, 170, 170),
		Hover = Color3.fromRGB(135, 65, 160),
		HoverChange = 0.04
	},
	Rose = {
		Name = "Rose",
		Accent = Color3.fromRGB(219, 48, 123),
		AcrylicMain = Color3.fromRGB(35, 25, 30),
		AcrylicBorder = Color3.fromRGB(145, 35, 75),
		AcrylicGradient = ColorSequence.new(Color3.fromRGB(65, 25, 45), Color3.fromRGB(75, 30, 50)),
		AcrylicNoise = 0.92,
		TitleBarLine = Color3.fromRGB(150, 65, 95),
		Tab = Color3.fromRGB(190, 85, 115),
		Element = Color3.fromRGB(170, 60, 90),
		ElementBorder = Color3.fromRGB(95, 35, 55),
		InElementBorder = Color3.fromRGB(120, 50, 70),
		ElementTransparency = 0.87,
		ToggleSlider = Color3.fromRGB(190, 75, 105),
		ToggleToggled = Color3.fromRGB(45, 15, 25),
		SliderRail = Color3.fromRGB(190, 75, 105),
		DropdownFrame = Color3.fromRGB(200, 95, 125),
		DropdownHolder = Color3.fromRGB(75, 30, 45),
		DropdownBorder = Color3.fromRGB(95, 35, 55),
		DropdownOption = Color3.fromRGB(190, 75, 105),
		Keybind = Color3.fromRGB(190, 75, 105),
		Input = Color3.fromRGB(190, 75, 105),
		InputFocused = Color3.fromRGB(35, 15, 20),
		InputIndicator = Color3.fromRGB(210, 95, 125),
		InputIndicatorFocus = Color3.fromRGB(219, 48, 123),
		Dialog = Color3.fromRGB(75, 30, 45),
		DialogHolder = Color3.fromRGB(65, 25, 40),
		DialogHolderLine = Color3.fromRGB(60, 20, 35),
		DialogButton = Color3.fromRGB(75, 30, 45),
		DialogButtonBorder = Color3.fromRGB(115, 45, 65),
		DialogBorder = Color3.fromRGB(105, 40, 60),
		DialogInput = Color3.fromRGB(85, 35, 50),
		DialogInputLine = Color3.fromRGB(200, 85, 115),
		Text = Color3.fromRGB(240, 240, 240),
		SubText = Color3.fromRGB(170, 170, 170),
		Hover = Color3.fromRGB(190, 75, 105),
		HoverChange = 0.04
	},
	Midnight = {
		Name = "Midnight",
		Accent = Color3.fromRGB(52, 50, 178),
		AcrylicMain = Color3.fromRGB(20, 20, 20),
		AcrylicBorder = Color3.fromRGB(83, 83, 130),
		AcrylicGradient = ColorSequence.new(Color3.fromRGB(1, 1, 39), Color3.fromRGB(6, 6, 54)),
		AcrylicNoise = 0.96,
		TitleBarLine = Color3.fromRGB(77, 75, 126),
		Tab = Color3.fromRGB(126, 127, 180),
		Element = Color3.fromRGB(111, 108, 160),
		ElementBorder = Color3.fromRGB(32, 32, 59),
		InElementBorder = Color3.fromRGB(85, 83, 110),
		ElementTransparency = 0.87,
		ToggleSlider = Color3.fromRGB(120, 117, 160),
		ToggleToggled = Color3.fromRGB(30, 12, 68),
		SliderRail = Color3.fromRGB(117, 117, 160),
		DropdownFrame = Color3.fromRGB(161, 161, 200),
		DropdownHolder = Color3.fromRGB(35, 36, 80),
		DropdownBorder = Color3.fromRGB(32, 30, 65),
		DropdownOption = Color3.fromRGB(116, 116, 160),
		Keybind = Color3.fromRGB(110, 123, 160),
		Input = Color3.fromRGB(116, 112, 160),
		InputFocused = Color3.fromRGB(20, 10, 30),
		InputIndicator = Color3.fromRGB(136, 140, 190),
		Dialog = Color3.fromRGB(37, 37, 80),
		DialogHolder = Color3.fromRGB(24, 24, 65),
		DialogHolderLine = Color3.fromRGB(25, 26, 60),
		DialogButton = Color3.fromRGB(46, 44, 80),
		DialogButtonBorder = Color3.fromRGB(71, 72, 110),
		DialogBorder = Color3.fromRGB(72, 70, 100),
		DialogInput = Color3.fromRGB(55, 55, 85),
		DialogInputLine = Color3.fromRGB(133, 131, 190),
		Text = Color3.fromRGB(240, 240, 240),
		SubText = Color3.fromRGB(170, 170, 170),
		Hover = Color3.fromRGB(119, 121, 160),
		HoverChange = 0.04,
	},
	Forest = {
		Name = "Forest",
		Accent = Color3.fromRGB(46, 141, 70),
		AcrylicMain = Color3.fromRGB(20, 35, 25),
		AcrylicBorder = Color3.fromRGB(50, 90, 60),
		AcrylicGradient = ColorSequence.new(Color3.fromRGB(15, 35, 20), Color3.fromRGB(20, 40, 25)),
		AcrylicNoise = 0.92,
		TitleBarLine = Color3.fromRGB(60, 100, 70),
		Tab = Color3.fromRGB(80, 140, 90),
		Element = Color3.fromRGB(70, 120, 80),
		ElementBorder = Color3.fromRGB(30, 50, 35),
		InElementBorder = Color3.fromRGB(60, 90, 70),
		ElementTransparency = 0.87,
		ToggleSlider = Color3.fromRGB(90, 150, 100),
		ToggleToggled = Color3.fromRGB(19, 57, 21),
		SliderRail = Color3.fromRGB(90, 150, 100),
		DropdownFrame = Color3.fromRGB(100, 160, 110),
		DropdownHolder = Color3.fromRGB(35, 60, 40),
		DropdownBorder = Color3.fromRGB(30, 50, 35),
		DropdownOption = Color3.fromRGB(90, 150, 100),
		Keybind = Color3.fromRGB(90, 150, 100),
		Input = Color3.fromRGB(90, 150, 100),
		InputFocused = Color3.fromRGB(15, 25, 18),
		InputIndicator = Color3.fromRGB(110, 170, 120),
		InputIndicatorFocus = Color3.fromRGB(46, 141, 70),
		Dialog = Color3.fromRGB(35, 60, 40),
		DialogHolder = Color3.fromRGB(30, 50, 35),
		DialogHolderLine = Color3.fromRGB(25, 45, 30),
		DialogButton = Color3.fromRGB(35, 60, 40),
		DialogButtonBorder = Color3.fromRGB(70, 110, 80),
		DialogBorder = Color3.fromRGB(60, 100, 70),
		DialogInput = Color3.fromRGB(45, 70, 50),
		DialogInputLine = Color3.fromRGB(100, 160, 110),
		Text = Color3.fromRGB(240, 240, 240),
		SubText = Color3.fromRGB(170, 170, 170),
		Hover = Color3.fromRGB(90, 150, 100),
		HoverChange = 0.04
	},
	Sunset = {
		Name = "Sunset",
		Accent = Color3.fromRGB(255, 128, 0),
		AcrylicMain = Color3.fromRGB(40, 25, 25),
		AcrylicBorder = Color3.fromRGB(130, 80, 60),
		AcrylicGradient = ColorSequence.new(Color3.fromRGB(70, 35, 20), Color3.fromRGB(60, 30, 20)),
		AcrylicNoise = 0.92,
		TitleBarLine = Color3.fromRGB(140, 90, 70),
		Tab = Color3.fromRGB(180, 120, 90),
		Element = Color3.fromRGB(160, 100, 70),
		ElementBorder = Color3.fromRGB(70, 40, 30),
		InElementBorder = Color3.fromRGB(110, 70, 50),
		ElementTransparency = 0.87,
		ToggleSlider = Color3.fromRGB(180, 110, 80),
		ToggleToggled = Color3.fromRGB(62, 34, 21),
		SliderRail = Color3.fromRGB(180, 110, 80),
		DropdownFrame = Color3.fromRGB(190, 130, 100),
		DropdownHolder = Color3.fromRGB(60, 35, 25),
		DropdownBorder = Color3.fromRGB(70, 40, 30),
		DropdownOption = Color3.fromRGB(180, 110, 80),
		Keybind = Color3.fromRGB(180, 110, 80),
		Input = Color3.fromRGB(180, 110, 80),
		InputFocused = Color3.fromRGB(30, 20, 15),
		InputIndicator = Color3.fromRGB(200, 130, 100),
		InputIndicatorFocus = Color3.fromRGB(255, 128, 0),
		Dialog = Color3.fromRGB(60, 35, 25),
		DialogHolder = Color3.fromRGB(50, 30, 20),
		DialogHolderLine = Color3.fromRGB(45, 25, 15),
		DialogButton = Color3.fromRGB(60, 35, 25),
		DialogButtonBorder = Color3.fromRGB(100, 65, 45),
		DialogBorder = Color3.fromRGB(90, 55, 40),
		DialogInput = Color3.fromRGB(70, 45, 35),
		DialogInputLine = Color3.fromRGB(190, 120, 90),
		Text = Color3.fromRGB(240, 240, 240),
		SubText = Color3.fromRGB(170, 170, 170),
		Hover = Color3.fromRGB(180, 110, 80),
		HoverChange = 0.04
	},
	Ocean = {
		Name = "Ocean",
		Accent = Color3.fromRGB(0, 141, 255),
		AcrylicMain = Color3.fromRGB(20, 25, 40),
		AcrylicBorder = Color3.fromRGB(40, 60, 100),
		AcrylicGradient = ColorSequence.new(Color3.fromRGB(15, 25, 45), Color3.fromRGB(20, 30, 50)),
		AcrylicNoise = 0.92,
		TitleBarLine = Color3.fromRGB(50, 70, 120),
		Tab = Color3.fromRGB(70, 90, 160),
		Element = Color3.fromRGB(60, 80, 140),
		ElementBorder = Color3.fromRGB(30, 40, 70),
		InElementBorder = Color3.fromRGB(50, 60, 100),
		ElementTransparency = 0.87,
		ToggleSlider = Color3.fromRGB(80, 100, 170),
		ToggleToggled = Color3.fromRGB(11, 35, 67),
		SliderRail = Color3.fromRGB(80, 100, 170),
		DropdownFrame = Color3.fromRGB(90, 110, 180),
		DropdownHolder = Color3.fromRGB(25, 35, 60),
		DropdownBorder = Color3.fromRGB(30, 40, 70),
		DropdownOption = Color3.fromRGB(80, 100, 170),
		Keybind = Color3.fromRGB(80, 100, 170),
		Input = Color3.fromRGB(80, 100, 170),
		InputFocused = Color3.fromRGB(15, 20, 35),
		InputIndicator = Color3.fromRGB(100, 120, 190),
		InputIndicatorFocus = Color3.fromRGB(0, 141, 255),
		Dialog = Color3.fromRGB(25, 35, 60),
		DialogHolder = Color3.fromRGB(20, 30, 55),
		DialogHolderLine = Color3.fromRGB(15, 25, 50),
		DialogButton = Color3.fromRGB(25, 35, 60),
		DialogButtonBorder = Color3.fromRGB(45, 65, 110),
		DialogBorder = Color3.fromRGB(40, 60, 100),
		DialogInput = Color3.fromRGB(35, 45, 70),
		DialogInputLine = Color3.fromRGB(90, 110, 180),
		Text = Color3.fromRGB(240, 240, 240),
		SubText = Color3.fromRGB(170, 170, 170),
		Hover = Color3.fromRGB(80, 100, 170),
		HoverChange = 0.04
	},
	Emerald = {
		Name = "Emerald",
		Accent = Color3.fromRGB(0, 168, 107),
		AcrylicMain = Color3.fromRGB(20, 35, 30),
		AcrylicBorder = Color3.fromRGB(30, 100, 80),
		AcrylicGradient = ColorSequence.new(Color3.fromRGB(20, 55, 45), Color3.fromRGB(25, 60, 50)),
		AcrylicNoise = 0.92,
		TitleBarLine = Color3.fromRGB(40, 110, 90),
		Tab = Color3.fromRGB(50, 130, 100),
		Element = Color3.fromRGB(40, 120, 95),
		ElementBorder = Color3.fromRGB(25, 75, 60),
		InElementBorder = Color3.fromRGB(35, 85, 70),
		ElementTransparency = 0.87,
		ToggleSlider = Color3.fromRGB(45, 130, 100),
		ToggleToggled = Color3.fromRGB(15, 40, 30),
		SliderRail = Color3.fromRGB(45, 130, 100),
		DropdownFrame = Color3.fromRGB(55, 140, 110),
		DropdownHolder = Color3.fromRGB(20, 70, 55),
		DropdownBorder = Color3.fromRGB(25, 75, 60),
		DropdownOption = Color3.fromRGB(45, 130, 100),
		Keybind = Color3.fromRGB(45, 130, 100),
		Input = Color3.fromRGB(45, 130, 100),
		InputFocused = Color3.fromRGB(10, 35, 25),
		InputIndicator = Color3.fromRGB(55, 150, 120),
		InputIndicatorFocus = Color3.fromRGB(0, 168, 107),
		Dialog = Color3.fromRGB(20, 70, 55),
		DialogHolder = Color3.fromRGB(15, 65, 50),
		DialogHolderLine = Color3.fromRGB(15, 60, 45),
		DialogButton = Color3.fromRGB(20, 70, 55),
		DialogButtonBorder = Color3.fromRGB(30, 90, 70),
		DialogBorder = Color3.fromRGB(25, 85, 65),
		DialogInput = Color3.fromRGB(25, 75, 60),
		DialogInputLine = Color3.fromRGB(50, 140, 110),
		Text = Color3.fromRGB(240, 240, 240),
		SubText = Color3.fromRGB(170, 170, 170),
		Hover = Color3.fromRGB(45, 130, 100),
		HoverChange = 0.04
	},
	Sapphire = {
		Name = "Sapphire",
		Accent = Color3.fromRGB(0, 105, 255),
		AcrylicMain = Color3.fromRGB(24, 30, 85),
		AcrylicBorder = Color3.fromRGB(25, 80, 150),
		AcrylicGradient = ColorSequence.new(Color3.fromRGB(13, 33, 94), Color3.fromRGB(21, 44, 127)),
		AcrylicNoise = 0.88,
		TitleBarLine = Color3.fromRGB(50, 120, 200),
		Tab = Color3.fromRGB(60, 140, 220),
		Element = Color3.fromRGB(42, 98, 176),
		ElementBorder = Color3.fromRGB(23, 66, 113),
		InElementBorder = Color3.fromRGB(27, 65, 126),
		ElementTransparency = 0.85,
		ToggleSlider = Color3.fromRGB(50, 140, 210),
		ToggleToggled = Color3.fromRGB(20, 50, 80),
		SliderRail = Color3.fromRGB(50, 140, 210),
		DropdownFrame = Color3.fromRGB(60, 150, 230),
		DropdownHolder = Color3.fromRGB(15, 60, 100),
		DropdownBorder = Color3.fromRGB(30, 90, 140),
		DropdownOption = Color3.fromRGB(50, 140, 210),
		Keybind = Color3.fromRGB(50, 140, 210),
		Input = Color3.fromRGB(50, 140, 210),
		InputFocused = Color3.fromRGB(15, 40, 60),
		InputIndicator = Color3.fromRGB(60, 160, 240),
		InputIndicatorFocus = Color3.fromRGB(0, 105, 255),
		Dialog = Color3.fromRGB(10, 60, 100),
		DialogHolder = Color3.fromRGB(15, 50, 90),
		DialogHolderLine = Color3.fromRGB(15, 45, 80),
		DialogButton = Color3.fromRGB(10, 60, 100),
		DialogButtonBorder = Color3.fromRGB(30, 100, 160),
		DialogBorder = Color3.fromRGB(20, 80, 130),
		DialogInput = Color3.fromRGB(30, 90, 140),
		DialogInputLine = Color3.fromRGB(55, 150, 230),
		Text = Color3.fromRGB(240, 240, 240),
		SubText = Color3.fromRGB(170, 170, 170),
		Hover = Color3.fromRGB(50, 140, 210),
		HoverChange = 0.05
	},
	Cloud = {
		Name = "Cloud",
		Accent = Color3.fromRGB(27, 114, 138),
		AcrylicMain = Color3.fromRGB(13, 62, 77),
		AcrylicBorder = Color3.fromRGB(80, 118, 130),
		AcrylicGradient = ColorSequence.new(Color3.fromRGB(51, 74, 83), Color3.fromRGB(4, 47, 66)),
		AcrylicNoise = 0.94,
		TitleBarLine = Color3.fromRGB(97, 97, 97),
		Tab = Color3.fromRGB(126, 175, 180),
		Element = Color3.fromRGB(66, 130, 160),
		ElementBorder = Color3.fromRGB(40, 100, 122),
		InElementBorder = Color3.fromRGB(75, 109, 110),
		ElementTransparency = 0.87,
		ToggleSlider = Color3.fromRGB(100, 152, 160),
		ToggleToggled = Color3.fromRGB(26, 59, 80),
		SliderRail = Color3.fromRGB(115, 150, 160),
		DropdownFrame = Color3.fromRGB(158, 194, 200),
		DropdownHolder = Color3.fromRGB(39, 99, 116),
		DropdownBorder = Color3.fromRGB(33, 119, 120),
		DropdownOption = Color3.fromRGB(121, 152, 160),
		Keybind = Color3.fromRGB(108, 153, 160),
		Input = Color3.fromRGB(112, 156, 160),
		InputFocused = Color3.fromRGB(14, 35, 40),
		InputIndicator = Color3.fromRGB(137, 181, 190),
		Dialog = Color3.fromRGB(11, 75, 88),
		DialogHolder = Color3.fromRGB(18, 77, 93),
		DialogHolderLine = Color3.fromRGB(33, 76, 86),
		DialogButton = Color3.fromRGB(43, 72, 80),
		DialogButtonBorder = Color3.fromRGB(62, 100, 110),
		DialogBorder = Color3.fromRGB(26, 86, 100),
		DialogInput = Color3.fromRGB(4, 97, 107),
		DialogInputLine = Color3.fromRGB(70, 120, 130),
		Text = Color3.fromRGB(209, 240, 233),
		SubText = Color3.fromRGB(170, 170, 170),
		Hover = Color3.fromRGB(112, 155, 160),
		HoverChange = 0.04,
	},
	Grape = {
		Name = "Grape",
		Accent = Color3.fromRGB(183, 176, 223),
		AcrylicMain = Color3.fromRGB(0, 0, 0),
		AcrylicBorder = Color3.fromRGB(20, 20, 20),
		AcrylicGradient = ColorSequence.new(Color3.fromRGB(6, 0, 16), Color3.fromRGB(6, 0, 16)),
		AcrylicNoise = 1,
		TitleBarLine = Color3.fromRGB(25, 25, 25),
		Tab = Color3.fromRGB(40, 40, 40),
		Element = Color3.fromRGB(15, 15, 15),
		ElementBorder = Color3.fromRGB(6, 0, 16),
		InElementBorder = Color3.fromRGB(40, 40, 40),
		ElementTransparency = 1,
		ToggleSlider = Color3.fromRGB(255, 255, 255),
		ToggleToggled = Color3.fromRGB(19, 16, 36),
		SliderRail = Color3.fromRGB(40, 40, 40),
		DropdownFrame = Color3.fromRGB(20, 20, 20),
		DropdownHolder = Color3.fromRGB(12, 0, 34),
		DropdownBorder = Color3.fromRGB(6, 0, 16),
		DropdownOption = Color3.fromRGB(40, 40, 40),
		Keybind = Color3.fromRGB(40, 40, 40),
		Input = Color3.fromRGB(40, 40, 40),
		InputFocused = Color3.fromRGB(6, 0, 16),
		InputIndicator = Color3.fromRGB(60, 60, 60),
		InputIndicatorFocus = Color3.fromRGB(255, 255, 255),
		Dialog = Color3.fromRGB(7, 0, 18),
		DialogHolder = Color3.fromRGB(7, 0, 18),
		DialogHolderLine = Color3.fromRGB(7, 0, 18),
		DialogButton = Color3.fromRGB(13, 0, 33),
		DialogButtonBorder = Color3.fromRGB(30, 30, 30),
		DialogBorder = Color3.fromRGB(27, 27, 27),
		DialogInput = Color3.fromRGB(7, 0, 18),
		DialogInputLine = Color3.fromRGB(60, 60, 60),
		Text = Color3.fromRGB(255, 255, 255),
		SubText = Color3.fromRGB(123, 144, 170),
		Hover = Color3.fromRGB(40, 40, 40),
		HoverChange = 0.04
	},
	Bloody = {
		Name = "Bloody",
		Accent = Color3.fromRGB(144, 0, 0),
		AcrylicMain = Color3.fromRGB(61, 0, 0),
		AcrylicBorder = Color3.fromRGB(86, 0, 0),
		AcrylicGradient = ColorSequence.new(Color3.fromRGB(90, 0, 0), Color3.fromRGB(100, 0, 0)),
		AcrylicNoise = 0.92,
		TitleBarLine = Color3.fromRGB(126, 0, 0),
		Tab = Color3.fromRGB(134, 0, 0),
		Element = Color3.fromRGB(156, 0, 0),
		ElementBorder = Color3.fromRGB(91, 0, 0),
		InElementBorder = Color3.fromRGB(106, 0, 0),
		ElementTransparency = 0.86,
		ToggleSlider = Color3.fromRGB(130, 5, 5),
		ToggleToggled = Color3.fromRGB(66, 0, 0),
		SliderRail = Color3.fromRGB(150, 30, 30),
		DropdownFrame = Color3.fromRGB(150, 30, 30),
		DropdownHolder = Color3.fromRGB(79, 0, 0),
		DropdownBorder = Color3.fromRGB(116, 0, 0),
		DropdownOption = Color3.fromRGB(150, 30, 30),
		Keybind = Color3.fromRGB(150, 30, 30),
		Input = Color3.fromRGB(150, 30, 30),
		InputFocused = Color3.fromRGB(40, 10, 10),
		InputIndicator = Color3.fromRGB(113, 1, 1),
		Dialog = Color3.fromRGB(85, 0, 1),
		DialogHolder = Color3.fromRGB(77, 0, 8),
		DialogHolderLine = Color3.fromRGB(88, 4, 4),
		DialogButton = Color3.fromRGB(115, 14, 21),
		DialogButtonBorder = Color3.fromRGB(83, 0, 1),
		DialogBorder = Color3.fromRGB(43, 4, 5),
		DialogInput = Color3.fromRGB(108, 20, 21),
		DialogInputLine = Color3.fromRGB(91, 1, 1),
		Text = Color3.fromRGB(240, 240, 240),
		SubText = Color3.fromRGB(131, 131, 131),
		Hover = Color3.fromRGB(181, 0, 0),
		HoverChange = 0.04
	},
	Arctic = {
		Name = "Arctic",
		Accent = Color3.fromRGB(64, 224, 255),
		AcrylicMain = Color3.fromRGB(10, 18, 25),
		AcrylicBorder = Color3.fromRGB(35, 55, 70),
		AcrylicGradient = ColorSequence.new(Color3.fromRGB(15, 25, 35), Color3.fromRGB(18, 30, 40)),
		AcrylicNoise = 0.94,
		TitleBarLine = Color3.fromRGB(45, 70, 90),
		Tab = Color3.fromRGB(70, 110, 140),
		Element = Color3.fromRGB(60, 95, 120),
		ElementBorder = Color3.fromRGB(60, 95, 120),
		InElementBorder = Color3.fromRGB(70, 110, 140),
		ElementTransparency = 0.88,
		ToggleSlider = Color3.fromRGB(90, 140, 180),
		ToggleToggled = Color3.fromRGB(15, 25, 35),
		SliderRail = Color3.fromRGB(90, 140, 180),
		DropdownFrame = Color3.fromRGB(110, 170, 220),
		DropdownHolder = Color3.fromRGB(30, 45, 60),
		DropdownBorder = Color3.fromRGB(60, 95, 120),
		DropdownOption = Color3.fromRGB(90, 140, 180),
		Keybind = Color3.fromRGB(90, 140, 180),
		Input = Color3.fromRGB(90, 140, 180),
		InputFocused = Color3.fromRGB(10, 18, 25),
		InputIndicator = Color3.fromRGB(130, 200, 255),
		InputIndicatorFocus = Color3.fromRGB(64, 224, 255),
		Dialog = Color3.fromRGB(30, 45, 60),
		DialogHolder = Color3.fromRGB(18, 30, 40),
		DialogHolderLine = Color3.fromRGB(15, 25, 35),
		DialogButton = Color3.fromRGB(30, 45, 60),
		DialogButtonBorder = Color3.fromRGB(45, 70, 90),
		DialogBorder = Color3.fromRGB(40, 60, 80),
		DialogInput = Color3.fromRGB(35, 55, 70),
		DialogInputLine = Color3.fromRGB(110, 170, 220),
		Text = Color3.fromRGB(240, 250, 255),
		SubText = Color3.fromRGB(180, 200, 220),
		Hover = Color3.fromRGB(90, 140, 180),
		HoverChange = 0.04
	}

}

local Library = {
	Version = "2.0.0",
	Brand = "BeeconUI",

	OpenFrames = {},
	Options = {},
	Themes = Themes.Names,
	Windows = {},

	Window = nil,
	WindowFrame = nil,
	Unloaded = false,

	Creator = nil,

	DialogOpen = false,
	UseAcrylic = false,
	Acrylic = false,
	Transparency = true,
	MinimizeKeybind = nil,
	MinimizeKey = Enum.KeyCode.LeftControl,
}

local function isMotor(value)
	local motorType = tostring(value):match("^Motor%((.+)%)$")

	if motorType then
		return true, motorType
	else
		return false
	end
end

local Connection = {}

Connection.__index = Connection

function Connection.new(signal, handler)
	return setmetatable({
		signal = signal,
		connected = true,
		_handler = handler,
	}, Connection)
end

function Connection:disconnect()
	if self.connected then
		self.connected = false

		for index, connection in pairs(self.signal._connections) do
			if connection == self then
				table.remove(self.signal._connections, index)
				return
			end
		end
	end
end

local Signal = {}
Signal.__index = Signal

function Signal.new()
	return setmetatable({
		_connections = {},
		_threads = {},
	}, Signal)
end

function Signal:fire(...)
	for _, connection in pairs(self._connections) do
		connection._handler(...)
	end

	for _, thread in pairs(self._threads) do
		coroutine.resume(thread, ...)
	end

	self._threads = {}
end

function Signal:connect(handler)
	local connection = Connection.new(self, handler)
	table.insert(self._connections, connection)
	return connection
end

function Signal:wait()
	table.insert(self._threads, coroutine.running())
	return coroutine.yield()
end

local Linear = {}
Linear.__index = Linear

function Linear.new(targetValue, options)
	assert(targetValue, "Missing argument #1: targetValue")

	options = options or {}

	return setmetatable({
		_targetValue = targetValue,
		_velocity = options.velocity or 1,
	}, Linear)
end

function Linear:step(state, dt)
	local position = state.value
	local velocity = self._velocity
	local goal = self._targetValue

	local dPos = dt * velocity

	local complete = dPos >= math.abs(goal - position)
	position = position + dPos * (goal > position and 1 or -1)
	if complete then
		position = self._targetValue
		velocity = 0
	end

	return {
		complete = complete,
		value = position,
		velocity = velocity,
	}
end

local Instant = {}
Instant.__index = Instant

function Instant.new(targetValue)
	return setmetatable({
		_targetValue = targetValue,
	}, Instant)
end

function Instant:step()
	return {
		complete = true,
		value = self._targetValue,
	}
end

local VELOCITY_THRESHOLD = 0.001
local POSITION_THRESHOLD = 0.001

local EPS = 0.0001

local Spring = {}
Spring.__index = Spring

function Spring.new(targetValue, options)
	assert(targetValue, "Missing argument #1: targetValue")
	options = options or {}

	return setmetatable({
		_targetValue = targetValue,
		_frequency = options.frequency or 4,
		_dampingRatio = options.dampingRatio or 1,
	}, Spring)
end

function Spring:step(state, dt)


	local d = self._dampingRatio
	local f = self._frequency * 2 * math.pi
	local g = self._targetValue
	local p0 = state.value
	local v0 = state.velocity or 0

	local offset = p0 - g
	local decay = math.exp(-d * f * dt)

	local p1, v1

	if d == 1 then
		p1 = (offset * (1 + f * dt) + v0 * dt) * decay + g
		v1 = (v0 * (1 - f * dt) - offset * (f * f * dt)) * decay
	elseif d < 1 then
		local c = math.sqrt(1 - d * d)

		local i = math.cos(f * c * dt)
		local j = math.sin(f * c * dt)



		local z
		if c > EPS then
			z = j / c
		else
			local a = dt * f
			z = a + ((a * a) * (c * c) * (c * c) / 20 - c * c) * (a * a * a) / 6
		end



		local y
		if f * c > EPS then
			y = j / (f * c)
		else
			local b = f * c
			y = dt + ((dt * dt) * (b * b) * (b * b) / 20 - b * b) * (dt * dt * dt) / 6
		end

		p1 = (offset * (i + d * z) + v0 * y) * decay + g
		v1 = (v0 * (i - z * d) - offset * (z * f)) * decay
	else
		local c = math.sqrt(d * d - 1)

		local r1 = -f * (d - c)
		local r2 = -f * (d + c)

		local co2 = (v0 - offset * r1) / (2 * f * c)
		local co1 = offset - co2

		local e1 = co1 * math.exp(r1 * dt)
		local e2 = co2 * math.exp(r2 * dt)

		p1 = e1 + e2 + g
		v1 = e1 * r1 + e2 * r2
	end

	local complete = math.abs(v1) < VELOCITY_THRESHOLD and math.abs(p1 - g) < POSITION_THRESHOLD

	return {
		complete = complete,
		value = complete and g or p1,
		velocity = v1,
	}
end

local noop = function() end

local BaseMotor = {}
BaseMotor.__index = BaseMotor

function BaseMotor.new()
	return setmetatable({
		_onStep = Signal.new(),
		_onStart = Signal.new(),
		_onComplete = Signal.new(),
	}, BaseMotor)
end

function BaseMotor:onStep(handler)
	return self._onStep:connect(handler)
end

function BaseMotor:onStart(handler)
	return self._onStart:connect(handler)
end

function BaseMotor:onComplete(handler)
	return self._onComplete:connect(handler)
end

function BaseMotor:start()
	if not self._connection then
		self._connection = RunService.RenderStepped:Connect(function(deltaTime)
			self:step(deltaTime)
		end)
	end
end

function BaseMotor:stop()
	if self._connection then
		self._connection:Disconnect()
		self._connection = nil
	end
end
BaseMotor.destroy = BaseMotor.stop

BaseMotor.step = noop
BaseMotor.getValue = noop
BaseMotor.setGoal = noop

function BaseMotor:__tostring()
	return "Motor"
end

local SingleMotor = setmetatable({}, BaseMotor)
SingleMotor.__index = SingleMotor

function SingleMotor.new(initialValue, useImplicitConnections)
	assert(initialValue, "Missing argument #1: initialValue")
	assert(typeof(initialValue) == "number", "initialValue must be a number!")

	local self = setmetatable(BaseMotor.new(), SingleMotor)

	if useImplicitConnections ~= nil then
		self._useImplicitConnections = useImplicitConnections
	else
		self._useImplicitConnections = true
	end

	self._goal = nil
	self._state = {
		complete = true,
		value = initialValue,
	}

	return self
end

function SingleMotor:step(deltaTime)
	if self._state.complete then
		return true
	end

	local newState = self._goal:step(self._state, deltaTime)

	self._state = newState
	self._onStep:fire(newState.value)

	if newState.complete then
		if self._useImplicitConnections then
			self:stop()
		end

		self._onComplete:fire()
	end

	return newState.complete
end

function SingleMotor:getValue()
	return self._state.value
end

function SingleMotor:setGoal(goal)
	self._state.complete = false
	self._goal = goal

	self._onStart:fire()

	if self._useImplicitConnections then
		self:start()
	end
end

function SingleMotor:__tostring()
	return "Motor(Single)"
end

local GroupMotor = setmetatable({}, BaseMotor)
GroupMotor.__index = GroupMotor

local function toMotor(value)
	if isMotor(value) then
		return value
	end

	local valueType = typeof(value)

	if valueType == "number" then
		return SingleMotor.new(value, false)
	elseif valueType == "table" then
		return GroupMotor.new(value, false)
	end

	error(("Unable to convert %q to motor; type %s is unsupported"):format(value, valueType), 2)
end

function GroupMotor.new(initialValues, useImplicitConnections)
	assert(initialValues, "Missing argument #1: initialValues")
	assert(typeof(initialValues) == "table", "initialValues must be a table!")
	assert(
		not initialValues.step,
		'initialValues contains disallowed property "step". Did you mean to put a table of values here?'
	)

	local self = setmetatable(BaseMotor.new(), GroupMotor)

	if useImplicitConnections ~= nil then
		self._useImplicitConnections = useImplicitConnections
	else
		self._useImplicitConnections = true
	end

	self._complete = true
	self._motors = {}

	for key, value in pairs(initialValues) do
		self._motors[key] = toMotor(value)
	end

	return self
end

function GroupMotor:step(deltaTime)
	if self._complete then
		return true
	end

	local allMotorsComplete = true

	for _, motor in pairs(self._motors) do
		local complete = motor:step(deltaTime)
		if not complete then

			allMotorsComplete = false
		end
	end

	self._onStep:fire(self:getValue())

	if allMotorsComplete then
		if self._useImplicitConnections then
			self:stop()
		end

		self._complete = true
		self._onComplete:fire()
	end

	return allMotorsComplete
end

function GroupMotor:setGoal(goals)
	assert(not goals.step, 'goals contains disallowed property "step". Did you mean to put a table of goals here?')

	self._complete = false
	self._onStart:fire()

	for key, goal in pairs(goals) do
		local motor = assert(self._motors[key], ("Unknown motor for key %s"):format(key))
		motor:setGoal(goal)
	end

	if self._useImplicitConnections then
		self:start()
	end
end

function GroupMotor:getValue()
	local values = {}

	for key, motor in pairs(self._motors) do
		values[key] = motor:getValue()
	end

	return values
end

function GroupMotor:__tostring()
	return "Motor(Group)"
end

local Flipper = {
	SingleMotor = SingleMotor,
	GroupMotor = GroupMotor,

	Instant = Instant,
	Linear = Linear,
	Spring = Spring,

	isMotor = isMotor,
}

local Creator = {
	Registry = {},
	Signals = {},
	TransparencyMotors = {},
	DefaultProperties = {
		ScreenGui = {
			ResetOnSpawn = false,
			ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
		},
		Frame = {
			BackgroundColor3 = Color3.new(1, 1, 1),
			BorderColor3 = Color3.new(0, 0, 0),
			BorderSizePixel = 0,
		},
		ScrollingFrame = {
			BackgroundColor3 = Color3.new(1, 1, 1),
			BorderColor3 = Color3.new(0, 0, 0),
			ScrollBarImageColor3 = Color3.new(0, 0, 0),
		},
		TextLabel = {
			BackgroundColor3 = Color3.new(1, 1, 1),
			BorderColor3 = Color3.new(0, 0, 0),
			Font = Enum.Font.SourceSans,
			Text = "",
			TextColor3 = Color3.new(0, 0, 0),
			BackgroundTransparency = 1,
			TextSize = 14,
		},
		TextButton = {
			BackgroundColor3 = Color3.new(1, 1, 1),
			BorderColor3 = Color3.new(0, 0, 0),
			AutoButtonColor = false,
			Font = Enum.Font.SourceSans,
			Text = "",
			TextColor3 = Color3.new(0, 0, 0),
			TextSize = 14,
		},
		TextBox = {
			BackgroundColor3 = Color3.new(1, 1, 1),
			BorderColor3 = Color3.new(0, 0, 0),
			ClearTextOnFocus = false,
			Font = Enum.Font.SourceSans,
			Text = "",
			TextColor3 = Color3.new(0, 0, 0),
			TextSize = 14,
		},
		ImageLabel = {
			BackgroundTransparency = 1,
			BackgroundColor3 = Color3.new(1, 1, 1),
			BorderColor3 = Color3.new(0, 0, 0),
			BorderSizePixel = 0,
		},
		ImageButton = {
			BackgroundColor3 = Color3.new(1, 1, 1),
			BorderColor3 = Color3.new(0, 0, 0),
			AutoButtonColor = false,
		},
		CanvasGroup = {
			BackgroundColor3 = Color3.new(1, 1, 1),
			BorderColor3 = Color3.new(0, 0, 0),
			BorderSizePixel = 0,
		},
	},
}

local function ApplyCustomProps(Object, Props)
	if Props.ThemeTag then
		Creator.AddThemeObject(Object, Props.ThemeTag)
	end
end

function Creator.AddSignal(Signal, Function)
	local Connected = Signal:Connect(Function)
	table.insert(Creator.Signals, Connected)
	return Connected
end

function Creator.Disconnect()
	for Idx = #Creator.Signals, 1, -1 do
		local Connection = table.remove(Creator.Signals, Idx)
		if Connection.Disconnect then
			Connection:Disconnect()
		end
	end
end

Creator.Themes = Themes
Creator.Theme = Creator.Theme or "Beecon"

local function applyThemePropsToObject(Object, Properties)
	if not Object or type(Properties) ~= "table" then
		return
	end
	for Property, ColorIdx in next, Properties do
		local themeValue = Creator.GetThemeProperty(ColorIdx)
		if themeValue ~= nil then
			pcall(function()
				Object[Property] = themeValue
			end)
		end
	end
end

function Creator.GetThemeProperty(Property)
	local themeName = Library.Theme or Creator.Theme or "Beecon"
	local activeTheme = Themes[themeName] or Creator.Themes[themeName]
	if activeTheme and activeTheme[Property] ~= nil then
		return activeTheme[Property]
	end
	if Themes.Beecon and Themes.Beecon[Property] ~= nil then
		return Themes.Beecon[Property]
	end
	return Themes.Dark[Property]
end

function Creator.UpdateTheme()
	if Library.Theme and (Themes[Library.Theme] or Creator.Themes[Library.Theme]) then
		Creator.Theme = Library.Theme
	elseif not (Themes[Creator.Theme] or Creator.Themes[Creator.Theme]) then
		Creator.Theme = "Beecon"
		Library.Theme = "Beecon"
	end

	for Instance, Object in next, Creator.Registry do
		if Object and type(Object.Properties) == "table" then
			applyThemePropsToObject(Instance, Object.Properties)
		end
	end

	local transparency = Creator.GetThemeProperty("ElementTransparency")
	if transparency ~= nil then
		for _, Motor in next, Creator.TransparencyMotors do
			pcall(function()
				Motor:setGoal(Flipper.Instant.new(transparency))
			end)
		end
	end
end

function Creator.AddThemeObject(Object, Properties)
	local Idx = #Creator.Registry + 1
	local Data = {
		Object = Object,
		Properties = Properties,
		Idx = Idx,
	}

	Creator.Registry[Object] = Data
	applyThemePropsToObject(Object, Properties)
	return Object
end

function Creator.OverrideTag(Object, Properties)
	if Creator.Registry[Object] then
		Creator.Registry[Object].Properties = Properties
	else
		Creator.Registry[Object] = { Object = Object, Properties = Properties, Idx = #Creator.Registry + 1 }
	end
	applyThemePropsToObject(Object, Properties)
end

local MiniMessageColors = {
	["black"] = "#000000",
	["dark_blue"] = "#0000AA",
	["dark_green"] = "#00AA00",
	["dark_aqua"] = "#00AAAA",
	["dark_red"] = "#AA0000",
	["dark_purple"] = "#AA00AA",
	["gold"] = "#FFAA00",
	["gray"] = "#AAAAAA",
	["grey"] = "#AAAAAA",
	["dark_gray"] = "#555555",
	["dark_grey"] = "#555555",
	["blue"] = "#5555FF",
	["green"] = "#55FF55",
	["aqua"] = "#55FFFF",
	["cyan"] = "#55FFFF",
	["red"] = "#FF5555",
	["light_purple"] = "#FF55FF",
	["magenta"] = "#FF55FF",
	["yellow"] = "#FFFF55",
	["white"] = "#FFFFFF",
	["reset"] = "#FFFFFF",
	["orange"] = "#FFAA00",
	["pink"] = "#FF55FF",
	["lime"] = "#55FF55",
	["brown"] = "#AA5500",
}

local function MiniMessageToRichText(text)
	if type(text) ~= "string" or text == "" then
		return text
	end
	
	if not text:match("<[^>]+>") then
		return text
	end
	
	local result = text
	result = result:gsub("<br>", "\n")
	result = result:gsub("<br/>", "\n")
	result = result:gsub("<br />", "\n")
	result = result:gsub("<nl>", "\n")
	result = result:gsub("<newline>", "\n")
	
	result = result:gsub("<reset>", "</font></b></i></u></s>")
	
	result = result:gsub("<obfuscated>(.-)</obfuscated>", "%1")
	result = result:gsub("<obfuscated>", "")
	result = result:gsub("</obfuscated>", "")
	
	local function hexToRgb(hex)
		hex = hex:gsub("#", "")
		local r = tonumber("0x" .. hex:sub(1, 2))
		local g = tonumber("0x" .. hex:sub(3, 4))
		local b = tonumber("0x" .. hex:sub(5, 6))
		return r, g, b
	end
	
	local function rgbToHex(r, g, b)
		return string.format("#%02X%02X%02X", math.floor(r), math.floor(g), math.floor(b))
	end
	
	local function interpolateColor(color1Hex, color2Hex, t)
		local r1, g1, b1 = hexToRgb(color1Hex)
		local r2, g2, b2 = hexToRgb(color2Hex)
		local r = r1 + (r2 - r1) * t
		local g = g1 + (g2 - g1) * t
		local b = b1 + (b2 - b1) * t
		return rgbToHex(r, g, b)
	end
	
	for i = 1, 10 do
		local newResult = result:gsub("<gradient:([^>]+)>(.-)</gradient>", function(colorsStr, content)
			local colors = {}
			
			for colorMatch in colorsStr:gmatch("(#%x%x%x%x%x%x)") do
				table.insert(colors, colorMatch)
			end
			
			if #colors == 0 then
				for colorMatch in colorsStr:gmatch("(%x%x%x%x%x%x)") do
					table.insert(colors, "#" .. colorMatch)
				end
			end
			
			if #colors < 2 then
				if #colors == 1 then
					return '<font color="' .. colors[1] .. '">' .. content .. '</font>'
				else
					return content
				end
			end
			
			local cleanText = content:gsub("<[^>]+>", "")
			local textLength = #cleanText
			
			if textLength == 0 then
				return content
			end
			
			if textLength == 1 then
				return '<font color="' .. colors[1] .. '">' .. content .. '</font>'
			end
			
			local parts = {}
			local pos = 1
			local charIndex = 0
			
			while pos <= #content do
				if content:sub(pos, pos) == "<" then
					local tagEnd = content:find(">", pos)
					if tagEnd then
						local tag = content:sub(pos, tagEnd)
						table.insert(parts, {type = "tag", value = tag})
						pos = tagEnd + 1
					else
						table.insert(parts, {type = "char", value = content:sub(pos, pos), index = charIndex})
						charIndex = charIndex + 1
						pos = pos + 1
					end
				else
					local char = content:sub(pos, pos)
					table.insert(parts, {type = "char", value = char, index = charIndex})
					charIndex = charIndex + 1
					pos = pos + 1
				end
			end
			
			local function getGradientColor(t)
				t = math.max(0, math.min(1, t))
				
				if #colors == 2 then
					return interpolateColor(colors[1], colors[2], t)
				end
				
				local numSegments = #colors - 1
				local segmentSize = 1 / numSegments
				
				local segmentIndex = math.floor(t / segmentSize)
				if segmentIndex >= numSegments then
					segmentIndex = numSegments - 1
					t = 1.0
				end
				
				local segmentStart = segmentIndex * segmentSize
				local segmentEnd = (segmentIndex + 1) * segmentSize
				
				local segmentT = 0
				if segmentEnd > segmentStart then
					segmentT = (t - segmentStart) / (segmentEnd - segmentStart)
				else
					segmentT = (t >= segmentEnd) and 1.0 or 0.0
				end
				
				segmentT = math.max(0, math.min(1, segmentT))
				
				local color1Index = segmentIndex + 1
				local color2Index = segmentIndex + 2
				
				if color1Index < 1 then color1Index = 1 end
				if color2Index > #colors then color2Index = #colors end
				if color1Index > #colors then color1Index = #colors end
				
				return interpolateColor(colors[color1Index], colors[color2Index], segmentT)
			end
			
			local gradientText = ""
			local currentSegment = ""
			local currentColor = nil
			local segments = {}
			
			for _, part in ipairs(parts) do
				if part.type == "tag" then
					if currentSegment ~= "" and currentColor ~= nil then
						table.insert(segments, {text = currentSegment, color = currentColor})
						currentSegment = ""
						currentColor = nil
					end
					table.insert(segments, {text = part.value, color = nil})
				else
					local t = part.index / (textLength - 1)
					if textLength == 1 then t = 0 end
					local charColor = getGradientColor(t)
					
					if currentColor == charColor then
						currentSegment = currentSegment .. part.value
					else
						if currentSegment ~= "" and currentColor ~= nil then
							table.insert(segments, {text = currentSegment, color = currentColor})
						end
						currentSegment = part.value
						currentColor = charColor
					end
				end
			end
			
			if currentSegment ~= "" and currentColor ~= nil then
				table.insert(segments, {text = currentSegment, color = currentColor})
			end
			
			local hasTextSegments = false
			for _, segment in ipairs(segments) do
				if segment.text and segment.text ~= "" then
					hasTextSegments = true
					break
				end
			end
			
			if not hasTextSegments and textLength > 0 then
				local fallbackText = ""
				for i = 1, textLength do
					local t = (i - 1) / (textLength - 1)
					if textLength == 1 then t = 0 end
					local charColor = getGradientColor(t)
					local char = cleanText:sub(i, i)
					fallbackText = fallbackText .. '<font color="' .. charColor .. '">' .. char .. '</font>'
				end
				return fallbackText
			end
			
			for _, segment in ipairs(segments) do
				if segment.color and segment.text and segment.text ~= "" then
					gradientText = gradientText .. '<font color="' .. segment.color .. '">' .. segment.text .. '</font>'
				elseif segment.text then
					gradientText = gradientText .. segment.text
				end
			end
			
			if gradientText == "" or gradientText == nil or not gradientText:match('<font color=') then
				local fallbackText = ""
				for i = 1, textLength do
					local t = (i - 1) / (textLength - 1)
					if textLength == 1 then t = 0 end
					local charColor = getGradientColor(t)
					local char = cleanText:sub(i, i)
					fallbackText = fallbackText .. '<font color="' .. charColor .. '">' .. char .. '</font>'
				end
				return fallbackText
			end
			
			return gradientText
		end)
		if newResult == result then
			break
		end
		result = newResult
	end
	
	result = result:gsub("<color:(#%x%x%x%x%x%x)>(.-)</color>", '<font color="%1">%2</font>')
	result = result:gsub("<color:(#%x%x%x%x%x%x)>", '<font color="%1">')
	result = result:gsub("<color:(%x%x%x%x%x%x)>(.-)</color>", function(hex, content)
		return '<font color="#' .. hex .. '">' .. content .. '</font>'
	end)
	result = result:gsub("<color:(%x%x%x%x%x%x)>", function(hex)
		return '<font color="#' .. hex .. '">'
	end)
	result = result:gsub("</color>", "</font>")
	
	result = result:gsub("<(#%x%x%x%x%x%x)>(.-)</#%x%x%x%x%x%x>", '<font color="%1">%2</font>')
	result = result:gsub("<(#%x%x%x%x%x%x)>", '<font color="%1">')
	result = result:gsub("</(#%x%x%x%x%x%x)>", "</font>")
	
	local colorNames = {}
	for colorName, _ in pairs(MiniMessageColors) do
		table.insert(colorNames, colorName)
	end
	table.sort(colorNames, function(a, b) return #a > #b end)
	
	for _, colorName in ipairs(colorNames) do
		local hexColor = MiniMessageColors[colorName]
		result = result:gsub("<" .. colorName .. ">(.-)</" .. colorName .. ">", '<font color="' .. hexColor .. '">%1</font>')
		result = result:gsub("<" .. colorName .. ">", '<font color="' .. hexColor .. '">')
		result = result:gsub("</" .. colorName .. ">", "</font>")
	end
	
	result = result:gsub("<bold>(.-)</bold>", "<b>%1</b>")
	result = result:gsub("<bold>", "<b>")
	result = result:gsub("</bold>", "</b>")
	
	result = result:gsub("<italic>(.-)</italic>", "<i>%1</i>")
	result = result:gsub("<italic>", "<i>")
	result = result:gsub("</italic>", "</i>")
	
	result = result:gsub("<underline>(.-)</underline>", "<u>%1</u>")
	result = result:gsub("<underlined>(.-)</underlined>", "<u>%1</u>")
	result = result:gsub("<underline>", "<u>")
	result = result:gsub("<underlined>", "<u>")
	result = result:gsub("</underline>", "</u>")
	result = result:gsub("</underlined>", "</u>")
	
	result = result:gsub("<strikethrough>(.-)</strikethrough>", "<s>%1</s>")
	result = result:gsub("<strike>(.-)</strike>", "<s>%1</s>")
	result = result:gsub("<strikethrough>", "<s>")
	result = result:gsub("<strike>", "<s>")
	result = result:gsub("</strikethrough>", "</s>")
	result = result:gsub("</strike>", "</s>")
	
	result = result:gsub('<font color="[^"]+"></font>', "")
	
	result = result:gsub("</font></font>", "</font>")
	result = result:gsub("</b></b>", "</b>")
	result = result:gsub("</i></i>", "</i>")
	result = result:gsub("</u></u>", "</u>")
	result = result:gsub("</s></s>", "</s>")
	
	return result
end

local TextElements = {}
local TextElementConnections = {}

local function setupMiniMessageSupport(object, properties)
	if not (object:IsA("TextLabel") or object:IsA("TextButton") or object:IsA("TextBox")) then
		return
	end
	
	local richTextExplicitlySet = properties and properties.RichText ~= nil
	if not richTextExplicitlySet then
		object.RichText = true
	elseif properties.RichText == false then
		object.RichText = false
	end
	
	local lastText = object.Text or ""
	local isConverting = false
	
	local function convertTextIfNeeded(text)
		if not text or type(text) ~= "string" then
			return text
		end
		
		local hasRichTextTags = text:match('<font color="[^"]+">')
		
		if hasRichTextTags then
			return text
		end
		
		if text:match("<[^>]+>") then
		local hasMiniMessagePattern = 
			text:match("<%w+>") or
			text:match("<color:") or
			text:match("<#[%x%x%x%x%x%x]>") or
			text:match("<gradient:") or
			text:match("<reset>") or
			text:match("<obfuscated>") or
			text:match("</%w+>") or
			text:match("</color>")
			
			if hasMiniMessagePattern then
				if not object.RichText then
					object.RichText = true
				end
				return MiniMessageToRichText(text)
			end
		end
		
		return text
	end
	
	local connection = object:GetPropertyChangedSignal("Text"):Connect(function()
		if isConverting then
			return
		end
		
		local currentText = object.Text or ""
		
		if currentText ~= lastText then
			local converted = convertTextIfNeeded(currentText)
			if converted ~= currentText then
				isConverting = true
				object.Text = converted
				lastText = converted
				isConverting = false
			else
				lastText = currentText
			end
		end
	end)
	
	table.insert(TextElementConnections, connection)
	TextElements[object] = true
	
	if object.Text then
		local converted = convertTextIfNeeded(object.Text)
		if converted ~= object.Text then
			object.Text = converted
			lastText = converted
		end
	end
end

function Creator.New(Name, Properties, Children)
	local Object = Instance.new(Name)

	for Name, Value in next, Creator.DefaultProperties[Name] or {} do
		Object[Name] = Value
	end

	local originalText = Properties and Properties.Text

	for Name, Value in next, Properties or {} do
		if Name ~= "ThemeTag" then
			Object[Name] = Value
		end
	end
	
	if originalText and type(originalText) == "string" and originalText:match("<[^>]+>") then
		Object.Text = MiniMessageToRichText(originalText)
		if Properties and Properties.RichText == nil then
			Object.RichText = true
		end
	end

	for _, Child in next, Children or {} do
		Child.Parent = Object
	end

	ApplyCustomProps(Object, Properties)
	
	setupMiniMessageSupport(Object, Properties)
	
	return Object
end

function Creator.SpringMotor(Initial, Instance, Prop, IgnoreDialogCheck, ResetOnThemeChange)
	IgnoreDialogCheck = IgnoreDialogCheck or false
	ResetOnThemeChange = ResetOnThemeChange or false
	local Motor = Flipper.SingleMotor.new(Initial)
	Motor:onStep(function(value)
		Instance[Prop] = value
	end)

	if ResetOnThemeChange then
		table.insert(Creator.TransparencyMotors, Motor)
	end

	local function SetValue(Value, Ignore)
		Ignore = Ignore or false
		if not IgnoreDialogCheck then
			if not Ignore then
				if Prop == "BackgroundTransparency" and Library.DialogOpen then
					return
				end
			end
		end
		Motor:setGoal(Flipper.Spring.new(Value, { frequency = 8 }))
	end

	return Motor, SetValue
end

Library.Creator = Creator

Library.MiniMessageToRichText = MiniMessageToRichText

local New = Creator.New

local function getSafeGuiParent()
	if type(gethui) == "function" then
		local ok, hui = pcall(gethui)
		if ok and hui then
			return hui
		end
	end
	local okCg, cg = pcall(function()
		return game:GetService("CoreGui")
	end)
	if okCg and cg and pcall(function() local _ = cg.Name end) then
		return cg
	end
	return LocalPlayer:WaitForChild("PlayerGui")
end

local GUI = New("ScreenGui", {
	Name = "BeeconUI",
	ResetOnSpawn = false,
	DisplayOrder = 100,
	ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
	Parent = getSafeGuiParent(),
})
Library.GUI = GUI
ProtectGui(GUI)

Library.ScaleMode = "Auto"

Library.Languages = {
	"English",
	"Tiếng Việt",
	"Русский",
	"Español",
	"Português",
	"Bahasa Indonesia",
	"ไทย",
	"中文",
	"Türkçe",
	"Filipino",
}

local LANGUAGE_ALIASES = {
	["English"] = { "en", "English", "English" },
	english = { "en", "English", "English" },
	en = { "en", "English", "English" },
	["Tiếng Việt"] = { "vi", "Tiếng Việt", "Vietnamese" },
	vietnamese = { "vi", "Tiếng Việt", "Vietnamese" },
	["tiếng việt"] = { "vi", "Tiếng Việt", "Vietnamese" },
	["tieng viet"] = { "vi", "Tiếng Việt", "Vietnamese" },
	vi = { "vi", "Tiếng Việt", "Vietnamese" },
	["Русский"] = { "ru", "Русский", "Russian" },
	russian = { "ru", "Русский", "Russian" },
	["русский"] = { "ru", "Русский", "Russian" },
	ru = { "ru", "Русский", "Russian" },
	["Español"] = { "es", "Español", "Spanish" },
	spanish = { "es", "Español", "Spanish" },
	["español"] = { "es", "Español", "Spanish" },
	espanol = { "es", "Español", "Spanish" },
	es = { "es", "Español", "Spanish" },
	["Português"] = { "pt", "Português", "Portuguese" },
	portuguese = { "pt", "Português", "Portuguese" },
	["português"] = { "pt", "Português", "Portuguese" },
	portugues = { "pt", "Português", "Portuguese" },
	pt = { "pt", "Português", "Portuguese" },
	["Bahasa Indonesia"] = { "id", "Bahasa Indonesia", "Indonesian" },
	indonesian = { "id", "Bahasa Indonesia", "Indonesian" },
	["bahasa indonesia"] = { "id", "Bahasa Indonesia", "Indonesian" },
	id = { "id", "Bahasa Indonesia", "Indonesian" },
	["ไทย"] = { "th", "ไทย", "Thai" },
	thai = { "th", "ไทย", "Thai" },
	th = { "th", "ไทย", "Thai" },
	["中文"] = { "zh", "中文", "Chinese" },
	chinese = { "zh", "中文", "Chinese" },
	zh = { "zh", "中文", "Chinese" },
	["Türkçe"] = { "tr", "Türkçe", "Turkish" },
	turkish = { "tr", "Türkçe", "Turkish" },
	["türkçe"] = { "tr", "Türkçe", "Turkish" },
	turkce = { "tr", "Türkçe", "Turkish" },
	tr = { "tr", "Türkçe", "Turkish" },
	["Filipino"] = { "tl", "Filipino", "Filipino" },
	filipino = { "tl", "Filipino", "Filipino" },
	tagalog = { "tl", "Filipino", "Filipino" },
	tl = { "tl", "Filipino", "Filipino" },
}

Library.Language = "English"
Library.LanguageCode = "en"
Library.LanguageAscii = "English"
Library.AutoTranslate = true
Library._translatables = {}
Library._onLanguageChanged = {}
Library._settingLanguage = false
Library._translateCache = {}
Library._translateCacheCount = 0
Library._autoCache = {}
Library._autoCacheLoaded = {}
Library._autoPending = {}
Library._autoFailed = {}
Library._autoQueue = {}
Library._autoWorkerRunning = false
Library._autoBackoffUntil = 0

local GOOGLE_LANG_CODES = {
	vi = "vi",
	ru = "ru",
	es = "es",
	pt = "pt",
	id = "id",
	th = "th",
	zh = "zh-CN",
	tr = "tr",
	tl = "tl",
}

-- BEGIN I18N_DICTIONARY
local I18N_EXACT = {}
do (function(T)
	T["0 (disabled)"] = { vi = "0 (tắt)", ru = "0 (выкл.)", es = "0 (desactivado)", pt = "0 (desativado)", id = "0 (nonaktif)", th = "0 (ปิด)", zh = "0 (关闭)", tr = "0 (kapalı)", tl = "0 (naka-off)" }
	T["0 selected"] = { vi = "0 đã chọn", ru = "0 выбрано", es = "0 selecc.", pt = "0 selec.", id = "0 dipilih", th = "เลือก 0", zh = "已选 0 项", tr = "0 seçili", tl = "0 napili" }
	T["15 min"] = { vi = "15 phút", ru = "15 мин", es = "15 min", pt = "15 min", id = "15 mnt", th = "15 นาที", zh = "15 分钟", tr = "15 dk", tl = "15 min" }
	T["30 min (Glitter Refresh)"] = { vi = "30 phút (Làm mới bằng Glitter)", ru = "30 мин (с Glitter)", es = "30 min (Glitter)", pt = "30 min (Glitter)", id = "30 mnt (Glitter)", th = "30 นาที (รีเฟรช Glitter)", zh = "30 分钟 (亮粉续时)", tr = "30 dk (Glitter Yenilemeli)", tl = "30 min (Glitter Refresh)" }
	T["3600 (min 5)"] = { vi = "3600 (tối thiểu 5)", ru = "3600 (мин. 5)", es = "3600 (mín. 5)", pt = "3600 (mín. 5)", id = "3600 (min 5)", th = "3600 (ขั้นต่ำ 5)", zh = "3600 (最小 5)", tr = "3600 (en az 5)", tl = "3600 (min 5)" }
	T[">>NONE<<"] = { vi = ">>KHÔNG<<", ru = ">>НЕТ<<", es = ">>NINGUNO<<", pt = ">>NENHUM<<", id = ">>KOSONG<<", th = ">>ไม่มี<<", zh = ">>无<<", tr = ">>YOK<<", tl = ">>WALA<<" }
	T[">>SELECT<<"] = { vi = ">>CHỌN<<", ru = ">>ВЫБРАТЬ<<", es = ">>ELEGIR<<", pt = ">>ESCOLHER<<", id = ">>PILIH<<", th = ">>เลือก<<", zh = ">>请选择<<", tr = ">>SEÇ<<", tl = ">>PILIIN<<" }
	T["AI Advisor"] = { vi = "Cố vấn AI", ru = "ИИ-Советник", es = "Asesor IA", pt = "Consultor IA", id = "Penasihat AI", th = "ผู้ช่วย AI", zh = "AI 顾问", tr = "AI Danışman", tl = "AI Tagapayo" }
	T["AI Advisor Report"] = { vi = "Báo cáo Cố vấn AI", ru = "Отчёт ИИ-Советника", es = "Informe del Asesor IA", pt = "Relatório do Consultor IA", id = "Laporan Penasihat AI", th = "รายงานผู้ช่วย AI", zh = "AI 账号诊断报告", tr = "AI Danışman Raporu", tl = "Ulat ng AI Advisor" }
	T["AI Provider"] = { vi = "Nhà cung cấp AI", ru = "Провайдер ИИ", es = "Proveedor de IA", pt = "Provedor de IA", id = "Penyedia AI", th = "ผู้ให้บริการ AI", zh = "AI 服务提供商", tr = "AI Sağlayıcı", tl = "AI Provider" }
	T["API Key (Private - Never Exported)"] = { vi = "Khóa API (Riêng tư - Không bao giờ xuất)", ru = "API-ключ (Приватный)", es = "Clave API (Privada)", pt = "Chave API (Privada)", id = "Kunci API (Privat)", th = "คีย์ API (ส่วนตัว)", zh = "API 密钥 (绝不随分享码导出)", tr = "API Anahtarı (Gizli)", tl = "API Key (Pribado)" }
	T["About & Safety Notice"] = { vi = "Thông tin & Lưu ý an toàn", ru = "О скрипте и Безопасность", es = "Acerca de y Seguridad", pt = "Sobre e Segurança", id = "Tentang & Keamanan", th = "เกี่ยวกับและความปลอดภัย", zh = "关于与安全提示", tr = "Hakkında ve Güvenlik", tl = "Tungkol at Ligtas" }
	T["Account Diagnosis & Optimal Plan"] = { vi = "Chẩn đoán Tài khoản & Lộ trình Tối ưu", ru = "Диагностика аккаунта и План", es = "Diagnóstico y Plan Óptimo", pt = "Diagnóstico e Plano Ideal", id = "Diagnosis Akun & Rencana Optimal", th = "วิเคราะห์บัญชีและแผนที่ดีที่สุด", zh = "账号诊断与最优发展方案", tr = "Hesap Analizi ve En İyi Plan", tl = "Pagsusuri ng Account at Plano" }
	T["Account Role"] = { vi = "Vai trò Tài khoản", ru = "Роль аккаунта", es = "Rol de Cuenta", pt = "Função da Conta", id = "Peran Akun", th = "บทบาทของไอดีนี้", zh = "当前账号职责", tr = "Hesap Rolü", tl = "Papel ng Account" }
	T["Active Jump Power"] = { vi = "Bật Chỉnh lực Nhảy", ru = "Актив. силу прыжка", es = "Activar Fuerza de Salto", pt = "Ativar Força do Pulo", id = "Aktifkan Daya Lompat", th = "เปิดใช้พลังกระโดด", zh = "启用跳跃力修改", tr = "Zıplama Gücünü Aç", tl = "I-on ang Jump Power" }
	T["Active Planter Timers"] = { vi = "Thời gian Chậu cây Đang trồng", ru = "Таймеры активных плантеров", es = "Temporizadores de Macetas", pt = "Temporizadores de Vasos", id = "Timer Planter Aktif", th = "เวลาของกระถางที่กำลังปลูก", zh = "当前种植盆计时器", tr = "Aktif Saksı Zamanlayıcıları", tl = "Oras ng mga Aktibong Planter" }
	T["Active Planters"] = { vi = "Chậu cây Đang trồng", ru = "Активные плантеры", es = "Macetas Activas", pt = "Vasos Ativos", id = "Planter Aktif", th = "กระถางที่กำลังปลูก", zh = "当前种植盆进度", tr = "Aktif Saksılar", tl = "Mga Aktibong Planter" }
	T["Active Priority Order (Lower P# Runs First)"] = { vi = "Thứ tự Ưu tiên Hiện tại (P nhỏ chạy trước)", ru = "Порядок приоритетов (меньше P — выше)", es = "Orden de Prioridad (P menor primero)", pt = "Ordem de Prioridade (P menor antes)", id = "Urutan Prioritas Aktif (P Kecil Dulu)", th = "ลำดับความสำคัญปัจจุบัน (P น้อยทำก่อน)", zh = "当前任务执行队列 (P# 数字越小越优先)", tr = "Aktif Öncelik Sırası (Küçük P Önce)", tl = "Aktibong Prayoridad (Mababang P# Muna)" }
	T["Active Speed Power"] = { vi = "Bật Chỉnh Tốc độ Chạy", ru = "Актив. скорость", es = "Activar Velocidad", pt = "Ativar Velocidade", id = "Aktifkan Kecepatan", th = "เปิดใช้ปรับความเร็วเดิน", zh = "启用移速修改", tr = "Hız Gücünü Aç", tl = "I-on ang Speed Power" }
	T["Activities"] = { vi = "Hoạt động", ru = "Активности", es = "Actividades", pt = "Atividades", id = "Aktivitas", th = "กิจกรรม", zh = "活动", tr = "Etkinlikler", tl = "Mga Aktibidad" }
	T["Adaptive Stealth (CSKC Auto De-escalate)"] = { vi = "Ẩn danh Thích ứng (Tự giảm tốc CSKC)", ru = "Адаптивный стелс (авто-снижение скорости)", es = "Sigilo Adaptativo (Auto Reducir CSKC)", pt = "Furtividade Adaptativa (Auto Reduzir CSKC)", id = "Stealth Adaptif (Turunkan Kecepatan CSKC)", th = "พรางตัวอัตโนมัติ (ลดความเร็วเมื่อ CSKC ขึ้น)", zh = "自适应隐身保护 (CSKC 自动降速)", tr = "Uyarlanabilir Gizlilik (CSKC Düşür)", tl = "Adaptive Stealth (CSKC Auto De-escalate)" }
	T["Adjusts the window transparency."] = { vi = "Điều chỉnh độ mờ/trong suốt của cửa sổ.", ru = "Настраивает прозрачность окна.", es = "Ajusta la transparencia de la ventana.", pt = "Ajusta a transparência da janela.", id = "Mengatur transparansi jendela.", th = "ปรับความโปร่งใสของหน้าต่าง", zh = "调整窗口背景透明度。", tr = "Pencere şeffaflığını ayarlar.", tl = "Inaayos ang transparency ng window." }
	T["After farming a Puffshroom in a field, farm all remaining Puffshrooms there."] = { vi = "Sau khi hạ 1 Puffshroom trong bãi, tiếp tục farm hết các nấm còn lại ở bãi đó.", ru = "После сбора Пуффшрума на поле добивать все оставшиеся на нём грибы.", es = "Después de farmear un Puffshroom en un campo, farmea los restantes allí.", pt = "Após farmar um Puffshroom no campo, farme todos os restantes lá.", id = "Setelah Puffshroom selesai di ladang, lanjutkan farm semua sisanya.", th = "หลังจากฟาร์มเห็ดในทุ่งแล้ว ให้ฟาร์มเห็ดที่เหลือทั้งหมดในทุ่งนั้นต่อ", zh = "打完一朵蘑菇后，继续清理同一块花田内剩余的所有蘑菇。", tr = "Tarlada bir Puffshroom bitince oradaki kalan tüm Puffshroomları temizle.", tl = "Pagkatapos ng isang Puffshroom, i-farm ang lahat ng natitira sa field na iyon." }
	T["All"] = { vi = "Tất cả", ru = "Все", es = "Todos", pt = "Todos", id = "Semua", th = "ทั้งหมด", zh = "全选", tr = "Tümü", tl = "Lahat" }
	T["Allow Gather Interrupt"] = { vi = "Cho phép ngắt Farm để làm việc khác", ru = "Разрешить прерывание фарма", es = "Permitir Interrumpir Farmeo", pt = "Permitir Interromper Farm", id = "Izinkan Jeda Farm", th = "อนุญาตให้แทรกงานอื่นขณะฟาร์ม", zh = "允许打断当前采集执行高优任务", tr = "Toplamayı Bölmeye İzin Ver", tl = "Payagan ang Pagputol sa Farm" }
	T["Allow Gather Interrupts"] = { vi = "Cho phép Ngắt Farm", ru = "Разрешить прерывание фарма", es = "Permitir Interrumpir Farmeo", pt = "Permitir Interromper Farm", id = "Izinkan Interupsi Farm", th = "อนุญาตให้แทรกงานอื่นขณะฟาร์ม", zh = "允许高优先级任务打断采集", tr = "Toplama Kesintilerine İzin Ver", tl = "Payagan ang Gather Interrupts" }
	T["Allowed Puffshroom Fields (Empty = All)"] = { vi = "Bãi Puffshroom Cho phép (Trống = Tất cả)", ru = "Поля для Пуффшрумов (Пусто = Все)", es = "Campos de Puffshroom (Vacío = Todos)", pt = "Campos de Puffshroom (Vazio = Todos)", id = "Ladang Puffshroom (Kosong = Semua)", th = "ทุ่งพัฟชรูมที่อนุญาต (ว่าง = ทั้งหมด)", zh = "允许刷蘑菇的花田 (留空=全部)", tr = "İzinli Puffshroom Tarlaları", tl = "Mga Field ng Puffshroom (Walang laman = Lahat)" }
	T["Alt Party Sync Status"] = { vi = "Trạng thái Đồng bộ Party", ru = "Статус синхронизации пати", es = "Estado Sync Multi-Cuenta", pt = "Status Sync Multi-Contas", id = "Status Sync Pesta Alt", th = "สถานะซิงค์ Alt Party", zh = "多开组队同步状态", tr = "Alt Takım Senkron Durumu", tl = "Katayuan ng Alt Sync" }
	T["Always"] = { vi = "Luôn bật", ru = "Всегда", es = "Siempre", pt = "Sempre", id = "Selalu", th = "ตลอดเวลา", zh = "始终开启", tr = "Her Zaman", tl = "Palagi" }
	T["Amethyst"] = { vi = "Thạch anh tím", ru = "Аметист", es = "Amatista", pt = "Ametista", id = "Amethyst", th = "อเมทิสต์", zh = "紫水晶", tr = "Ametist", tl = "Amethyst" }
	T["Analyze Account (Instant Local AI)"] = { vi = "Phân tích Tài khoản (AI Cục bộ 0ms)", ru = "Анализ аккаунта (Мгнов. ИИ)", es = "Analizar Cuenta (IA Local)", pt = "Analisar Conta (IA Local)", id = "Analisis Akun (AI Lokal 0ms)", th = "วิเคราะห์บัญชี (AI ในเครื่องทันที)", zh = "分析当前账号 (毫秒级本地 AI)", tr = "Hesabı Analiz Et (Anında Yerel AI)", tl = "Suriin ang Account (Local AI)" }
	T["Anonymous"] = { vi = "Ẩn danh", ru = "Анонимный", es = "Anónimo", pt = "Anônimo", id = "Anonim", th = "ไม่ระบุชื่อ", zh = "匿名", tr = "Anonim", tl = "Anonymous" }
	T["Ant"] = { vi = "Thử thách Kiến", ru = "Муравьи (Ant)", es = "Hormigas", pt = "Formigas", id = "Semut", th = "ชาเลนจ์มด", zh = "蚂蚁挑战", tr = "Karınca", tl = "Ant Challenge" }
	T["Anti AFK"] = { vi = "Chống AFK", ru = "Анти-АФК", es = "Anti AFK", pt = "Anti AFK", id = "Anti AFK", th = "กันหลุด AFK", zh = "防挂机踢出", tr = "Anti AFK", tl = "Anti AFK" }
	T["Anti LAG"] = { vi = "Chống Giật / Giảm Đồ họa (Anti LAG)", ru = "Анти-Лаг (Оптимизация)", es = "Anti Lag (Rendimiento)", pt = "Anti Lag (Desempenho)", id = "Anti Lag (Ringan)", th = "ลดแล็ก (Anti LAG)", zh = "基础去特效防卡顿 (Anti LAG)", tr = "Anti Lag (Performans)", tl = "Anti LAG" }
	T["Any"] = { vi = "Bất kỳ", ru = "Любой", es = "Cualquiera", pt = "Qualquer", id = "Apa saja", th = "ใดก็ได้", zh = "任意", tr = "Herhangi", tl = "Kahit ano" }
	T["Applies a shared BSSCFG1:... code pasted above (Webhook & Discord ID stay untouched)."] = { vi = "Áp dụng mã cấu hình BSSCFG1:... đã dán ở trên (giữ nguyên Webhook và Discord ID).", ru = "Применяет вставленный код BSSCFG1:... (Вебхук и Discord ID не меняются).", es = "Aplica el código BSSCFG1:... pegado arriba (Webhook y Discord ID intactos).", pt = "Aplica o código BSSCFG1:... colado acima (Webhook e Discord ID intactos).", id = "Menerapkan kode BSSCFG1:... di atas (Webhook & Discord ID tetap aman).", th = "นำเข้าการตั้งค่าจากโค้ด BSSCFG1:... (ไม่ทับ Webhook และ Discord ID)", zh = "导入上方粘贴的 BSSCFG1:... 分享码（不会修改 Webhook 和 Discord ID）。", tr = "Yukarıdaki BSSCFG1:... kodunu uygular (Webhook ve Discord ID değişmez).", tl = "Inilalapat ang BSSCFG1:... code sa itaas (hindi gagalawin ang Webhook at Discord ID)." }
	T["Applies safe starter Farm + Quest + Sprinkler settings and starts gathering."] = { vi = "Áp dụng nhanh cấu hình Farm + Nhiệm vụ + Sprinkler an toàn và bắt đầu chạy.", ru = "Применяет безопасные настройки фарма, квестов и разбрызгивателей.", es = "Aplica ajustes seguros iniciales de farm, misiones y aspersores.", pt = "Aplica configurações seguras de farm, missões e aspersores.", id = "Menerapkan pengaturan awal aman untuk Farm + Misi + Sprinkler.", th = "ใช้การตั้งค่าฟาร์ม เควสต์ และสปริงเกอร์ที่ปลอดภัยและเริ่มทำงานทันที", zh = "应用安全的采集 + 任务 + 洒水器预设并立即开始。", tr = "Güvenli Farm + Görev + Fıskiye ayarlarını uygular ve başlatır.", tl = "Inilalapat ang ligtas na Farm + Misyon + Sprinkler settings." }
	T["Apply Recommended Settings (1-Click)"] = { vi = "Áp dụng Gợi ý Tối ưu (1 Nhấn)", ru = "Применить советы ИИ (1 клик)", es = "Aplicar Ajustes Recomendados", pt = "Aplicar Ajustes Recomendados", id = "Terapkan Saran AI (1-Klik)", th = "ใช้ค่าแนะนำทันที (คลิกเดียว)", zh = "一键应用 AI 推荐配置", tr = "Önerilen Ayarları Uygula (Tek Tık)", tl = "Gamitin ang Mga Rekomendasyon" }
	T["Apply Selected Beequip Preset"] = { vi = "Áp dụng Bộ Beequip đã chọn", ru = "Применить выбранный пресет", es = "Aplicar Perfil Seleccionado", pt = "Aplicar Perfil Selecionado", id = "Terapkan Preset Terpilih", th = "ใช้งานพรีเซ็ต Beequip ที่เลือก", zh = "一键应用选定蜜蜂装备预设", tr = "Seçili Beequip Setini Uygula", tl = "Gamitin ang Napiling Preset" }
	T["Aqua"] = { vi = "Xanh ngọc (Aqua)", ru = "Аква", es = "Aqua", pt = "Água", id = "Aqua", th = "อควา", zh = "水蓝", tr = "Su Mavisi", tl = "Aqua" }
	T["Are you sure you want to unload the interface?"] = { vi = "Bạn có chắc muốn đóng giao diện không?", ru = "Вы уверены, что хотите закрыть интерфейс?", es = "¿Seguro que quieres cerrar la interfaz?", pt = "Tem certeza que deseja fechar a interface?", id = "Yakin ingin menutup antarmuka?", th = "คุณแน่ใจหรือไม่ว่าต้องการปิดหน้าต่างนี้?", zh = "确定要卸载界面吗？", tr = "Arayüzü kapatmak istediğinize emin misiniz?", tl = "Sigurado ka bang isasara ang interface?" }
	T["Ask Online AI Advisor"] = { vi = "Hỏi Cố vấn AI Trực tuyến", ru = "Спросить Онлайн-ИИ", es = "Preguntar a la IA Online", pt = "Perguntar à IA Online", id = "Tanya Penasihat AI Online", th = "ถามผู้ช่วย AI ออนไลน์", zh = "向在线 AI 顾问提问/获取建议", tr = "Çevrimiçi AI Danışmanına Sor", tl = "Magtanong sa Online AI" }
	T["Assist Only"] = { vi = "Chỉ Đánh ké (Assist)", ru = "Только помощь", es = "Solo Asistir", pt = "Apenas Ajudar", id = "Hanya Bantu", th = "ช่วยตีเท่านั้น", zh = "仅协助 (不主动开启)", tr = "Yalnızca Yardım", tl = "Tulong Lang" }
	T["Attack / Boss Mask"] = { vi = "Mặt nạ Đánh Boss / Quái", ru = "Маска для атаки и боссов", es = "Máscara de Ataque / Jefes", pt = "Máscara de Ataque / Chefes", id = "Masker Serangan / Bos", th = "หน้ากากตีบอส / มอนสเตอร์", zh = "攻击与打首领专用面具", tr = "Saldırı / Boss Maskesi", tl = "Maskara sa Pag-atake / Boss" }
	T["Attack Boost Tokens"] = { vi = "Nhặt Token Tăng Sát thương", ru = "Токены усиления атаки", es = "Tokens de Ataque", pt = "Tokens de Ataque", id = "Token Penambah Serangan", th = "โทเค็นเพิ่มพลังโจมตี", zh = "战斗增伤令牌拾取", tr = "Saldırı Gücü Tokenleri", tl = "Mga Attack Boost Token" }
	T["Attempts one Moon Amulet roll using 100 Moon Charms."] = { vi = "Thử quay Bùa Mặt Trăng 1 lần bằng 100 Moon Charms.", ru = "Делает один бросок Луны Амулета за 100 Moon Charms.", es = "Intenta un giro de Amuleto Lunar usando 100 Moon Charms.", pt = "Tenta uma rolagem de Amuleto Lunar usando 100 Moon Charms.", id = "Mencoba roll Moon Amulet satu kali memakai 100 Moon Charms.", th = "ทดลองสุ่ม Moon Amulet 1 ครั้งโดยใช้ 100 Moon Charms", zh = "消耗 100 个月亮护符碎片重洗一次月亮护身符。", tr = "100 Moon Charm kullanarak bir Ay Muskası çevirmeyi dener.", tl = "Susubok ng isang Moon Amulet roll gamit ang 100 Moon Charms." }
	T["Attempts one Supreme Star Amulet roll with the selected criteria."] = { vi = "Thử quay Bùa Sao Tối Thượng (SSA) 1 lần theo tiêu chí đã chọn.", ru = "Делает один бросок SSA по выбранным критериям.", es = "Intenta un giro de SSA con los criterios seleccionados.", pt = "Tenta uma rolagem de SSA com os critérios selecionados.", id = "Mencoba roll SSA satu kali sesuai kriteria yang dipilih.", th = "ทดลองสุ่ม SSA 1 ครั้งตามเงื่อนไขที่กำหนด", zh = "按所选条件尝试单次重洗终极星芒护身符 (SSA)。", tr = "Seçili kriterlere göre bir SSA çevirmeyi dener.", tl = "Susubok ng isang SSA roll gamit ang napiling pamantayan." }
	T["Auto"] = { vi = "Tự động", ru = "Авто", es = "Auto", pt = "Auto", id = "Otomatis", th = "อัตโนมัติ", zh = "自动适配", tr = "Otomatik", tl = "Auto" }
	T["Auto Ant Challenge"] = { vi = "Tự đi Thử thách Kiến (Ant)", ru = "Авто Испытание Муравьёв", es = "Auto Desafío de Hormigas", pt = "Auto Desafio das Formigas", id = "Tantangan Semut Otomatis", th = "ทำชาเลนจ์มดอัตโนมัติ", zh = "自动蚂蚁挑战", tr = "Otomatik Karınca Mücadelesi", tl = "Auto Ant Challenge" }
	T["Auto Badges"] = { vi = "Tự động Huy hiệu (Badges)", ru = "Авто-значки (Бейджи)", es = "Auto Insignias", pt = "Auto Insígnias", id = "Lencana Otomatis", th = "ทำเหรียญตราอัตโนมัติ", zh = "自动刷徽章", tr = "Otomatik Rozetler", tl = "Auto Badges" }
	T["Auto Balance"] = { vi = "Tự cân bằng Nectar", ru = "Авто-баланс нектара", es = "Auto Equilibrar", pt = "Auto Equilibrar", id = "Seimbangkan Otomatis", th = "ปรับสมดุลอัตโนมัติ", zh = "自动平衡五花蜜", tr = "Otomatik Dengele", tl = "Auto Balance" }
	T["Auto Balance Nectar Planters"] = { vi = "Tự cân bằng Chậu theo Nectar", ru = "Авто-баланс нектара", es = "Auto Equilibrar Macetas", pt = "Auto Equilibrar Vasos", id = "Seimbangkan Planter Nektar", th = "จัดสมดุลกระถางและน้ำหวานอัตโนมัติ", zh = "自动轮替种植盆以平衡五花蜜", tr = "Nektar Saksılarını Otomatik Dengele", tl = "Auto Balance ng Nectar Planter" }
	T["Auto Blender"] = { vi = "Tự Chế đồ Blender", ru = "Авто-Блендер", es = "Auto Licuadora", pt = "Auto Liquidificador", id = "Auto Blender", th = "ใช้เครื่องปั่นอัตโนมัติ", zh = "自动搅拌机合成", tr = "Otomatik Karıştırıcı", tl = "Auto Blender" }
	T["Auto Blue Field Booster"] = { vi = "Tự kích Booster Bãi Xanh", ru = "Авто Синий Бустер", es = "Auto Impulsor Campo Azul", pt = "Auto Impulsionador Azul", id = "Booster Ladang Biru Otomatis", th = "กดบูสต์ทุ่งฟ้าอัตโนมัติ", zh = "自动激活蓝色花田增幅器", tr = "Otomatik Mavi Tarla Güçlendirici", tl = "Auto Blue Field Booster" }
	T["Auto Blueberry Dispenser"] = { vi = "Tự nhận Máy Blueberry", ru = "Авто-сбор Черники", es = "Reclamar Dispensador de Arándanos", pt = "Resgatar Dispensador de Mirtilo", id = "Klaim Dispenser Blueberry", th = "รับบลูเบอร์รี่ฟรีอัตโนมัติ", zh = "自动领取免费蓝莓机", tr = "Yaban Mersini Dağıtıcısını Al", tl = "Auto Blueberry Dispenser" }
	T["Auto Buy Dapper Bear Bundles"] = { vi = "Tự mua Gói Dapper Bear", ru = "Авто-покупка наборов Dapper", es = "Comprar Paquetes Dapper", pt = "Comprar Pacotes Dapper", id = "Beli Paket Dapper Otomatis", th = "ซื้อแพ็ก Dapper Bear อัตโนมัติ", zh = "自动购买 Dapper 熊礼包", tr = "Dapper Bear Paketlerini Al", tl = "Auto Bili ng Dapper Bundles" }
	T["Auto Buy Gear & Planter Upgrades"] = { vi = "Tự mua Nâng cấp Đồ & Chậu", ru = "Авто-покупка снаряжения и плантеров", es = "Comprar Mejoras de Equipo/Macetas", pt = "Comprar Melhorias de Equip./Vasos", id = "Beli Upgrade Gear & Planter", th = "ซื้ออัปเกรดอุปกรณ์ & กระถางอัตโนมัติ", zh = "自动购买装备与种植盆升级", tr = "Ekipman ve Saksı Yükseltmesi Al", tl = "Auto Bili ng Gamit at Planter" }
	T["Auto Buy Hive Slot & Hatch Basic Egg"] = { vi = "Tự mua Ô Tổ & Ấp Basic Egg", ru = "Авто-слот улья и Basic Egg", es = "Comprar Ranura y Basic Egg", pt = "Comprar Slot e Basic Egg", id = "Beli Slot & Tetaskan Basic Egg", th = "ซื้อช่องรัง & ฟัก Basic Egg อัตโนมัติ", zh = "自动买蜂巢格并孵化基础蛋", tr = "Kovan Yuvası Al ve Yumurta Çatlat", tl = "Auto Bili ng Hive Slot at Egg" }
	T["Auto Buy RBC Drive Bundle"] = { vi = "Tự mua Gói Drive RBC", ru = "Авто-покупка RBC Drive", es = "Comprar Paquete Drive RBC", pt = "Comprar Pacote Drive RBC", id = "Beli Paket Drive RBC", th = "ซื้อแพ็กเกจ Drive RBC อัตโนมัติ", zh = "自动购买 RBC 驱动盘礼包", tr = "RBC Drive Paketi Al", tl = "Auto Bili ng RBC Drive" }
	T["Auto Buy Retro Tycoon Upgrades"] = { vi = "Tự mua Nâng cấp Tycoon Retro", ru = "Автопокупка улучшений Tycoon", es = "Comprar Mejoras Tycoon", pt = "Comprar Melhorias Tycoon", id = "Beli Upgrade Tycoon Otomatis", th = "ซื้ออัปเกรด Tycoon อัตโนมัติ", zh = "自动购买复古大亨升级", tr = "Retro Tycoon Yükseltmesi Al", tl = "Auto Bili ng Tycoon Upgrades" }
	T["Auto Buy Robo Pass (Tickets)"] = { vi = "Tự mua Robo Pass (Bằng Vé)", ru = "Автопокупка Robo Pass (Билеты)", es = "Comprar Robo Pass (Tickets)", pt = "Comprar Robo Pass (Tickets)", id = "Beli Robo Pass (Tiket)", th = "ซื้อ Robo Pass ด้วยตั๋วอัตโนมัติ", zh = "自动用券购买机器熊通行证", tr = "Robo Pass Satın Al (Bilet)", tl = "Auto Bili ng Robo Pass" }
	T["Auto Buy Treats If Needed"] = { vi = "Tự mua Bánh (Treat) khi thiếu", ru = "Авто-покупка угощений", es = "Comprar Treats si Faltan", pt = "Comprar Treats se Faltar", id = "Beli Treat Jika Perlu", th = "ซื้อขนมผึ้งเมื่อไม่พออัตโนมัติ", zh = "零食不足时自动购买", tr = "Gerekirse Ödül Maması Al", tl = "Auto Bili ng Treats" }
	T["Auto Claim Ant Pass"] = { vi = "Tự nhận Vé Kiến (Ant Pass)", ru = "Авто-сбор Ant Pass", es = "Reclamar Ant Pass Auto.", pt = "Resgatar Ant Pass Auto.", id = "Klaim Ant Pass Otomatis", th = "รับบัตรมด (Ant Pass) อัตโนมัติ", zh = "自动领取蚂蚁通行证", tr = "Ant Pass Otomatik Al", tl = "Auto Claim Ant Pass" }
	T["Auto Claim Beesmas Toys"] = { vi = "Tự nhận Quà Beesmas", ru = "Авто-сбор наград Beesmas", es = "Reclamar Juguetes Beesmas", pt = "Resgatar Brinquedos Beesmas", id = "Klaim Mainan Beesmas Otomatis", th = "รับของขวัญ Beesmas อัตโนมัติ", zh = "自动领取圣诞活动设施奖励", tr = "Beesmas Ödüllerini Otomatik Al", tl = "Auto Claim Beesmas Toys" }
	T["Auto Claim Completed Quests"] = { vi = "Tự nhận & trả Nhiệm vụ", ru = "Авто-сдача квестов", es = "Reclamar Misiones Auto.", pt = "Resgatar Missões Auto.", id = "Klaim Misi Selesai", th = "ส่งเควสต์อัตโนมัติ", zh = "自动领取/提交已完成任务", tr = "Tamamlanan Görevleri Al", tl = "Auto Claim ng Misyon" }
	T["Auto Claim Free Royal Jelly Dispenser"] = { vi = "Tự nhận Máy Royal Jelly Miễn phí", ru = "Авто-сбор Бесплатного RJ", es = "Reclamar Jalea Real Gratis", pt = "Resgatar Geleia Real Grátis", id = "Klaim Dispenser Royal Jelly", th = "รับรอยัลเยลลีฟรีอัตโนมัติ", zh = "自动领取免费蜂王浆机", tr = "Ücretsiz RJ Dağıtıcısını Al", tl = "Auto Claim Libreng RJ" }
	T["Auto Claim Gingerbread House"] = { vi = "Tự nhận Nhà Bánh Gừng", ru = "Авто Пряничный домик", es = "Reclamar Casa Jengibre", pt = "Resgatar Casa de Gengibre", id = "Klaim Rumah Jahe Otomatis", th = "รับบ้านขนมปังขิงอัตโนมัติ", zh = "自动领取姜饼屋", tr = "Zencefilli Kurabiye Evini Al", tl = "Auto Claim Gingerbread House" }
	T["Auto Claim Glue Dispenser"] = { vi = "Tự nhận Máy Keo (Glue Dispenser)", ru = "Авто-сбор Раздатчика Клея", es = "Reclamar Dispensador de Pegamento", pt = "Resgatar Dispensador de Cola", id = "Klaim Dispenser Lem", th = "รับกาวฟรี (Glue Dispenser) อัตโนมัติ", zh = "自动领取免费胶水机", tr = "Tutkal Dağıtıcısını Al", tl = "Auto Claim Glue Dispenser" }
	T["Auto Claim Honey Wreath"] = { vi = "Tự nhận Vòng Hoa Mật (Wreath)", ru = "Авто Медовый венок", es = "Reclamar Corona de Miel", pt = "Resgatar Guirlanda de Mel", id = "Klaim Karangan Madu Otomatis", th = "รับพวงมาลัยน้ำผึ้งอัตโนมัติ", zh = "自动领取蜂蜜花环", tr = "Bal Çelengini Al", tl = "Auto Claim Honey Wreath" }
end)(I18N_EXACT) end
do (function(T)
	T["Auto Claim Low Nectar"] = { vi = "Tự rút Nectar khi Sắp hết", ru = "Забирать нектар из горшка", es = "Reclamar Néctar Bajo", pt = "Resgatar Néctar Baixo", id = "Ambil Nektar Saat Rendah", th = "ดึงน้ำหวานเมื่อเหลือน้อย", zh = "花蜜较低时自动从罐中提取", tr = "Düşük Nektarı Al", tl = "Auto Claim Mababang Nectar" }
	T["Auto Claim Nearest Hive"] = { vi = "Tự nhận Tổ Ong Gần nhất", ru = "Авто-захват ближайшего улья", es = "Reclamar Colmena Cercana", pt = "Reivindicar Colmeia Próxima", id = "Klaim Sarang Terdekat", th = "จองรังผึ้งที่ใกล้ที่สุดอัตโนมัติ", zh = "自动认领最近的空蜂巢", tr = "En Yakın Kovanı Al", tl = "Auto Claim Pinakamalapit na Hive" }
	T["Auto Claim Quest"] = { vi = "Tự nhận & Trả Nhiệm vụ", ru = "Авто-сдача квестов", es = "Reclamar Misiones Auto.", pt = "Resgatar Missões Auto.", id = "Klaim Misi Otomatis", th = "รับ/ส่งเควสต์อัตโนมัติ", zh = "自动接取并交付任务", tr = "Görevi Otomatik Al/Teslim Et", tl = "Auto Claim ng Misyon" }
	T["Auto Claim RBC Rewards"] = { vi = "Tự nhận Quà RBC", ru = "Авто-забор наград RBC", es = "Reclamar Recompensas RBC", pt = "Resgatar Recompensas RBC", id = "Klaim Hadiah RBC Otomatis", th = "รับรางวัล RBC อัตโนมัติ", zh = "自动领取 RBC 结算奖励", tr = "RBC Ödüllerini Otomatik Al", tl = "Auto Claim ng RBC Rewards" }
	T["Auto Claim Ready Badges"] = { vi = "Tự nhận Huy hiệu Đã xong", ru = "Авто-сбор готовых значков", es = "Reclamar Insignias Listas", pt = "Resgatar Insígnias Prontas", id = "Klaim Lencana Siap Otomatis", th = "รับเหรียญตราที่เสร็จแล้วอัตโนมัติ", zh = "自动领取已完成的徽章", tr = "Hazır Rozetleri Al", tl = "Auto Claim Ready Badges" }
	T["Auto Claim Robo Pass"] = { vi = "Tự nhận Robo Pass", ru = "Авто-сбор Robo Pass", es = "Reclamar Robo Pass Auto.", pt = "Resgatar Robo Pass Auto.", id = "Klaim Robo Pass Otomatis", th = "รับ Robo Pass อัตโนมัติ", zh = "自动领取免费机器熊通行证", tr = "Robo Pass Otomatik Al", tl = "Auto Claim Robo Pass" }
	T["Auto Claim Sticker Inbox"] = { vi = "Tự nhận Sticker từ Hộp thư", ru = "Забирать стикеры из почты", es = "Reclamar Buzón de Stickers", pt = "Resgatar Caixa de Stickers", id = "Klaim Inbox Stiker", th = "รับสติกเกอร์จากกล่องจดหมาย", zh = "自动领取邮箱贴纸", tr = "Çıkartma Gelen Kutusunu Al", tl = "Auto Claim Sticker Inbox" }
	T["Auto Claim Wealth Clock"] = { vi = "Tự nhận Đồng hồ Wealth Clock", ru = "Авто-сбор Wealth Clock", es = "Reclamar Wealth Clock Auto.", pt = "Resgatar Wealth Clock Auto.", id = "Klaim Wealth Clock Otomatis", th = "รับ Wealth Clock อัตโนมัติ", zh = "自动领取财富时钟奖励", tr = "Wealth Clock Otomatik Al", tl = "Auto Claim Wealth Clock" }
	T["Auto Coconut Dispenser"] = { vi = "Tự nhận Máy Dừa (Coconut)", ru = "Авто-сбор Кокосов", es = "Reclamar Dispensador de Cocos", pt = "Resgatar Dispensador de Coco", id = "Klaim Dispenser Kelapa", th = "รับมะพร้าวฟรีอัตโนมัติ", zh = "自动领取免费椰子机", tr = "Hindistancevizi Dağıtıcısını Al", tl = "Auto Coconut Dispenser" }
	T["Auto Collect Donate Drops"] = { vi = "Tự nhặt Đồ rơi Từ Đền Gió", ru = "Авто-сбор дропа Святилища", es = "Recoger Drops de Donación", pt = "Coletar Drops do Santuário", id = "Ambil Drop Kuil Angin", th = "เก็บของดรอปจากศาลเจ้าอัตโนมัติ", zh = "自动拾取风神祭坛掉落物", tr = "Bağış Düşüşlerini Topla", tl = "Auto Kolekta ng Donate Drops" }
	T["Auto Collect Hidden Stickers"] = { vi = "Tự tìm & nhặt Sticker Ẩn", ru = "Авто-сбор скрытых стикеров", es = "Recoger Stickers Ocultos", pt = "Coletar Adesivos Ocultos", id = "Ambil Stiker Tersembunyi", th = "เก็บสติกเกอร์ซ่อนทั่วแมปอัตโนมัติ", zh = "自动收集地图隐藏贴纸", tr = "Gizli Çıkartmaları Topla", tl = "Auto Kolekta ng Hidden Stickers" }
	T["Auto Collect Rare Items (Instant TP)"] = { vi = "Tự nhặt vật phẩm hiếm (Instant TP)", ru = "Автосбор редких (ТП)", es = "Recoger Raros (TP Instant.)", pt = "Coletar Raros (TP Instant.)", id = "Ambil Item Langka (TP Instan)", th = "เก็บของหายากอัตโนมัติ (TP)", zh = "自动瞬移拾取稀有道具", tr = "Nadir Eşyaları Otomatik Topla", tl = "Auto Kolekta ng Bihira (TP)" }
	T["Auto Convert"] = { vi = "Tự về Tổ xả mật", ru = "Авто-конвертация", es = "Convertir Automático", pt = "Converter Automático", id = "Konversi Otomatis", th = "กลับรังแปลงน้ำผึ้งอัตโนมัติ", zh = "自动回巢转换蜂蜜", tr = "Otomatik Dönüştür", tl = "Auto Convert" }
	T["Auto Convert Balloon"] = { vi = "Tự xả Bóng Mật (Balloon)", ru = "Авто-конвертация шара", es = "Auto Convertir Globo", pt = "Auto Converter Balão", id = "Konversi Balon Otomatis", th = "แปลงน้ำผึ้งลูกโป่งอัตโนมัติ", zh = "自动回巢转换蜂巢气球", tr = "Balonu Otomatik Dönüştür", tl = "Auto Convert Balloon" }
	T["Auto Convert Honey"] = { vi = "Tự xả Mật khi Đầy túi", ru = "Авто-конвертация мёда", es = "Auto Convertir Miel", pt = "Auto Converter Mel", id = "Konversi Madu Otomatis", th = "กลับรังแปลงน้ำผึ้งอัตโนมัติ", zh = "背包满时自动回巢产蜜", tr = "Balı Otomatik Dönüştür", tl = "Auto Convert ng Honey" }
	T["Auto Dig"] = { vi = "Tự động đào (Auto Dig)", ru = "Авто-копание", es = "Cavar Automático", pt = "Escavação Automática", id = "Gali Otomatis", th = "ขุดอัตโนมัติ", zh = "自动挥铲收集", tr = "Otomatik Kazma", tl = "Auto Dig" }
	T["Auto Donate"] = { vi = "Tự Cúng Đền Gió (Auto Donate)", ru = "Авто-пожертвование (Шрайн)", es = "Auto Donar al Santuario", pt = "Auto Doar ao Santuário", id = "Donasi Otomatis", th = "บริจาคศาลเจ้าอัตโนมัติ", zh = "自动向风神祭坛捐献", tr = "Otomatik Bağış Yap", tl = "Auto Donate" }
	T["Auto Equip Field-Color Mask"] = { vi = "Tự đổi Mặt nạ Theo màu Bãi", ru = "Авто-смена маски под поле", es = "Auto Máscara según Campo", pt = "Auto Máscara por Cor do Campo", id = "Masker Otomatis Sesuai Ladang", th = "เปลี่ยนหน้ากากตามสีทุ่งอัตโนมัติ", zh = "根据花田颜色自动切换面具", tr = "Tarla Rengine Göre Maske Tak", tl = "Auto Palit ng Mask ayon sa Field" }
	T["Auto Farm Badges"] = { vi = "Tự cày Huy hiệu (Badges)", ru = "Авто-фарм значков", es = "Auto Farmear Insignias", pt = "Auto Farmar Insígnias", id = "Auto Farm Lencana", th = "ฟาร์มเหรียญตราอัตโนมัติ", zh = "自动刷取未完成徽章", tr = "Otomatik Rozet Kas", tl = "Auto Farm Badges" }
	T["Auto Farm Coconut Crab"] = { vi = "Tự đánh Cua Dừa (Coconut Crab)", ru = "Авто-фарм Краба (Coconut Crab)", es = "Auto Cangrejo de Coco", pt = "Auto Caranguejo de Coco", id = "Auto Farm Kepiting Kelapa", th = "ตีปูมะพร้าวอัตโนมัติ", zh = "自动击杀椰子蟹", tr = "Otomatik Hindistancevizi Yengeci", tl = "Auto Farm Coconut Crab" }
	T["Auto Farm Commando Chick"] = { vi = "Tự đánh Gà Commando Chick", ru = "Авто-фарм Commando Chick", es = "Auto Commando Chick", pt = "Auto Commando Chick", id = "Auto Farm Commando Chick", th = "ตี Commando Chick อัตโนมัติ", zh = "自动击杀突击小鸡", tr = "Otomatik Commando Chick", tl = "Auto Farm Commando Chick" }
	T["Auto Farm Field Boost Selected"] = { vi = "Tự chuyển sang Bãi Đang có Boost", ru = "Фармить выбранные с бустом", es = "Farmear Campos con Boost", pt = "Farmar Campos com Boost", id = "Farm Ladang Ber-Boost", th = "ย้ายไปฟาร์มทุ่งที่มีบูสต์อัตโนมัติ", zh = "优先刷取指定且有增益的花田", tr = "Boostlu Seçili Tarlaları Farmla", tl = "Auto Farm sa May Boost na Field" }
	T["Auto Farm Firefly"] = { vi = "Tự đuổi Đom đóm ban đêm", ru = "Авто-фарм Светлячков", es = "Auto Luciérnagas", pt = "Auto Vagalumes", id = "Auto Farm Kunang-kunang", th = "เก็บหิ่งห้อยตอนกลางคืนอัตโนมัติ", zh = "夜晚自动追逐萤火虫", tr = "Otomatik Ateşböceği Topla", tl = "Auto Farm Alitaptap" }
	T["Auto Farm King Beetle"] = { vi = "Tự đánh Vua Bọ (King Beetle)", ru = "Авто-фарм Короля Жуков", es = "Auto Rey Escarabajo", pt = "Auto Besouro Rei", id = "Auto Farm King Beetle", th = "ตีด้วงยักษ์ (King Beetle) อัตโนมัติ", zh = "自动击杀甲虫王", tr = "Otomatik Kral Böcek", tl = "Auto Farm King Beetle" }
	T["Auto Farm Mondo Chick"] = { vi = "Tự đánh Gà Trùm (Mondo Chick)", ru = "Авто-фарм Мондо Чик", es = "Auto Mondo Chick", pt = "Auto Mondo Chick", id = "Auto Farm Mondo Chick", th = "ตี Mondo Chick อัตโนมัติ", zh = "自动击杀蒙多小鸡", tr = "Otomatik Mondo Chick", tl = "Auto Farm Mondo Chick" }
	T["Auto Farm Puffshroom"] = { vi = "Tự đánh Nấm Puffshroom", ru = "Авто-фарм Пуффшрумов", es = "Auto Farmear Puffshrooms", pt = "Auto Farmar Puffshrooms", id = "Auto Farm Puffshroom", th = "ฟาร์มเห็ดพัฟชรูมอัตโนมัติ", zh = "自动刷烟雾蘑菇", tr = "Otomatik Puffshroom Farmla", tl = "Auto Farm Puffshroom" }
	T["Auto Farm Remaining Puffshroom"] = { vi = "Tự đánh nốt Nấm Còn lại trong bãi", ru = "Добивать оставшиеся грибы", es = "Farmear Puffshrooms Restantes", pt = "Farmar Puffshrooms Restantes", id = "Habiskan Sisa Puffshroom", th = "ฟาร์มเห็ดที่เหลือในทุ่งต่อให้หมด", zh = "清完同一花田内剩余的蘑菇", tr = "Kalan Puffshroomları Temizle", tl = "Auto Farm Natitirang Puffshroom" }
	T["Auto Farm Selected Field"] = { vi = "Tự động Farm Bãi đã chọn", ru = "Авто-фарм выбранного поля", es = "Autofarmear Campo", pt = "Auto Farmar Campo", id = "Auto Farm Ladang", th = "ฟาร์มทุ่งที่เลือกอัตโนมัติ", zh = "自动采集选定花田", tr = "Seçili Tarlayı Otomatik Farmla", tl = "Auto Farm sa Field" }
	T["Auto Farm Selected Mobs"] = { vi = "Tự đánh Quái Đã chọn", ru = "Авто-фарм выбранных мобов", es = "Auto Mobs Seleccionados", pt = "Auto Mobs Selecionados", id = "Auto Farm Mob Terpilih", th = "ตีมอนสเตอร์ที่เลือกอัตโนมัติ", zh = "自动击杀选定的常规怪物", tr = "Seçili Canavarları Farmla", tl = "Auto Farm Napiling Mob" }
	T["Auto Farm Snow Bear"] = { vi = "Tự đánh Gấu Tuyết (Snow Bear)", ru = "Авто-фарм Снежного Медведя", es = "Auto Oso de Nieve", pt = "Auto Urso de Neve", id = "Auto Farm Snow Bear", th = "ตีหมีหิมะ (Snow Bear) อัตโนมัติ", zh = "自动击杀雪熊", tr = "Otomatik Kar Ayısı", tl = "Auto Farm Snow Bear" }
	T["Auto Farm Sprouts"] = { vi = "Tự tìm & hái Chồi (Sprouts)", ru = "Авто-фарм Ростков", es = "Auto Farmear Brotes", pt = "Auto Farmar Brotos", id = "Auto Farm Sprout", th = "เก็บต้นอ่อน (Sprout) อัตโนมัติ", zh = "自动破苗并抢拾豆芽掉落", tr = "Otomatik Filiz Topla", tl = "Auto Farm Sprouts" }
	T["Auto Farm Stick Bug"] = { vi = "Tự đánh Bọ Que (Stick Bug)", ru = "Авто-фарм Палочника", es = "Auto Stick Bug", pt = "Auto Bicho-Pau", id = "Auto Farm Stick Bug", th = "ตีแมลงกิ่งไม้ (Stick Bug) อัตโนมัติ", zh = "自动挑战竹节虫", tr = "Otomatik Çubuk Böcek", tl = "Auto Farm Stick Bug" }
	T["Auto Farm Stump Snail"] = { vi = "Tự đánh Ốc Sên (Stump Snail)", ru = "Авто-фарм Улитки", es = "Auto Caracol (Stump Snail)", pt = "Auto Lesma (Stump Snail)", id = "Auto Farm Stump Snail", th = "ตีหอยทาก (Stump Snail) อัตโนมัติ", zh = "自动挂机刷树桩蜗牛", tr = "Otomatik Kütük Salyangozu", tl = "Auto Farm Stump Snail" }
	T["Auto Farm Tunnel Bear"] = { vi = "Tự đánh Gấu Hầm (Tunnel Bear)", ru = "Авто-фарм Туннельного Медведя", es = "Auto Oso del Túnel", pt = "Auto Urso do Túnel", id = "Auto Farm Tunnel Bear", th = "ตีหมีอุโมงค์ (Tunnel Bear) อัตโนมัติ", zh = "自动击杀隧道熊", tr = "Otomatik Tünel Ayısı", tl = "Auto Farm Tunnel Bear" }
	T["Auto Farm Vicious Bee"] = { vi = "Tự săn Ong Gai (Vicious Bee)", ru = "Авто-фарм Злой Пчелы", es = "Auto Vicious Bee", pt = "Auto Vicious Bee", id = "Auto Farm Vicious Bee", th = "ล่าผึ้ง Vicious อัตโนมัติ", zh = "自动猎杀恶毒蜂", tr = "Otomatik Vicious Bee", tl = "Auto Farm Vicious Bee" }
	T["Auto Farm Windy Bee"] = { vi = "Tự săn Ong Gió (Windy Bee)", ru = "Авто-фарм Ветряной Пчелы", es = "Auto Windy Bee", pt = "Auto Windy Bee", id = "Auto Farm Windy Bee", th = "ล่าผึ้งลม Windy Bee อัตโนมัติ", zh = "自动追击风蜂", tr = "Otomatik Windy Bee", tl = "Auto Farm Windy Bee" }
	T["Auto Feed"] = { vi = "Tự động Cho Ong Ăn", ru = "Авто-кормление пчёл", es = "Auto Alimentar Abejas", pt = "Auto Alimentar Abelhas", id = "Beri Makan Otomatis", th = "ให้อาหารผึ้งอัตโนมัติ", zh = "自动喂食升星/升级", tr = "Otomatik Besleme", tl = "Auto Pakain sa Bee" }
	T["Auto Feed Selected Cell"] = { vi = "Tự cho Ô đã chọn Ăn liên tục", ru = "Авто-кормление ячейки", es = "Auto Alimentar Celda", pt = "Auto Alimentar Célula", id = "Beri Makan Sel Otomatis", th = "ให้อาหารช่องที่เลือกอัตโนมัติ", zh = "持续喂食选定蜂巢格子", tr = "Seçili Hücreyi Oto Besle", tl = "Auto Pakain sa Napiling Cell" }
	T["Auto Field Booster"] = { vi = "Tự kích Field Booster", ru = "Авто Бустер Полей", es = "Auto Impulsor de Campos", pt = "Auto Impulsionador de Campo", id = "Booster Ladang Otomatis", th = "กดบูสต์ทุ่งหลักอัตโนมัติ", zh = "自动激活山顶田野增幅器", tr = "Otomatik Tarla Güçlendirici", tl = "Auto Field Booster" }
	T["Auto Follow Selected Player"] = { vi = "Tự đi theo Người chơi Đã chọn", ru = "Авто-следование за игроком", es = "Seguir al Jugador Elegido", pt = "Seguir Jogador Selecionado", id = "Ikuti Pemain Terpilih", th = "เดินตามผู้เล่นที่เลือกอัตโนมัติ", zh = "自动跟随选定玩家", tr = "Seçili Oyuncuyu Takip Et", tl = "Auto Sundan ang Manlalaro" }
	T["Auto Gifted Basic Bee"] = { vi = "Tự quay Ong Cơ bản Gifted", ru = "Авто Одарённая Basic Bee", es = "Auto Basic Bee Gifted", pt = "Auto Basic Bee Gifted", id = "Auto Gifted Basic Bee", th = "สุ่ม Basic Bee Gifted อัตโนมัติ", zh = "自动孵化/喂食获取闪光基础蜂", tr = "Otomatik Gifted Basic Bee", tl = "Auto Gifted Basic Bee" }
	T["Auto Gummy Star Helper"] = { vi = "Hỗ trợ Gummy Star", ru = "Помощник Gummy Star", es = "Asistente de Gummy Star", pt = "Assistente de Gummy Star", id = "Pembantu Gummy Star", th = "ตัวช่วย Gummy Star", zh = "Gummy Star 辅助涂胶收集", tr = "Gummy Star Yardımcısı", tl = "Auto Gummy Star Helper" }
	T["Auto Harvest Planters"] = { vi = "Tự thu hoạch Chậu cây", ru = "Авто-сбор плантеров", es = "Cosechar Macetas Auto.", pt = "Colher Vasos Auto.", id = "Panen Planter Otomatis", th = "เก็บเกี่ยวกระถางอัตโนมัติ", zh = "种植盆成熟自动收获", tr = "Saksıları Otomatik Topla", tl = "Auto Ani ng mga Planter" }
	T["Auto Honey Dispenser"] = { vi = "Tự nhận Máy Mật (Honeystorm/Hive)", ru = "Авто-сбор Раздатчика Мёда", es = "Reclamar Dispensador de Miel", pt = "Resgatar Dispensador de Mel", id = "Klaim Dispenser Madu", th = "รับน้ำผึ้งฟรีอัตโนมัติ", zh = "自动领取免费蜂蜜机", tr = "Bal Dağıtıcısını Al", tl = "Auto Honey Dispenser" }
	T["Auto Honey Mask For Balloon"] = { vi = "Tự đeo Honey Mask khi Xả Bóng", ru = "Маска Мёда для шара", es = "Máscara de Miel para Globo", pt = "Máscara de Mel p/ Balão", id = "Honey Mask saat Balon", th = "ใส่หน้ากาก Honey ตอนแปลงลูกโป่ง", zh = "吹气球产蜜时自动切蜂蜜面具", tr = "Balon İçin Bal Maskesi Tak", tl = "Auto Honey Mask sa Lobo" }
	T["Auto Instant Converter"] = { vi = "Tự dùng Vật phẩm Xả túi nhanh", ru = "Авто мгнов. конвертеры", es = "Auto Convertidor Instant.", pt = "Auto Conversor Instant.", id = "Konverter Instan Otomatis", th = "ใช้ไอเทมแปลงน้ำผึ้งทันที", zh = "背包满时自动使用即时转换道具", tr = "Otomatik Anında Dönüştürücü", tl = "Auto Instant Converter" }
	T["Auto Line Up X-Flame"] = { vi = "Tự căn hàng X-Flame", ru = "Авто-выстраивание X-Flame", es = "Alinear X-Flame Auto.", pt = "Alinhar X-Flame Auto.", id = "Sejajarkan X-Flame Otomatis", th = "จัดแนวไฟ X-Flame อัตโนมัติ", zh = "自动对齐 X-Flame 火焰路径", tr = "X-Flame Otomatik Hizala", tl = "Auto Line Up X-Flame" }
	T["Auto Mask & Quick Equip"] = { vi = "Tự đổi Mặt nạ & Trang bị Nhanh", ru = "Авто-маска и Быстрая экипировка", es = "Auto Máscara y Equipo Rápido", pt = "Auto Máscara e Equip. Rápido", id = "Masker Otomatis & Pasang Cepat", th = "สลับหน้ากาก & สวมใส่อัตโนมัติ", zh = "自动换面具与快捷换装", tr = "Otomatik Maske ve Hızlı Kuşan", tl = "Auto Mask at Mabilis na Gamit" }
	T["Auto Memory Match Solver"] = { vi = "Tự động giải Lật hình (Memory Match)", ru = "Авто-решатель Памяти", es = "Solucionador Memory Match", pt = "Resolvedor Memory Match", id = "Penyelesai Memory Match", th = "เล่นเกมจับคู่ Memory Match อัตโนมัติ", zh = "自动翻牌记忆游戏", tr = "Otomatik Hafıza Oyunu", tl = "Auto Memory Match Solver" }
	T["Auto Moon Amulet"] = { vi = "Tự quay Bùa Mặt Trăng (Moon Amulet)", ru = "Авто-Луна Амулет", es = "Auto Amuleto Lunar", pt = "Auto Amuleto Lunar", id = "Auto Moon Amulet", th = "สุ่มเครื่องรางดวงจันทร์อัตโนมัติ", zh = "自动刷月亮护身符", tr = "Otomatik Ay Muskası", tl = "Auto Moon Amulet" }
	T["Auto Mutation"] = { vi = "Tự quay Đột biến Ong (Mutation)", ru = "Авто-мутации пчёл", es = "Auto Mutación", pt = "Auto Mutação", id = "Mutasi Otomatis", th = "สุ่มกลายพันธุ์ผึ้งอัตโนมัติ", zh = "自动刷蜜蜂变异属性", tr = "Otomatik Mutasyon", tl = "Auto Mutation" }
	T["Auto Nectar Condenser"] = { vi = "Tự cô đặc Nectar thành Lọ", ru = "Авто-конденсатор нектара", es = "Condensador Néctar Auto.", pt = "Condensador Néctar Auto.", id = "Kondensor Nektar Otomatis", th = "กลั่นน้ำหวานเป็นขวดอัตโนมัติ", zh = "自动使用花蜜浓缩瓶", tr = "Otomatik Nektar Yoğunlaştırıcı", tl = "Auto Nectar Condenser" }
	T["Auto Nectar Pot Banking"] = { vi = "Tự động cất/lấy Nectar Pot", ru = "Авто-банк горшка нектара", es = "Banco Automático de Néctar", pt = "Banco Automático de Néctar", id = "Auto Simpan/Ambil Nectar Pot", th = "เก็บ/ถอนน้ำหวานอัตโนมัติ", zh = "自动存取花蜜罐", tr = "Otomatik Nektar Küpü", tl = "Auto Nectar Pot Banking" }
	T["Auto Pick Digital/Hive Bees"] = { vi = "Tự chọn Ong Digital / Trong tổ", ru = "Авто-выбор пчёл для RBC", es = "Elegir Abejas en RBC", pt = "Escolher Abelhas no RBC", id = "Pilih Lebah Digital/Sarang", th = "เลือกผึ้งสำหรับ RBC อัตโนมัติ", zh = "自动选择数码蜂与蜂群", tr = "Digital/Kovan Arılarını Seç", tl = "Auto Pili ng RBC Bees" }
	T["Auto Pick RBC Quest"] = { vi = "Tự chọn Nhiệm vụ RBC", ru = "Авто-выбор квеста RBC", es = "Elegir Misión RBC Auto.", pt = "Escolher Missão RBC Auto.", id = "Pilih Misi RBC Otomatis", th = "เลือกเควสต์ RBC อัตโนมัติ", zh = "自动挑选 RBC 任务", tr = "RBC Görevini Otomatik Seç", tl = "Auto Pili ng RBC Quest" }
	T["Auto Pick RBC Upgrades"] = { vi = "Tự chọn Nâng cấp RBC", ru = "Авто-выбор улучшений RBC", es = "Elegir Mejoras RBC", pt = "Escolher Melhorias RBC", id = "Pilih Upgrade RBC Otomatis", th = "เลือกอัปเกรด RBC อัตโนมัติ", zh = "自动选择 RBC 增益卡", tr = "RBC Yükseltmelerini Otomatik Seç", tl = "Auto Pili ng RBC Upgrades" }
	T["Auto Pick Retro Bees"] = { vi = "Tự chọn Ong Retro", ru = "Автовыбор пчёл в Ретро", es = "Elegir Abejas Retro Auto.", pt = "Escolher Abelhas Retro Auto.", id = "Pilih Lebah Retro Otomatis", th = "เลือกผึ้ง Retro อัตโนมัติ", zh = "自动选择复古挑战蜜蜂", tr = "Retro Arıları Otomatik Seç", tl = "Auto Pili ng Retro Bees" }
	T["Auto Plant Planters (Manual Slots)"] = { vi = "Tự trồng Chậu (Ô Thủ công 1-3)", ru = "Авто-посадка (Слоты 1-3)", es = "Plantar Macetas (Manual)", pt = "Plantar Vasos (Manual)", id = "Tanam Planter (Manual)", th = "ปลูกกระถางตามช่องที่กำหนดเอง", zh = "按手动槽位自动放置种植盆", tr = "Saksıları Otomatik Ek (Manuel)", tl = "Auto Tanim (Manual Slots)" }
	T["Auto Plant Sprouts (Magic Bean)"] = { vi = "Tự thả Đậu thần (Magic Bean)", ru = "Авто-посадка бобов (Sprout)", es = "Plantar Brotes (Frijol)", pt = "Plantar Brotos (Feijão)", id = "Tanam Sprout Otomatis", th = "ปลูกต้นอ่อน (Magic Bean) อัตโนมัติ", zh = "自动种植魔豆召唤豆芽", tr = "Otomatik Filiz Ek (Magic Bean)", tl = "Auto Tanim ng Sprouts" }
	T["Auto Planter Cycles / Monthly Rewards"] = { vi = "Tự chạy Chu kỳ Chậu / Quà Tháng", ru = "Авто-циклы и Месяч. награды", es = "Ciclos Auto / Mensuales", pt = "Ciclos Auto / Mensais", id = "Siklus Planter / Bulanan", th = "รันรอบกระถาง / รางวัลรายเดือนอัตโนมัติ", zh = "自动种植盆循环与月度奖励", tr = "Otomatik Saksı Döngüsü / Aylık", tl = "Auto Planter Cycles / Monthly" }
	T["Auto Pop Star Helper"] = { vi = "Hỗ trợ nổ Pop Star", ru = "Помощник Pop Star", es = "Asistente de Pop Star", pt = "Assistente de Pop Star", id = "Pembantu Pop Star", th = "ตัวช่วย Pop Star", zh = "Pop Star 辅助踩星/收集", tr = "Pop Star Yardımcısı", tl = "Auto Pop Star Helper" }
	T["Auto Quest"] = { vi = "Tự động làm Nhiệm vụ", ru = "Авто-квесты", es = "Misiones Automáticas", pt = "Missões Automáticas", id = "Misi Otomatis", th = "ทำเควสต์อัตโนมัติ", zh = "全自动做任务", tr = "Otomatik Görevler", tl = "Auto Quest" }
	T["Auto Quest Controls"] = { vi = "Điều khiển Tự làm Nhiệm vụ", ru = "Управление авто-квестами", es = "Controles de Auto Misión", pt = "Controles de Auto Missão", id = "Kontrol Misi Otomatis", th = "ควบคุมการทำเควสต์อัตโนมัติ", zh = "自动任务开关控制", tr = "Otomatik Görev Kontrolleri", tl = "Kontrol ng Auto Quest" }
	T["Auto Quests"] = { vi = "Tự làm Nhiệm vụ", ru = "Авто-квесты", es = "Misiones Automáticas", pt = "Missões Automáticas", id = "Misi Otomatis", th = "ทำเควสต์อัตโนมัติ", zh = "自动做任务", tr = "Otomatik Görevler", tl = "Auto Quests" }
	T["Auto Red Field Booster"] = { vi = "Tự kích Booster Bãi Đỏ", ru = "Авто Красный Бустер", es = "Auto Impulsor Campo Rojo", pt = "Auto Impulsionador Vermelho", id = "Booster Ladang Merah Otomatis", th = "กดบูสต์ทุ่งแดงอัตโนมัติ", zh = "自动激活红色花田增幅器", tr = "Otomatik Kırmızı Tarla Güçlendirici", tl = "Auto Red Field Booster" }
	T["Auto Rejoin When Kicked"] = { vi = "Tự vào lại khi bị Kick", ru = "Авто-перезаход при кике", es = "Reconectar al ser Expulsado", pt = "Reconectar se Expulso", id = "Gabung Ulang Otomatis", th = "เข้าเซิร์ฟใหม่อัตโนมัติเมื่อโดนเตะ", zh = "被踢出时自动重连", tr = "Atılınca Tekrar Bağlan", tl = "Auto Rejoin kapag Na-kick" }
	T["Auto Reroll Bad RBC Choices"] = { vi = "Tự Đổi lại Thẻ RBC Xấu", ru = "Авто-реролл плохих карт RBC", es = "Re-tirar Malas Opciones RBC", pt = "Rerolar Opções Ruins RBC", id = "Acak Ulang Pilihan Buruk RBC", th = "รีโรลตัวเลือก RBC ที่ไม่ดีอัตโนมัติ", zh = "自动重随较差 RBC 选项", tr = "Kötü RBC Seçimlerini Yenile", tl = "Auto Reroll ng Masamang RBC" }
	T["Auto Retro Swarm Challenge"] = { vi = "Tự động đánh Retro Swarm", ru = "Авто-Ретро испытание", es = "Auto Desafío Retro", pt = "Auto Desafio Retro", id = "Auto Retro Swarm", th = "ฟาร์ม Retro Challenge อัตโนมัติ", zh = "全自动刷复古蜂群挑战", tr = "Otomatik Retro Mücadelesi", tl = "Auto Retro Swarm Challenge" }
	T["Auto Return To Lobby On Game Over"] = { vi = "Tự về Sảnh khi Kết thúc ván", ru = "Выходить в лобби в конце", es = "Volver al Lobby al Terminar", pt = "Voltar ao Lobby ao Terminar", id = "Kembali ke Lobi Saat Selesai", th = "กลับล็อบบี้อัตโนมัติเมื่อจบเกม", zh = "结束后自动返回大厅", tr = "Oyun Bitince Lobiye Dön", tl = "Bumalik sa Lobby pagkatapos" }
	T["Auto Robo Bear Challenge (RBC)"] = { vi = "Tự chạy Thử thách Robo Bear", ru = "Авто Robo Bear (RBC)", es = "Auto Desafío Robo Bear", pt = "Auto Desafio Robo Bear", id = "Auto Tantangan Robo Bear", th = "ฟาร์ม Robo Bear Challenge อัตโนมัติ", zh = "全自动刷机器熊挑战 (RBC)", tr = "Otomatik Robo Bear (RBC)", tl = "Auto Robo Bear Challenge" }
end)(I18N_EXACT) end
do (function(T)
	T["Auto Robo Party"] = { vi = "Tự đánh Robo Party (Beesmas)", ru = "Авто Robo Party", es = "Auto Robo Party", pt = "Auto Robo Party", id = "Auto Robo Party", th = "ฟาร์ม Robo Party อัตโนมัติ", zh = "自动参与机甲派对挑战", tr = "Otomatik Robo Parti", tl = "Auto Robo Party" }
	T["Auto Roll Moon Amulet"] = { vi = "Tự quay Bùa Mặt Trăng", ru = "Авто-ролл Луны Амулета", es = "Girar Amuleto Lunar Auto.", pt = "Rolar Amuleto Lunar Auto.", id = "Roll Moon Amulet Otomatis", th = "สุ่มเครื่องรางดวงจันทร์อัตโนมัติ", zh = "自动重洗月亮护身符", tr = "Ay Muskası Otomatik Çevir", tl = "Auto Roll Moon Amulet" }
	T["Auto Roll Mutation"] = { vi = "Tự quay Đột biến Ong", ru = "Авто-ролл мутации", es = "Girar Mutación Auto.", pt = "Rolar Mutação Auto.", id = "Roll Mutasi Otomatis", th = "สุ่มกลายพันธุ์ผึ้งอัตโนมัติ", zh = "自动使用苦莓/霓虹莓洗变异", tr = "Mutasyon Otomatik Çevir", tl = "Auto Roll Mutation" }
	T["Auto Roll SSA"] = { vi = "Tự quay Bùa Sao Tối Thượng (SSA)", ru = "Авто-ролл SSA", es = "Girar SSA Automático", pt = "Rolar SSA Automático", id = "Roll SSA Otomatis", th = "สุ่มเครื่องราง SSA อัตโนมัติ", zh = "自动重洗终极星芒护身符 (SSA)", tr = "SSA Otomatik Çevir", tl = "Auto Roll SSA" }
	T["Auto Royal Jelly"] = { vi = "Tự quay Sữa Ong Chúa (Royal Jelly)", ru = "Авто Королевское Желе", es = "Auto Jalea Real", pt = "Auto Geleia Real", id = "Auto Royal Jelly", th = "สุ่มรอยัลเยลลีอัตโนมัติ", zh = "自动刷蜂王浆 (洗蜂)", tr = "Otomatik Arı Sütü (RJ)", tl = "Auto Royal Jelly" }
	T["Auto Royal Jelly Selected Cell"] = { vi = "Tự quay Royal Jelly Ô Đã chọn", ru = "Авто Royal Jelly для ячейки", es = "Auto Jalea Real en Celda", pt = "Auto Geleia Real na Célula", id = "Auto Royal Jelly di Sel", th = "ป้อนรอยัลเยลลีช่องที่เลือกอัตโนมัติ", zh = "自动对选定蜂巢格使用蜂王浆", tr = "Seçili Hücreye Oto RJ", tl = "Auto Royal Jelly sa Cell" }
	T["Auto Scorching Star Helper"] = { vi = "Hỗ trợ Scorching Star", ru = "Помощник Scorching Star", es = "Asistente de Scorching Star", pt = "Assistente de Scorching Star", id = "Pembantu Scorching Star", th = "ตัวช่วย Scorching Star", zh = "Scorching Star 辅助叠加", tr = "Scorching Star Yardımcısı", tl = "Auto Scorching Star Helper" }
	T["Auto Star Saw (Stinger)"] = { vi = "Tự kích hoạt Star Saw (Stinger)", ru = "Авто Звёздная пила (Жало)", es = "Auto Sierra Estelar (Aguijón)", pt = "Auto Serra Estelar (Ferrão)", id = "Auto Star Saw (Stinger)", th = "เปิด Star Saw อัตโนมัติ (Stinger)", zh = "自动星锯 (毒刺消包)", tr = "Otomatik Yıldız Testere", tl = "Auto Star Saw (Stinger)" }
	T["Auto Start Next RBC Round"] = { vi = "Tự bắt đầu Vòng RBC Tiếp theo", ru = "Авто-старт следующего раунда RBC", es = "Iniciar Siguiente Ronda RBC", pt = "Iniciar Próximo Round RBC", id = "Mulai Ronde RBC Berikutnya", th = "เริ่มรอบ RBC ถัดไปอัตโนมัติ", zh = "自动开始下一轮 RBC", tr = "Sonraki RBC Turunu Başlat", tl = "Auto Simula ng Susunod na Round" }
	T["Auto Sticker Printer (Basic Egg)"] = { vi = "Tự in Sticker từ Trứng Basic", ru = "Авто-принтер стикеров", es = "Impresora de Stickers Auto.", pt = "Impressora de Adesivos", id = "Printer Stiker Otomatis", th = "พิมพ์สติกเกอร์จากไข่ Basic อัตโนมัติ", zh = "自动使用基础蛋打印贴纸", tr = "Otomatik Çıkartma Yazıcısı", tl = "Auto Sticker Printer" }
	T["Auto Sticker Stack"] = { vi = "Tự động nạp Sticker Stack", ru = "Авто-стек стикеров", es = "Auto Sticker Stack", pt = "Auto Sticker Stack", id = "Auto Sticker Stack", th = "เติม Sticker Stack อัตโนมัติ", zh = "自动贴纸堆叠增益", tr = "Otomatik Çıkartma Yığını", tl = "Auto Sticker Stack" }
	T["Auto Store Excess Nectar"] = { vi = "Tự cất Nectar Thừa vào Kho", ru = "Сохранять лишний нектар", es = "Guardar Néctar Excedente", pt = "Guardar Néctar Excedente", id = "Simpan Nektar Berlebih", th = "เก็บน้ำหวานส่วนเกินลงคลังอัตโนมัติ", zh = "花蜜超标时自动存入花蜜罐", tr = "Fazla Nektarı Otomatik Depola", tl = "Auto Store Sobrang Nectar" }
	T["Auto Translate"] = { vi = "Tự động Dịch (Google Dịch)", ru = "Авто-перевод (Google)", es = "Traducción Automática", pt = "Tradução Automática", id = "Terjemahan Otomatis", th = "แปลภาษาอัตโนมัติ (Google)", zh = "自动翻译陌生文本 (Google)", tr = "Otomatik Çeviri (Google)", tl = "Auto Translate (Google)" }
	T["Automatically translates unknown text via Google Translate and caches it locally."] = { vi = "Tự động dịch mọi chữ của game chưa có sẵn bằng Google Dịch và lưu cache vào máy.", ru = "Автоматически переводит незнакомый текст через Google Переводчик и кэширует локально.", es = "Traduce automáticamente texto desconocido con Google Translate y lo guarda en caché.", pt = "Traduz automaticamente textos desconhecidos via Google Tradutor e salva em cache.", id = "Otomatis menerjemahkan teks baru lewat Google Translate dan menyimpannya di cache.", th = "แปลข้อความที่ยังไม่มีในระบบอัตโนมัติผ่าน Google Translate และเก็บแคชไว้ในเครื่อง", zh = "自动通过 Google 翻译未收录的游戏文本，并缓存到本地磁盘。", tr = "Bilinmeyen metinleri Google Çeviri ile otomatik çevirir ve yerel önbelleğe kaydeder.", tl = "Kusang isinasalin ang di-kilalang teksto gamit ang Google Translate at sine-save sa cache." }
	T["Auto Strawberry Dispenser"] = { vi = "Tự nhận Máy Strawberry", ru = "Авто-сбор Клубники", es = "Reclamar Dispensador de Fresas", pt = "Resgatar Dispensador de Morango", id = "Klaim Dispenser Strawberry", th = "รับสตรอว์เบอร์รี่ฟรีอัตโนมัติ", zh = "自动领取免费草莓机", tr = "Çilek Dağıtıcısını Al", tl = "Auto Strawberry Dispenser" }
	T["Auto Summon Honey Storm"] = { vi = "Tự triệu hồi Bão Mật (Honeystorm)", ru = "Авто Призыв Медового Шторма", es = "Invocar Tormenta de Miel", pt = "Invocar Tempestade de Mel", id = "Panggil Badai Madu Otomatis", th = "เรียกพายุน้ำผึ้งอัตโนมัติ", zh = "自动召唤蜂蜜风暴", tr = "Otomatik Bal Fırtınası Çağır", tl = "Auto Summon Honey Storm" }
	T["Auto Summon Mythic Meteor Shower"] = { vi = "Tự gọi Mưa Thiên Thạch (Meteor)", ru = "Авто Метеоритный Дождь", es = "Invocar Lluvia de Meteoros", pt = "Invocar Chuva de Meteoros", id = "Panggil Hujan Meteor", th = "เรียกฝนดาวตกอัตโนมัติ", zh = "自动召唤神话流星雨", tr = "Otomatik Meteor Yağmuru Çağır", tl = "Auto Summon Meteor Shower" }
	T["Auto Summon Special Sprout"] = { vi = "Tự gọi Chồi Đặc biệt (Special Sprout)", ru = "Авто Особый Росток", es = "Invocar Brote Especial", pt = "Invocar Broto Especial", id = "Panggil Sprout Spesial", th = "เรียกต้นอ่อนพิเศษอัตโนมัติ", zh = "自动召唤特殊豆芽", tr = "Otomatik Özel Filiz Çağır", tl = "Auto Summon Special Sprout" }
	T["Auto Swap Beequips For RBC"] = { vi = "Tự đổi Beequip khi vào RBC", ru = "Авто-свап биквипов для RBC", es = "Cambiar Beequips en RBC", pt = "Trocar Beequips no RBC", id = "Tukar Otomatis untuk RBC", th = "สลับ Beequip อัตโนมัติเมื่อเข้า RBC", zh = "挑战 RBC 时自动切换装备", tr = "RBC İçin Beequip Değiştir", tl = "Auto Swap para sa RBC" }
	T["Auto Treat Dispenser"] = { vi = "Tự nhận Máy Treat", ru = "Авто-сбор Угощений (Treats)", es = "Reclamar Dispensador de Treats", pt = "Resgatar Dispensador de Treats", id = "Klaim Dispenser Treat", th = "รับขนมผึ้งฟรีอัตโนมัติ", zh = "自动领取蜜蜂零食机", tr = "Ödül Maması Dağıtıcısını Al", tl = "Auto Treat Dispenser" }
	T["Auto Use Boost Items In RBC"] = { vi = "Tự dùng Đồ Boost trong RBC", ru = "Авто-бусты в RBC", es = "Usar Boosts en RBC", pt = "Usar Boosts no RBC", id = "Pakai Item Boost di RBC", th = "ใช้ไอเทมบูสต์ใน RBC อัตโนมัติ", zh = "挑战 RBC 时自动使用增幅道具", tr = "RBC'de Güçlendirici Kullan", tl = "Auto Gamit ng Boost sa RBC" }
	T["Auto Use Demon Mask While Farming Mob"] = { vi = "Tự đeo Demon Mask khi Đánh Quái", ru = "Маска Демона на мобах", es = "Máscara Demon con Mobs", pt = "Máscara Demon em Mobs", id = "Demon Mask saat Lawan Mob", th = "ใส่หน้ากาก Demon ตอนตีมอน", zh = "打常规怪时自动切恶魔面具", tr = "Canavarlarda Demon Mask Tak", tl = "Auto Demon Mask sa Mob" }
	T["Auto Use Field Dice Until Desired Field"] = { vi = "Tự tung Xúc xắc đến Bãi Mục tiêu", ru = "Крутить кубики до поля", es = "Tirar Dados hasta Campo", pt = "Rolar Dados até o Campo", id = "Lempar Dadu sampai Ladang", th = "ทอยลูกเต๋าจนกว่าจะได้ทุ่งเป้าหมาย", zh = "自动掷骰子直至刷出目标花田", tr = "İstenen Tarlaya Kadar Zar At", tl = "Auto Dice Hanggang Makuha" }
	T["Auto Use Honey Mask When Convert"] = { vi = "Tự đeo Honey Mask khi Xả Mật", ru = "Маска Мёда при конверте", es = "Máscara de Miel al Convertir", pt = "Máscara de Mel ao Converter", id = "Honey Mask saat Konversi", th = "ใส่หน้ากาก Honey ตอนแปลงน้ำผึ้ง", zh = "回巢产蜜时自动切蜂蜜面具", tr = "Dönüşümde Bal Maskesi Tak", tl = "Auto Honey Mask sa Pag-convert" }
	T["Auto Use Snow Machine"] = { vi = "Tự bật Máy Tuyết (Snow Machine)", ru = "Авто Снежная машина", es = "Usar Máquina de Nieve", pt = "Usar Máquina de Neve", id = "Nyalakan Mesin Salju", th = "เปิดเครื่องทำหิมะอัตโนมัติ", zh = "自动激活制雪机", tr = "Kar Makinesini Otomatik Kullan", tl = "Auto Gamit ng Snow Machine" }
	T["Auto Use Spark Staff When Ant Battle"] = { vi = "Tự cầm Spark Staff khi Đánh Kiến", ru = "Spark Staff в бою с муравьями", es = "Usar Spark Staff en Hormigas", pt = "Usar Spark Staff nas Formigas", id = "Spark Staff saat Lawan Semut", th = "ถือ Spark Staff ตอนสู้มดอัตโนมัติ", zh = "蚂蚁挑战时自动换上电火花杖", tr = "Karınca Savaşında Spark Staff", tl = "Auto Spark Staff sa Ant" }
	T["Auto Use Sprinkler"] = { vi = "Tự đặt Sprinkler", ru = "Авто-разбрызгиватель", es = "Usar Aspersor Auto.", pt = "Usar Aspersor Auto.", id = "Pasang Sprinkler Otomatis", th = "วางสปริงเกอร์อัตโนมัติ", zh = "自动放置洒水器", tr = "Otomatik Fıskiye", tl = "Auto Gamit ng Sprinkler" }
	T["Auto Use Stinger For Selected Boss"] = { vi = "Tự dùng Stinger với Boss Đã chọn", ru = "Авто-Жало на выбранного босса", es = "Usar Aguijón en Jefe Elegido", pt = "Usar Ferrão no Chefe", id = "Pakai Stinger ke Bos Terpilih", th = "ใช้ Stinger กับบอสที่เลือกอัตโนมัติ", zh = "挑战选定首领时自动开启毒刺", tr = "Seçili Boss İçin İğne Kullan", tl = "Auto Stinger sa Napiling Boss" }
	T["Auto Use Stinger In RBC"] = { vi = "Tự dùng Stinger trong RBC", ru = "Авто-Жало в RBC", es = "Usar Aguijón en RBC", pt = "Usar Ferrão no RBC", id = "Pakai Stinger di RBC", th = "ใช้สติงเกอร์ใน RBC อัตโนมัติ", zh = "挑战 RBC 时自动使用毒刺", tr = "RBC'de İğne (Stinger) Kullan", tl = "Auto Gamit ng Stinger sa RBC" }
	T["Auto collect selected boost/crit tokens while fighting mobs & bosses."] = { vi = "Tự nhặt các token tăng sát thương/tốc độ đánh khi đang đánh quái & boss.", ru = "Авто-подбор выбранных боевых токенов во время боя с мобами и боссами.", es = "Recoge tokens de daño/crítico seleccionados al luchar contra mobs y jefes.", pt = "Coleta tokens de ataque/crítico selecionados ao enfrentar mobs e chefes.", id = "Ambil token buff serangan terpilih saat melawan mob & bos.", th = "เก็บโทเค็นเพิ่มดาเมจและคริติคอลที่เลือกไว้ขณะสู้มอนและบอส", zh = "击杀怪物与首领期间自动拾取选定的增伤与暴击令牌。", tr = "Canavar ve bosslarla savaşırken seçili saldırı/kritik tokenlerini toplar.", tl = "Kusang kinokolekta ang napiling boost/crit tokens habang lumalaban sa mob/boss." }
	T["Auto-Kick on High/Frozen Ping"] = { vi = "Tự Thoát game nếu Ping Cao/Đơ", ru = "Авто-кик при высоком пинге", es = "Salir si Ping Alto/Congelado", pt = "Sair se Ping Alto/Travado", id = "Keluar Otomatis saat Ping Tinggi", th = "ออกเกมอัตโนมัติเมื่อปิงสูง/ค้าง", zh = "高延迟或网络卡死时自动退服", tr = "Yüksek/Donmuş Pingde Çık", tl = "Auto-Kick sa Mataas na Ping" }
	T["Auto-buy hive slots & Basic Eggs until this bee count is reached (35 opens 35-Bee Gate)."] = { vi = "Tự mua thêm ô tổ và trứng Basic Egg cho đến khi đủ số ong mục tiêu (35 mở cổng 35 ong).", ru = "Автопокупка ячеек улья и Basic Egg до заданного числа (35 открывает ворота 35 пчёл).", es = "Compra ranuras y Basic Eggs hasta llegar a esta cantidad (35 abre la puerta de 35).", pt = "Compra slots e Basic Eggs até atingir essa quantidade (35 abre o portão de 35).", id = "Beli slot sarang & Basic Egg hingga jumlah lebah tercapai (35 membuka gerbang 35).", th = "ซื้อช่องรังและ Basic Egg อัตโนมัติจนครบจำนวนที่ตั้ง (35 ตัวเปิดประตู 35)", zh = "自动购买蜂巢格并孵化基础蛋，直到达到目标蜜蜂数（35 只解锁 35 蜂门）。", tr = "Bu sayıya ulaşana kadar kovan yuvası ve Basic Egg alır (35 kapısını açar).", tl = "Kusang bibili ng hive slots at Basic Eggs hanggang maabot ang bilang (35 ay magbubukas ng gate)." }
	T["Auto-fits small/mobile screens or sets a custom window scale."] = { vi = "Tự co giãn cho màn hình nhỏ/điện thoại hoặc đặt tỉ lệ tùy chỉnh.", ru = "Автоподстройка под мобильный экран или ручной масштаб.", es = "Ajusta la ventana para móviles o escala personalizada.", pt = "Ajusta a tela para celular ou define escala personalizada.", id = "Menyesuaikan ukuran layar HP atau skala khusus.", th = "ปรับขนาดอัตโนมัติสำหรับมือถือหรือกำหนดเอง", zh = "自动适配手机小屏或手动设置窗口缩放。", tr = "Mobil ekranlara uyarlar veya özel ölçek ayarlar.", tl = "Kusang umaakma sa mobile screen o custom scale." }
	T["Automatically banks excess nectar into Nectar Pot and claims it back when nectar runs low."] = { vi = "Tự cất nectar dư vào Nectar Pot và rút ra khi thanh nectar xuống thấp.", ru = "Автоматически сохраняет лишний нектар в горшок и забирает при нехватке.", es = "Guarda néctar sobrante en el Tarro y lo reclama cuando baja.", pt = "Armazena néctar extra no Pote e resgata quando estiver baixo.", id = "Menyimpan kelebihan nektar ke Nectar Pot dan mengambilnya saat menipis.", th = "เก็บน้ำหวานส่วนเกินลง Nectar Pot และดึงกลับมาใช้เมื่อเหลือน้อยอัตโนมัติ", zh = "花蜜溢出时自动存入花蜜罐，并在花蜜不足时自动提取补充。", tr = "Fazla nektarı küpe depolar ve azaldığında geri alır.", tl = "Kusang itinatabi ang sobrang nectar sa Nectar Pot at kinukuha kapag paubos na." }
	T["Automatically collects completed badges via BadgeEvent."] = { vi = "Tự động nhận huy hiệu đã hoàn thành qua BadgeEvent.", ru = "Автоматически забирает готовые значки через BadgeEvent.", es = "Recoge automáticamente las insignias completadas vía BadgeEvent.", pt = "Resgata automaticamente insígnias concluídas via BadgeEvent.", id = "Mengambil lencana yang sudah selesai secara otomatis melalui BadgeEvent.", th = "รับเหรียญตราที่เสร็จสมบูรณ์แล้วอัตโนมัติผ่าน BadgeEvent", zh = "通过服务端事件自动领取已达成条件的游戏徽章。", tr = "Tamamlanan rozetleri BadgeEvent ile otomatik toplar.", tl = "Kusang kinokolekta ang natapos na badges gamit ang BadgeEvent." }
	T["Automatically disables High-Speed Mode and Instant TP if server anti-cheat CollectibleKicks increases."] = { vi = "Tự tắt High-Speed Mode và Instant TP nếu chỉ số chống gian lận CollectibleKicks của server tăng.", ru = "Авто-отключение высокой скорости и Мгнов. ТП при росте CollectibleKicks.", es = "Desactiva Alta Velocidad y TP Instantáneo si sube CollectibleKicks del servidor.", pt = "Desativa Alta Velocidade e TP Instantâneo se CollectibleKicks aumentar.", id = "Matikan High-Speed Mode dan Instant TP otomatis jika CollectibleKicks meningkat.", th = "ปิด High-Speed Mode และ Instant TP อัตโนมัติหากเซิร์ฟเวอร์ตรวจจับ CollectibleKicks เพิ่มขึ้น", zh = "检测到服务端反作弊计数 (CSKC) 上升时自动降速并关闭瞬移。", tr = "CollectibleKicks artarsa Yüksek Hız ve Anında TP'yi otomatik kapatır.", tl = "Kusang pinapatay ang High-Speed Mode at Instant TP kapag tumaas ang CollectibleKicks." }
	T["Automatically picks the lowest nectar, best field, and best available planter (auto-disables Manual Slots)."] = { vi = "Tự chọn nectar thấp nhất, bãi tốt nhất và chậu phù hợp nhất (tự tắt Ô Thủ công).", ru = "Авто-выбор самого низкого нектара, лучшего поля и плантера (откл. ручные слоты).", es = "Elige automáticamente el néctar más bajo, mejor campo y maceta disponible.", pt = "Escolhe automaticamente o menor néctar, melhor campo e vaso disponível.", id = "Memilih nektar terendah, ladang terbaik, dan planter tersedia secara otomatis.", th = "เลือกน้ำหวานที่น้อยสุด ทุ่งที่ดีที่สุด และกระถางอัตโนมัติ (ปิดโหมดปลูกเอง)", zh = "自动选择当前最低花蜜、最优花田及可用种植盆（启用时自动关闭手动槽位）。", tr = "En düşük nektarı, en iyi tarlayı ve uygun saksıyı otomatik seçer.", tl = "Kusang pumipili ng pinakamababang nectar, field, at planter (pinapatay ang Manual Slots)." }
	T["Backup Field"] = { vi = "Bãi Dự phòng", ru = "Запасное поле", es = "Campo de Respaldo", pt = "Campo Reserva", id = "Ladang Cadangan", th = "ทุ่งสำรอง", zh = "备用花田", tr = "Yedek Tarla", tl = "Backup Field" }
	T["Badge Field Priority"] = { vi = "Ưu tiên Bãi Cày Huy hiệu", ru = "Приоритет полей для значков", es = "Prioridad Campo Insignias", pt = "Prioridade Campo Insígnias", id = "Prioritas Ladang Lencana", th = "ลำดับเลือกทุ่งทำเหรียญตรา", zh = "徽章花田选择策略", tr = "Rozet Tarla Önceliği", tl = "Prayoridad sa Badge Field" }
	T["Balanced"] = { vi = "Cân bằng", ru = "Баланс", es = "Equilibrado", pt = "Equilibrado", id = "Seimbang", th = "สมดุล", zh = "均衡流", tr = "Dengeli", tl = "Balanse" }
	T["Balanced (Default)"] = { vi = "Cân bằng (Mặc định)", ru = "Сбалансированный", es = "Equilibrado", pt = "Equilibrado", id = "Seimbang (Default)", th = "สมดุล (ค่าเริ่มต้น)", zh = "均衡模式 (默认)", tr = "Dengeli (Varsayılan)", tl = "Balanse (Default)" }
	T["Balloon"] = { vi = "Đứng dưới Bóng", ru = "Шар", es = "Globo", pt = "Balão", id = "Balon", th = "ลูกโป่ง", zh = "追踪气球", tr = "Balon", tl = "Lobo" }
	T["Balloon Blessing Threshold"] = { vi = "Ngưỡng Blessing Bóng Mật", ru = "Порог баффа шара", es = "Umbral Bendición de Globo", pt = "Limite Bênção do Balão", id = "Batas Blessing Balon", th = "ระดับ Blessing ลูกโป่ง", zh = "气球祝福转换阈值", tr = "Balon Kutsama Eşiği", tl = "Balloon Blessing Threshold" }
	T["Basic"] = { vi = "Cơ bản (Basic)", ru = "Обычный", es = "Básico", pt = "Básico", id = "Dasar", th = "ธรรมดา", zh = "普通", tr = "Temel", tl = "Basic" }
	T["Bee Swarm Simulator"] = { vi = "Bee Swarm Simulator", ru = "Bee Swarm Simulator", es = "Bee Swarm Simulator", pt = "Bee Swarm Simulator", id = "Bee Swarm Simulator", th = "Bee Swarm Simulator", zh = "Bee Swarm Simulator", tr = "Bee Swarm Simulator", tl = "Bee Swarm Simulator" }
	T["Bee Token Priority"] = { vi = "Ưu tiên Token Ong", ru = "Приоритет токенов пчёл", es = "Prioridad de Tokens de Abeja", pt = "Prioridade de Tokens", id = "Prioritas Token Lebah", th = "ลำดับความสำคัญโทเค็นผึ้ง", zh = "蜜蜂技能令牌优先级", tr = "Arı Token Önceliği", tl = "Prayoridad ng Bee Token" }
	T["Beecon Hub"] = { vi = "Beecon Hub", ru = "Beecon Hub", es = "Beecon Hub", pt = "Beecon Hub", id = "Beecon Hub", th = "Beecon Hub", zh = "Beecon Hub", tr = "Beecon Hub", tl = "Beecon Hub" }
	T["Beequip Loadout Presets (Safe Swap)"] = { vi = "Bộ Trang bị Beequip (Đổi An toàn)", ru = "Пресеты Биквипов (Безопасный свап)", es = "Perfiles de Beequips (Seguro)", pt = "Perfis de Beequips (Seguro)", id = "Preset Beequip (Tukar Aman)", th = "ชุดโหลดเอาต์ Beequip (สลับปลอดภัย)", zh = "蜜蜂装备预设 (安全切换)", tr = "Beequip Setleri (Güvenli Değişim)", tl = "Mga Preset ng Beequip (Ligtas)" }
	T["Beequip Preset Status"] = { vi = "Trạng thái Bộ Beequip", ru = "Статус пресета Биквипов", es = "Estado de Beequips", pt = "Status dos Beequips", id = "Status Preset Beequip", th = "สถานะพรีเซ็ต Beequip", zh = "蜜蜂装备预设状态", tr = "Beequip Set Durumu", tl = "Katayuan ng Beequip" }
	T["Benchmark Status"] = { vi = "Trạng thái Benchmark", ru = "Статус теста полей", es = "Estado del Benchmark", pt = "Status do Benchmark", id = "Status Benchmark", th = "สถานะการทดสอบ", zh = "基准测试状态", tr = "Benchmark Durumu", tl = "Katayuan ng Benchmark" }
	T["Best Blue Field"] = { vi = "Bãi Xanh (Blue) Tốt nhất", ru = "Лучшее синее поле", es = "Mejor Campo Azul", pt = "Melhor Campo Azul", id = "Ladang Biru Terbaik", th = "ทุ่งสีฟ้าที่ดีที่สุด", zh = "首选蓝色花田", tr = "En İyi Mavi Tarla", tl = "Pinakamagandang Blue Field" }
	T["Best Red Field"] = { vi = "Bãi Đỏ (Red) Tốt nhất", ru = "Лучшее красное поле", es = "Mejor Campo Rojo", pt = "Melhor Campo Vermelho", id = "Ladang Merah Terbaik", th = "ทุ่งสีแดงที่ดีที่สุด", zh = "首选红色花田", tr = "En İyi Kırmızı Tarla", tl = "Pinakamagandang Red Field" }
	T["Best White Field"] = { vi = "Bãi Trắng (White) Tốt nhất", ru = "Лучшее белое поле", es = "Mejor Campo Blanco", pt = "Melhor Campo Branco", id = "Ladang Putih Terbaik", th = "ทุ่งสีขาวที่ดีที่สุด", zh = "首选白色花田", tr = "En İyi Beyaz Tarla", tl = "Pinakamagandang White Field" }
	T["Bitterberry Batch Size"] = { vi = "Số Bitterberry Mỗi lượt quay", ru = "Размер пачки Bitterberry", es = "Lote de Bitterberry", pt = "Lote de Bitterberry", id = "Jumlah Bitterberry Sekaligus", th = "จำนวน Bitterberry ต่อรอบ", zh = "每次投入苦莓数量", tr = "Bitterberry Parti Boyutu", tl = "Dami ng Bitterberry bawat Batch" }
	T["Blender"] = { vi = "Chế đồ Blender", ru = "Блендер", es = "Licuadora", pt = "Liquidificador", id = "Blender", th = "เครื่องปั่น", zh = "搅拌机", tr = "Karıştırıcı", tl = "Blender" }
	T["Blender Craft Count"] = { vi = "Số lượng Chế Blender", ru = "Количество крафта в Блендере", es = "Cantidad a Fabricar", pt = "Quantidade na Licuadora", id = "Jumlah Craft Blender", th = "จำนวนที่ต้องการปั่น", zh = "搅拌机合成次数", tr = "Karıştırıcı Üretim Sayısı", tl = "Bilang ng I-craft sa Blender" }
	T["Blender Recipe"] = { vi = "Công thức Chế đồ (Blender)", ru = "Рецепт Блендера", es = "Receta de Licuadora", pt = "Receita do Liquidificador", id = "Resep Blender", th = "สูตรผสมเครื่องปั่น", zh = "搅拌机合成配方", tr = "Karıştırıcı Tarifi", tl = "Blender Recipe" }
	T["Blue"] = { vi = "Xanh dương", ru = "Синий", es = "Azul", pt = "Azul", id = "Biru", th = "สีน้ำเงิน", zh = "蓝", tr = "Mavi", tl = "Asul" }
	T["Blue Brick Field"] = { vi = "Bãi Gạch Xanh", ru = "Синее кирпичное поле", es = "Campo Ladrillos Azul", pt = "Campo Tijolos Azul", id = "Ladang Bata Biru", th = "ทุ่งอิฐฟ้า", zh = "蓝色砖块田", tr = "Mavi Tuğla Tarlası", tl = "Blue Brick Field" }
	T["Blue Field Mask"] = { vi = "Mặt nạ Bãi Xanh", ru = "Маска для синих полей", es = "Máscara Campo Azul", pt = "Máscara Campo Azul", id = "Masker Ladang Biru", th = "หน้ากากทุ่งสีฟ้า", zh = "蓝色花田专用面具", tr = "Mavi Tarla Maskesi", tl = "Maskara sa Blue Field" }
	T["Blue Hive Farm"] = { vi = "Tổ Xanh Farm Cog", ru = "Синий фарм", es = "Colmena Azul Farm", pt = "Colmeia Azul Farm", id = "Farm Hive Biru", th = "รังฟ้าฟาร์ม", zh = "蓝蜂刷分", tr = "Mavi Farm", tl = "Blue Hive Farm" }
	T["Boost > Quest > Dupe > Selected"] = { vi = "Boost > Nhiệm vụ > Dupe > Bãi chọn", ru = "Буст > Квест > Dupe > Выбранное", es = "Boost > Misión > Dupe > Elegido", pt = "Boost > Missão > Dupe > Escolhido", id = "Boost > Misi > Dupe > Dipilih", th = "บูสต์ > เควสต์ > Dupe > ที่เลือก", zh = "增幅 > 任务 > 复制 > 自选田", tr = "Boost > Görev > Dupe > Seçili", tl = "Boost > Misyon > Dupe > Napili" }
	T["Boost Consumables (Reserve Guarded)"] = { vi = "Đồ Boost sẽ dùng (Có giữ dự phòng)", ru = "Расходники буста (с резервом)", es = "Consumibles de Boost", pt = "Consumíveis de Boost", id = "Item Boost (Dengan Cadangan)", th = "ไอเทมบูสต์ที่ใช้ (มีระบบกันหมด)", zh = "增幅消耗品 (带库存保留底线)", tr = "Güçlendirici Eşyalar (Korumalı)", tl = "Mga Boost Consumable" }
	T["Boost Dice Type"] = { vi = "Loại Xúc xắc (Dice) Boost", ru = "Тип кубика (Dice) для буста", es = "Tipo de Dado de Boost", pt = "Tipo de Dado de Boost", id = "Jenis Dadu Boost", th = "ชนิดลูกเต๋าบูสต์", zh = "增幅使用的田野骰子", tr = "Boost Zar Türü", tl = "Uri ng Boost Dice" }
	T["Boost Target Field"] = { vi = "Bãi Mục tiêu khi Boost", ru = "Целевое поле буста", es = "Campo Objetivo del Boost", pt = "Campo Alvo do Boost", id = "Ladang Target Boost", th = "ทุ่งเป้าหมายสำหรับบูสต์", zh = "协同增幅目标花田", tr = "Boost Hedef Tarlası", tl = "Target Field para sa Boost" }
	T["Boost Window"] = { vi = "Thời lượng Phiên Boost", ru = "Окно длительности буста", es = "Duración del Boost", pt = "Janela de Boost", id = "Durasi Boost", th = "ระยะเวลาบูสต์", zh = "增幅持续窗口时长", tr = "Boost Süresi", tl = "Tagal ng Boost" }
	T["Boosts & Sprouts"] = { vi = "Boost & Chồi non", ru = "Бусты и Ростки", es = "Potenciadores y Brotes", pt = "Boosts e Brotos", id = "Boost & Tunas", th = "บูสต์และต้นอ่อน", zh = "增益与豆芽", tr = "Güçlendirme ve Filizler", tl = "Mga Boost at Sprout" }
	T["Boots & Guards"] = { vi = "Chỉ Giày & Giáp vai", ru = "Сапоги и Наплечники", es = "Botas y Guardias", pt = "Botas e Protetores", id = "Sepatu & Pelindung", th = "รองเท้า & เกราะไหล่", zh = "仅购买鞋子与护肩", tr = "Çizme ve Koruyucular", tl = "Boots at Guards" }
	T["Boss Collector Override"] = { vi = "Đổi Gậy khi Đánh Boss", ru = "Оружие для босса", es = "Herramienta contra Jefe", pt = "Coletor contra Chefe", id = "Pengumpul Khusus Bos", th = "เปลี่ยนอาวุธเฉพาะบอส", zh = "打该首领时替换采集器", tr = "Boss Toplayıcı Geçersiz Kılma", tl = "Collector Override sa Boss" }
	T["Boss Cooldown Timers"] = { vi = "Thời gian Hồi sinh Các Boss", ru = "Таймеры возрождения боссов", es = "Tiempos de Jefes", pt = "Tempos dos Chefes", id = "Timer Cooldown Bos", th = "เวลาคูลดาวน์บอสทั้งหมด", zh = "世界首领重生冷却时间", tr = "Boss Bekleme Süreleri", tl = "Mga Boss Cooldown Timer" }
	T["Boss Hunter"] = { vi = "Săn Boss", ru = "Охота на боссов", es = "Cazador de Jefes", pt = "Caçador de Chefes", id = "Pemburu Bos", th = "เน้นล่าบอส", zh = "专攻首领", tr = "Boss Avcısı", tl = "Boss Hunter" }
	T["Boss Mask Override"] = { vi = "Đổi Mặt nạ khi Đánh Boss", ru = "Маска для босса", es = "Máscara contra Jefe", pt = "Máscara contra Chefe", id = "Masker Khusus Bos", th = "เปลี่ยนหน้ากากเฉพาะบอส", zh = "打该首领时替换面具", tr = "Boss Maskesi Geçersiz Kılma", tl = "Mask Override sa Boss" }
	T["Bot Status"] = { vi = "Trạng thái Bot", ru = "Статус бота", es = "Estado del Bot", pt = "Status do Bot", id = "Status Bot", th = "สถานะบอท", zh = "脚本状态", tr = "Bot Durumu", tl = "Katayuan ng Bot" }
end)(I18N_EXACT) end
do (function(T)
	T["Bottom"] = { vi = "Cuối bãi", ru = "Низ", es = "Abajo", pt = "Baixo", id = "Bawah", th = "ด้านล่าง", zh = "下方", tr = "Alt", tl = "Ibaba" }
	T["Bubble"] = { vi = "Đạp Bong bóng", ru = "Лопать пузыри", es = "Burbujas", pt = "Bolhas", id = "Gelembung", th = "เหยียบฟองสบู่", zh = "踩泡泡", tr = "Baloncuk Patlat", tl = "Bubble" }
	T["Bundle 1 > 6"] = { vi = "Gói 1 > 6 (Rẻ trước)", ru = "Набор 1 > 6", es = "Paquete 1 > 6", pt = "Pacote 1 > 6", id = "Paket 1 > 6", th = "แพ็ก 1 > 6", zh = "礼包 1 > 6 (由低到高)", tr = "Paket 1 > 6", tl = "Bundle 1 > 6" }
	T["Bundle 6 > 1"] = { vi = "Gói 6 > 1 (Đắt trước)", ru = "Набор 6 > 1", es = "Paquete 6 > 1", pt = "Pacote 6 > 1", id = "Paket 6 > 1", th = "แพ็ก 6 > 1", zh = "礼包 6 > 1 (由高到低)", tr = "Paket 6 > 1", tl = "Bundle 6 > 1" }
	T["Buy Dapper Bundles Now"] = { vi = "Mua Gói Dapper Bear Ngay", ru = "Купить наборы Dapper сейчас", es = "Comprar Paquetes Dapper Ya", pt = "Comprar Pacotes Dapper Agora", id = "Beli Paket Dapper Sekarang", th = "ซื้อแพ็ก Dapper Bear ทันที", zh = "立即购买符合条件的 Dapper 礼包", tr = "Dapper Paketlerini Şimdi Al", tl = "Bilhin ang Dapper Bundles Ngayon" }
	T["Buys and equips the next affordable Planter, Guard, or Boots upgrade safely."] = { vi = "Mua và trang bị an toàn Chậu cây, Giáp vai hoặc Giày nâng cấp tiếp theo nếu đủ tiền.", ru = "Безопасно покупает и надевает следующий доступный плантер, наплечник или сапоги.", es = "Compra y equipa de forma segura la siguiente mejora de maceta, guardia o botas.", pt = "Compra e equipa com segurança o próximo upgrade de vaso, protetor ou botas.", id = "Membeli dan memasang upgrade Planter, Pelindung, atau Sepatu berikutnya dengan aman.", th = "ซื้อและสวมใส่อัปเกรดกระถาง เกราะไหล่ หรือรองเท้าชิ้นถัดไปเมื่อทรัพยากรพอ", zh = "安全购买并自动装备下一个可负担的种植盆、护肩或鞋子升级。", tr = "Uygun olan bir sonraki saksı, koruyucu veya çizme yükseltmesini güvenle alır.", tl = "Ligtas na bumibili at nagsu-suot ng susunod na Planter, Guard, o Boots upgrade." }
	T["Callback error"] = { vi = "Lỗi xử lý (Callback)", ru = "Ошибка обратного вызова", es = "Error de callback", pt = "Erro de callback", id = "Error callback", th = "เกิดข้อผิดพลาด Callback", zh = "回调执行出错", tr = "Geri çağrı hatası", tl = "May error sa callback" }
	T["Cancel"] = { vi = "Hủy", ru = "Отмена", es = "Cancelar", pt = "Cancelar", id = "Batal", th = "ยกเลิก", zh = "取消", tr = "İptal", tl = "Kanselahin" }
	T["Catch Coconut"] = { vi = "Hứng Dừa rơi", ru = "Ловить кокосы", es = "Atrapar Cocos", pt = "Pegar Cocos", id = "Tangkap Kelapa", th = "รับมะพร้าว", zh = "接椰子", tr = "Hindistancevizi Yakala", tl = "Sumalo ng Niyog" }
	T["Catch Star"] = { vi = "Bắt Sao rơi", ru = "Ловить звёзды", es = "Atrapar Estrellas", pt = "Pegar Estrelas", id = "Tangkap Bintang", th = "รับดาวตก", zh = "接星星", tr = "Yıldız Yakala", tl = "Sumalo ng Bituin" }
	T["Catch approach setting (in-field catching always uses walk)."] = { vi = "Tốc độ di chuyển khi hứng đồ rơi (trong bãi luôn đi bộ an toàn).", ru = "Настройка скорости ловли (внутри поля всегда используется ходьба).", es = "Ajuste de velocidad al atrapar (en campo siempre camina).", pt = "Ajuste de aproximação para pegar itens (no campo sempre anda).", id = "Pengaturan kecepatan menangkap (di ladang selalu berjalan kaki).", th = "ตั้งค่าความเร็วรับของตก (ขณะอยู่ในทุ่งจะเดินเสมอเพื่อความปลอดภัย)", zh = "高空接道具赶路速度（进入目标花田后始终切换为安全步行）。", tr = "Yakalama yaklaşım ayarı (tarlada her zaman yürür).", tl = "Bilis ng paglapit sa pag-salo (sa loob ng field ay laging naglalakad)." }
	T["Category Priority Tiers"] = { vi = "Phân tầng Ưu tiên Theo Nhóm", ru = "Уровни приоритета категорий", es = "Niveles por Categoría", pt = "Níveis por Categoria", id = "Tingkat Prioritas Kategori", th = "ลำดับความสำคัญตามหมวดหมู่", zh = "分类任务优先级分层", tr = "Kategori Öncelik Seviyeleri", tl = "Mga Tier ng Kategorya" }
	T["Cell Column (X)"] = { vi = "Cột Ô Tổ (X)", ru = "Столбец ячейки (X)", es = "Columna de Celda (X)", pt = "Coluna da Célula (X)", id = "Kolom Sel (X)", th = "คอลัมน์ช่องรัง (X)", zh = "蜂巢列坐标 (X)", tr = "Hücre Sütunu (X)", tl = "Column ng Cell (X)" }
	T["Cell Row (Y)"] = { vi = "Hàng Ô Tổ (Y)", ru = "Строка ячейки (Y)", es = "Fila de Celda (Y)", pt = "Linha da Célula (Y)", id = "Baris Sel (Y)", th = "แถวช่องรัง (Y)", zh = "蜂巢行坐标 (Y)", tr = "Hücre Satırı (Y)", tl = "Row ng Cell (Y)" }
	T["Center"] = { vi = "Giữa bãi", ru = "Центр", es = "Centro", pt = "Centro", id = "Tengah", th = "กลางทุ่ง", zh = "正中心", tr = "Merkez", tl = "Gitna" }
	T["Changes the display language of the interface."] = { vi = "Thay đổi ngôn ngữ hiển thị của giao diện.", ru = "Изменяет язык отображения интерфейса.", es = "Cambia el idioma de visualización de la interfaz.", pt = "Altera o idioma de exibição da interface.", id = "Mengubah bahasa tampilan antarmuka.", th = "เปลี่ยนภาษาที่แสดงบนหน้าต่างเมนู", zh = "更改界面的显示语言。", tr = "Arayüzün görüntüleme dilini değiştirir.", tl = "Pinapalitan ang wika ng interface." }
	T["Changes the interface theme."] = { vi = "Đổi bảng màu giao diện.", ru = "Меняет цветовую тему интерфейса.", es = "Cambia el tema de la interfaz.", pt = "Muda o tema da interface.", id = "Mengubah tema antarmuka.", th = "เปลี่ยนธีมสีของหน้าต่าง", zh = "更改界面配色主题。", tr = "Arayüz temasını değiştirir.", tl = "Pinapalitan ang tema ng UI." }
	T["Checks Ping, CollectibleKicks (CSKC), Shadow Ban, and Windy Favor"] = { vi = "Kiểm tra Ping, CollectibleKicks (CSKC), Shadow Ban và điểm Windy Favor", ru = "Проверяет Пинг, CollectibleKicks (CSKC), Теневой бан и Windy Favor", es = "Comprueba Ping, CollectibleKicks (CSKC), Shadow Ban y Windy Favor", pt = "Verifica Ping, CollectibleKicks (CSKC), Shadow Ban e Windy Favor", id = "Memeriksa Ping, CollectibleKicks (CSKC), Shadow Ban, dan Windy Favor", th = "ตรวจสอบ Ping, CollectibleKicks (CSKC), Shadow Ban และค่า Windy Favor", zh = "实时检测网络延迟、CSKC 反作弊计数、影子封禁状态及风神祭坛好感度", tr = "Ping, CollectibleKicks (CSKC), Gölge Yasaklama ve Windy Favor kontrol eder", tl = "Sinusuri ang Ping, CollectibleKicks (CSKC), Shadow Ban, at Windy Favor" }
	T["Chinese"] = { vi = "Tiếng Trung (中文)", ru = "Китайский (中文)", es = "Chino", pt = "Chinês", id = "Bahasa Mandarin", th = "ภาษาจีน (中文)", zh = "简体中文", tr = "Çince", tl = "Chinese" }
	T["Choose HOW to farm inside a field (world mechanics & token pickup). Use Bee Token Priority below to pick WHICH bee tokens to collect."] = { vi = "Chọn CÁCH farm trong bãi (nhặt token, đạp bóng, crosshair...). Dùng mục Bee Token Priority bên dưới để chọn loại token ong ưu tiên.", ru = "Выберите СПОСОБ фарма на поле. Используйте приоритет токенов пчёл ниже для выбора конкретных токенов.", es = "Elige CÓMO farmear dentro del campo. Usa la Prioridad de Tokens de Abeja abajo para elegir cuáles recoger.", pt = "Escolha COMO farmar no campo. Use a Prioridade de Tokens de Abelha abaixo para escolher quais coletar.", id = "Pilih CARA farm di ladang. Gunakan Prioritas Token Lebah di bawah untuk memilih token mana yang diambil.", th = "เลือกวิธีการฟาร์มภายในทุ่ง และใช้ช่องลำดับโทเค็นผึ้งด้านล่างเพื่อเลือกโทเค็นที่ต้องการเก็บ", zh = "选择田内采集交互方式（如踩泡泡/瞄准镜）；在下方“蜜蜂技能令牌优先级”中勾选具体要捡的令牌。", tr = "Tarlada NASIL farm yapılacağını seçin. Hangi arı tokenlerinin toplanacağını aşağıdan seçin.", tl = "Piliin KUNG PAANO mag-farm sa field. Gamitin ang Bee Token Priority sa ibaba para pumili ng tokens." }
	T["Claim Below (Hours)"] = { vi = "Lấy ra khi Dưới (Giờ)", ru = "Забирать ниже (Часы)", es = "Reclamar Debajo de (Horas)", pt = "Resgatar Abaixo de (Horas)", id = "Ambil di Bawah (Jam)", th = "ดึงกลับเมื่อต่ำกว่า (ชั่วโมง)", zh = "花蜜低于该小时数时提取", tr = "Altında Al (Saat)", tl = "I-claim Kapag Mababa sa (Oras)" }
	T["Claim Nectar Now"] = { vi = "Rút Nectar Từ Kho Ngay", ru = "Забрать нектар сейчас", es = "Reclamar Néctar Ahora", pt = "Resgatar Néctar Agora", id = "Ambil Nektar Sekarang", th = "ดึงน้ำหวานทันที", zh = "立即从花蜜罐提取", tr = "Nektarı Şimdi Al", tl = "I-claim ang Nectar Ngayon" }
	T["Claim Ready Badges Now"] = { vi = "Nhận Huy hiệu Đã xong Ngay", ru = "Забрать готовые значки", es = "Reclamar Insignias Ya", pt = "Resgatar Insígnias Agora", id = "Klaim Lencana Siap Sekarang", th = "รับเหรียญตราที่เสร็จทันที", zh = "立即领取所有就绪徽章", tr = "Hazır Rozetleri Şimdi Al", tl = "I-claim ang Badges Ngayon" }
	T["Claims Nectar Pot + Sticker Stack, applies dice/buffs with reserve floors, and farms the boost field."] = { vi = "Nhận Nectar Pot + Sticker Stack, tung xúc xắc/dùng buff có giữ dự phòng rồi farm bãi boost.", ru = "Собирает Nectar Pot + Sticker Stack, применяет кубики/баффы и фармит поле.", es = "Reclama Nectar Pot + Sticker Stack, aplica dados/buffs con reserva y farmea.", pt = "Resgata Nectar Pot + Sticker Stack, aplica dados/buffs com reserva e farma.", id = "Ambil Nectar Pot + Sticker Stack, pakai dadu/buff aman lalu farm ladang boost.", th = "รับน้ำหวาน + เติม Sticker Stack + ใช้ลูกเต๋า/ไอเทมบัฟแบบมีลิมิตกันหมด แล้วฟาร์มทุ่งบูสต์", zh = "联动领取花蜜罐、填充贴纸堆叠、按保留底线开启骰子与药水，随后爆发刷田。", tr = "Nectar Pot + Sticker Stack alır, yedek korumalı zar/güçlendirici basıp tarlayı farmlar.", tl = "Kinukuha ang Nectar Pot + Sticker Stack, naglalagay ng dice/buffs, at nagfa-farm." }
	T["Claims all currently completed badges immediately."] = { vi = "Nhận ngay toàn bộ huy hiệu đã đạt điều kiện.", ru = "Немедленно забирает все завершённые на данный момент значки.", es = "Reclama de inmediato todas las insignias ya completadas.", pt = "Resgata imediatamente todas as insígnias já concluídas.", id = "Langsung mengambil semua lencana yang sudah selesai saat ini.", th = "รับเหรียญตราทั้งหมดที่ทำสำเร็จแล้วในทันที", zh = "立即扫描并领取所有当前已完成的徽章。", tr = "Şu an tamamlanmış tüm rozetleri hemen alır.", tl = "Agad na kini-claim ang lahat ng natapos na badges." }
	T["Clear"] = { vi = "Xóa", ru = "Очистить", es = "Limpiar", pt = "Limpar", id = "Hapus", th = "ล้าง", zh = "清空", tr = "Temizle", tl = "Linisin" }
	T["Clears collected Time Breakdown and Buff Uptime samples in the Live Dashboard profiler."] = { vi = "Xóa mẫu thống kê phân bổ thời gian và thời gian giữ buff trong Dashboard.", ru = "Сбрасывает собранные данные времени и аптайма баффов в профайлере.", es = "Reinicia las estadísticas de tiempo y duración de buffs en el panel.", pt = "Zera as amostras de tempo e duração de buffs no painel ao vivo.", id = "Menghapus sampel rincian waktu dan durasi buff di profiler dasbor.", th = "ล้างข้อมูลสถิติเวลาและระยะเวลาบัฟที่เก็บไว้ในแดชบอร์ด", zh = "清空实时仪表盘中累计的时间分配和 Buff 覆盖率采样数据。", tr = "Canlı Panel profilleyicisindeki süre ve güçlendirme verilerini temizler.", tl = "Nililinis ang nakolektang Time Breakdown at Buff Uptime sa Live Dashboard." }
	T["Click 'Analyze Account (Instant Local AI)' to inspect your hive, gear, materials, and optimal next steps."] = { vi = "Nhấn 'Phân tích Tài khoản (AI Cục bộ)' để quét tổ ong, trang bị, nguyên liệu và gợi ý bước tiếp theo.", ru = "Нажмите 'Анализ аккаунта (Локальный ИИ)' для проверки улья, снаряжения и оптимальных шагов.", es = "Haz clic en 'Analizar Cuenta (IA Local)' para inspeccionar tu colmena, equipo y mejores pasos.", pt = "Clique em 'Analisar Conta (IA Local)' para inspecionar sua colmeia, equipamentos e próximos passos.", id = "Klik 'Analisis Akun (AI Lokal)' untuk memeriksa sarang, gear, material, dan langkah terbaik.", th = "กด 'วิเคราะห์บัญชี (AI ในเครื่อง)' เพื่อดูรังผึ้ง อุปกรณ์ วัสดุ และขั้นตอนถัดไปที่ดีที่สุด", zh = "点击“分析当前账号 (毫秒级本地 AI)”以扫描蜂巢、装备、材料并生成最佳建议。", tr = "Kovan, ekipman ve malzemeleri incelemek için 'Hesabı Analiz Et (Yerel AI)' butonuna tıklayın.", tl = "I-click ang 'Analyze Account' upang suriin ang iyong hive, gamit, at susunod na hakbang." }
	T["Close"] = { vi = "Đóng", ru = "Закрыть", es = "Cerrar", pt = "Fechar", id = "Tutup", th = "ปิด", zh = "关闭", tr = "Kapat", tl = "Isara" }
	T["Closest"] = { vi = "Gần nhất", ru = "Ближайшее", es = "Más Cercano", pt = "Mais Próximo", id = "Terdekat", th = "ใกล้ที่สุด", zh = "距离最近", tr = "En Yakın", tl = "Pinakamalapit" }
	T["Cloud"] = { vi = "Đứng dưới Mây", ru = "Облака", es = "Nubes", pt = "Nuvens", id = "Awan", th = "ก้อนเมฆ", zh = "追踪云朵", tr = "Bulut", tl = "Ulap" }
	T["Coco & Star Tween Speed"] = { vi = "Tốc độ Hứng Dừa & Sao rơi", ru = "Скорость ловли кокосов/звёзд", es = "Velocidad Cocos y Estrellas", pt = "Velocidade Cocos e Estrelas", id = "Kecepatan Tangkap Kelapa/Bintang", th = "ความเร็วรับมะพร้าว & ดาว", zh = "接椰子与接星星飞行速度", tr = "Hindistancevizi ve Yıldız Hızı", tl = "Bilis sa Pag-salo ng Coco/Star" }
	T["Coconut Convert %"] = { vi = "Mức % Túi dùng Dừa xả mật", ru = "Процент для Кокоса", es = "% Bolsa para Coco", pt = "% Bolsa para Coco", id = "% Tas Pakai Kelapa", th = "% กระเป๋าที่ใช้มะพร้าว", zh = "触发椰子瞬时转换背包 %", tr = "Hindistancevizi Dönüştürme %", tl = "Coconut Convert %" }
	T["Cog Farm (R10 Reset)"] = { vi = "Farm Cog (Dừng Vòng 10)", ru = "Фарм шестерёнок (Сброс R10)", es = "Farmear Cogs (R10)", pt = "Farmar Cogs (R10)", id = "Farm Cog (Reset R10)", th = "ฟาร์มเฟือง (รีเซ็ต R10)", zh = "刷齿轮 (10轮重置)", tr = "Çark Farmı (R10 Sıfırla)", tl = "Cog Farm (R10 Reset)" }
	T["Collect Festive Blessing Before Convert"] = { vi = "Nhận Festive Blessing Trước khi Xả túi", ru = "Сбирать Festive Blessing перед сбытом", es = "Recoger Festive Blessing antes", pt = "Coletar Festive Blessing antes", id = "Ambil Festive Blessing Sebelum Konversi", th = "เก็บ Festive Blessing ก่อนกลับรัง", zh = "回巢产蜜前先拾取节日祝福", tr = "Dönüşmeden Festive Blessing Al", tl = "Kolektahin ang Festive Blessing Muna" }
	T["Collect Hidden Stickers Now"] = { vi = "Đi nhặt Sticker Ẩn Ngay", ru = "Собрать скрытые стикеры сейчас", es = "Recoger Stickers Ocultos Ya", pt = "Coletar Adesivos Agora", id = "Ambil Stiker Tersembunyi Sekarang", th = "ออกเก็บสติกเกอร์ซ่อนทันที", zh = "立即扫描并收集隐藏贴纸", tr = "Gizli Çıkartmaları Şimdi Topla", tl = "Kolektahin ang Hidden Stickers Ngayon" }
	T["Collect Mob Drops"] = { vi = "Nhặt Đồ Rơi Từ Quái & Boss", ru = "Собирать дроп с мобов", es = "Recoger Botín de Mobs", pt = "Coletar Drops de Mobs", id = "Ambil Drop Mob", th = "เก็บของดรอปจากมอนสเตอร์", zh = "击杀怪物/首领后自动拾取掉落", tr = "Canavar Ganimetlerini Topla", tl = "Kolektahin ang Mob Drops" }
	T["Collect drops only from selected mobs/bosses (empty = none)."] = { vi = "Chỉ nhặt đồ rơi từ quái/boss đã chọn trong danh sách (trống = không nhặt).", ru = "Собирать дроп только с выбранных мобов/боссов (пусто = не собирать).", es = "Recoge botín solo de los mobs/jefes seleccionados (vacío = ninguno).", pt = "Coleta drops apenas dos mobs/chefes selecionados (vazio = nenhum).", id = "Ambil drop hanya dari mob/bos yang dipilih (kosong = tidak ambil).", th = "เก็บของดรอปเฉพาะจากมอนสเตอร์/บอสที่เลือก (ว่าง = ไม่เก็บ)", zh = "仅拾取勾选列表中怪物或首领的掉落物（留空=不拾取）。", tr = "Yalnızca seçili canavar/boss ganimetlerini toplar (boş = hiçbiri).", tl = "Kinokolekta lang ang drops mula sa napiling mob/boss (walang laman = wala)." }
	T["Color Quest Fields"] = { vi = "Bãi Farm Theo Màu Nhiệm vụ", ru = "Поля для цветных квестов", es = "Campos de Misión por Color", pt = "Campos de Missão por Cor", id = "Ladang Misi Warna", th = "ทุ่งฟาร์มตามสีเควสต์", zh = "三色任务默认花田", tr = "Renk Görevi Tarlaları", tl = "Mga Field sa Color Quest" }
	T["Combat"] = { vi = "Chiến đấu", ru = "Бой", es = "Combate", pt = "Combate", id = "Tempur", th = "ต่อสู้", zh = "战斗", tr = "Savaş", tl = "Labanan" }
	T["Common"] = { vi = "Thường (Common)", ru = "Обычный", es = "Común", pt = "Comum", id = "Umum", th = "ทั่วไป", zh = "常见", tr = "Yaygın", tl = "Karaniwan" }
	T["Common > Mythic"] = { vi = "Common > Mythic (Thường trước)", ru = "Обычный > Мифик", es = "Común > Mítico", pt = "Comum > Mítico", id = "Umum > Mistik", th = "Common > Mythic", zh = "普通 > 神话", tr = "Yaygın > Mitik", tl = "Common > Mythic" }
	T["Config list"] = { vi = "Danh sách cấu hình", ru = "Список конфигов", es = "Lista de perfiles", pt = "Lista de configs", id = "Daftar konfigurasi", th = "รายการตั้งค่า", zh = "配置列表", tr = "Yapılandırma listesi", tl = "Listahan ng config" }
	T["Config loader"] = { vi = "Trình quản lý cấu hình", ru = "Загрузчик конфигов", es = "Gestor de perfiles", pt = "Gestor de configs", id = "Pemuat konfigurasi", th = "ตัวจัดการไฟล์ตั้งค่า", zh = "配置加载器", tr = "Yapılandırma yükleyici", tl = "Tagapag-load ng config" }
	T["Config name"] = { vi = "Tên cấu hình", ru = "Имя конфига", es = "Nombre del perfil", pt = "Nome da config.", id = "Nama konfigurasi", th = "ชื่อไฟล์ตั้งค่า", zh = "配置名称", tr = "Yapılandırma adı", tl = "Pangalan ng config" }
	T["Configuration"] = { vi = "Cấu hình", ru = "Конфигурация", es = "Configuración", pt = "Configuração", id = "Konfigurasi", th = "การกำหนดค่า", zh = "配置管理", tr = "Yapılandırma", tl = "Konpigurasyon" }
	T["Configure Boss / Event"] = { vi = "Chọn Boss / Sự kiện cần Cài", ru = "Настроить Босса / Событие", es = "Configurar Jefe / Evento", pt = "Configurar Chefe / Evento", id = "Atur Bos / Event", th = "เลือกบอส / อีเวนต์ที่จะตั้งค่า", zh = "选择要自定义配装的首领/事件", tr = "Boss / Etkinlik Yapılandır", tl = "I-configure ang Boss / Event" }
	T["Configures BSS native RollTo* settings so the server skips unwanted bees automatically."] = { vi = "Cài đặt cờ RollTo* gốc của BSS để server tự bỏ qua ong không mong muốn cực nhanh.", ru = "Настраивает встроенные флаги RollTo* игры, чтобы сервер сам пропускал ненужных пчёл.", es = "Configura las opciones RollTo* del juego para saltar abejas no deseadas.", pt = "Configura as opções nativas RollTo* para o servidor pular abelhas indesejadas.", id = "Mengatur flag RollTo* bawaan game agar server melewati lebah yang tidak diinginkan.", th = "ตั้งค่า RollTo* ของเกมโดยตรง เพื่อให้เซิร์ฟเวอร์ข้ามผึ้งที่ไม่ต้องการให้อัตโนมัติ", zh = "配置游戏原生 RollTo* 过滤标志，让服务端自动跳过不需要的蜜蜂。", tr = "Sunucunun istenmeyen arıları otomatik atlaması için yerleşik RollTo* ayarlarını yapar.", tl = "Inaayos ang native RollTo* settings ng laro para kusang laktawan ang ibang bee." }
	T["Controls which active field source wins inside FieldFarming."] = { vi = "Quy định nguồn chọn bãi nào được ưu tiên cao hơn khi đang farm.", ru = "Определяет, какой источник поля имеет приоритет при фарме.", es = "Controla qué fuente de campo tiene prioridad en el farmeo.", pt = "Define qual fonte de campo tem prioridade durante o farm.", id = "Mengatur sumber ladang mana yang diprioritaskan saat farming.", th = "กำหนดว่าแหล่งที่มาของทุ่งใดสำคัญที่สุดระหว่างฟาร์ม", zh = "决定在常规刷田模块中，复制豆、增幅、任务或自选花田的优先选择顺序。", tr = "Tarla farmlarken hangi alan kaynağının öncelikli olacağını belirler.", tl = "Kinokontrol kung aling source ng field ang mauuna sa FieldFarming." }
	T["Conversion & Balloons"] = { vi = "Xả túi & Bong bóng", ru = "Конвертация и Шары", es = "Conversión y Globos", pt = "Conversão e Balões", id = "Konversi & Balon", th = "แปลงน้ำผึ้งและลูกโป่ง", zh = "转换蜂蜜与气球", tr = "Dönüştürme ve Balonlar", tl = "Pag-convert at Lobo" }
	T["Convert"] = { vi = "Xả Mật", ru = "Конвертация", es = "Convertir", pt = "Converter", id = "Konversi", th = "แปลงน้ำผึ้ง", zh = "转换蜂蜜", tr = "Dönüştür", tl = "Convert" }
	T["Convert Balloon At Blessing (min)"] = { vi = "Xả Bóng khi Đạt Blessing tối thiểu", ru = "Конверт шара при благосл. (мин)", es = "Convertir Globo con Bendición", pt = "Converter Balão com Bênção", id = "Konversi Balon di Blessing", th = "แปลงลูกโป่งเมื่อถึง Blessing", zh = "气球祝福达到该值时转换", tr = "Bu Kutsamada Balon Dönüştür", tl = "I-convert ang Lobo sa Blessing" }
	T["Convert Only When In Field"] = { vi = "Chỉ Xả nhanh khi Đang đứng trong Bãi", ru = "Конвертировать только в поле", es = "Convertir Solo en el Campo", pt = "Converter Só no Campo", id = "Konversi Hanya di Ladang", th = "ใช้ไอเทมแปลงเฉพาะเวลาอยู่ในทุ่ง", zh = "仅在花田内采集时使用即时转换", tr = "Sadece Tarladayken Dönüştür", tl = "Mag-convert Lang Kapag Nasa Field" }
	T["Convert Rate (%)"] = { vi = "Mức Đầy Túi về Tổ (%)", ru = "Порог конвертации (%)", es = "Porcentaje de Conversión (%)", pt = "Taxa de Conversão (%)", id = "Batas Konversi (%)", th = "เปอร์เซ็นต์กระเป๋าที่กลับรัง (%)", zh = "回巢转换背包阈值 (%)", tr = "Dönüştürme Oranı (%)", tl = "Convert Rate (%)" }
	T["Convert hive balloon when reaching this blessing count."] = { vi = "Về tổ xả Bóng mật ngay khi đạt ngưỡng Balloon Blessing này.", ru = "Конвертировать шар улья при достижении этого числа баффа.", es = "Convierte el globo de la colmena al alcanzar esta cantidad de bendición.", pt = "Converte o balão da colmeia ao atingir esta contagem de bênção.", id = "Konversi balon sarang saat mencapai jumlah blessing ini.", th = "กลับรังไปแปลงลูกโป่งทันทีเมื่อระดับ Blessing ถึงค่านี้", zh = "气球祝福达到指定层数阈值后自动回巢转换蜂巢气球。", tr = "Kutsama sayısı bu değere ulaşınca kovan balonunu dönüştürür.", tl = "Iko-convert ang hive balloon kapag naabot ang blessing na ito." }
	T["Convert honey when backpack reaches this percentage."] = { vi = "Về tổ xả mật ngay khi túi đầy đạt mức phần trăm này.", ru = "Отправляет конвертировать мёд при заполнении рюкзака на этот процент.", es = "Convierte la miel al llegar la mochila a este porcentaje.", pt = "Converte o mel quando a mochila atingir essa porcentagem.", id = "Konversi madu saat kapasitas tas mencapai persentase ini.", th = "กลับรังไปแปลงน้ำผึ้งเมื่อกระเป๋าเต็มถึงเปอร์เซ็นต์ที่กำหนด", zh = "背包花粉达到设定百分比阈值后回巢转换蜂蜜。", tr = "Çanta bu yüzdeye ulaştığında balı dönüştürür.", tl = "Magko-convert ng honey kapag umabot sa porsyentong ito ang bag." }
	T["Copies your grounded account stats + BSSCFG1 code to paste into ChatGPT/Gemini/Claude without an API key."] = { vi = "Sao chép toàn bộ chỉ số acc thật + mã BSSCFG1 để dán hỏi ChatGPT/Gemini/Claude mà không cần API Key.", ru = "Копирует реальные статы аккаунта + код BSSCFG1 для вставки в ChatGPT/Gemini/Claude без API-ключа.", es = "Copia tus estadísticas y código BSSCFG1 para pegarlo en ChatGPT/Gemini/Claude sin clave API.", pt = "Copia seus dados reais + código BSSCFG1 para colar no ChatGPT/Gemini/Claude sem API key.", id = "Salin data statistik akun + kode BSSCFG1 untuk ditempel ke ChatGPT/Gemini/Claude tanpa API key.", th = "คัดลอกข้อมูลบัญชี + โค้ด BSSCFG1 เพื่อนำไปวางถาม ChatGPT/Gemini/Claude โดยไม่ต้องใช้ API Key", zh = "复制真实账号数据与分享码，无需 API 密钥即可直接粘贴到 ChatGPT/Gemini/Claude 提问。", tr = "API anahtarı olmadan ChatGPT/Gemini/Claude'a yapıştırmak için istatistik + BSSCFG1 kodunu kopyalar.", tl = "Kinokopya ang stats at BSSCFG1 code para i-paste sa ChatGPT/Gemini/Claude nang walang API key." }
	T["Copy AI Prompt Snapshot"] = { vi = "Sao chép Prompt Cho ChatGPT/Claude", ru = "Копировать промпт для ИИ", es = "Copiar Prompt para IA", pt = "Copiar Prompt de IA", id = "Salin Prompt Snapshot AI", th = "คัดลอกข้อมูลไปถาม AI ภายนอก", zh = "复制含当前数据的 AI 提示词", tr = "AI İstem Anlık Görüntüsünü Kopyala", tl = "Kopyahin ang AI Prompt Snapshot" }
	T["Copy Settings Code"] = { vi = "Sao chép mã cấu hình", ru = "Копировать код настроек", es = "Copiar Código", pt = "Copiar Código", id = "Salin Kode Pengaturan", th = "คัดลอกโค้ดตั้งค่า", zh = "复制分享码", tr = "Ayar Kodunu Kopyala", tl = "Kopyahin ang Code" }
	T["Create config"] = { vi = "Tạo cấu hình", ru = "Создать конфиг", es = "Crear perfil", pt = "Criar config.", id = "Buat konfigurasi", th = "สร้างไฟล์ตั้งค่า", zh = "创建配置", tr = "Yapılandırma oluştur", tl = "Gumawa ng config" }
	T["Custom Endpoint URL (Optional)"] = { vi = "URL Endpoint Tùy chỉnh (Không bắt buộc)", ru = "Свой URL-адрес API", es = "URL Personalizada (Opcional)", pt = "URL Personalizada (Opcional)", id = "URL Endpoint Kustom (Opsional)", th = "URL Endpoint กำหนดเอง", zh = "自定义接口地址 (可选)", tr = "Özel Uç Nokta URL'si (İsteğe Bağlı)", tl = "Custom Endpoint URL (Opsyonal)" }
	T["Cycle "] = { vi = "Chu kỳ ", ru = "Цикл ", es = "Ciclo ", pt = "Ciclo ", id = "Siklus ", th = "รอบที่ ", zh = "循环 ", tr = "Döngü ", tl = "Cycle " }
	T["Cycle 1 Field"] = { vi = "Chu kỳ 1: Chọn Bãi", ru = "Цикл 1: Поле", es = "Ciclo 1: Campo", pt = "Ciclo 1: Campo", id = "Siklus 1: Ladang", th = "รอบที่ 1: ทุ่ง", zh = "循环 1：目标花田", tr = "Döngü 1: Tarla", tl = "Cycle 1: Field" }
	T["Cycle 1 Planter"] = { vi = "Chu kỳ 1: Chọn Chậu", ru = "Цикл 1: Плантер", es = "Ciclo 1: Maceta", pt = "Ciclo 1: Vaso", id = "Siklus 1: Planter", th = "รอบที่ 1: กระถาง", zh = "循环 1：种植盆", tr = "Döngü 1: Saksı", tl = "Cycle 1: Planter" }
	T["Cycle 2 Field"] = { vi = "Chu kỳ 2: Chọn Bãi", ru = "Цикл 2: Поле", es = "Ciclo 2: Campo", pt = "Ciclo 2: Campo", id = "Siklus 2: Ladang", th = "รอบที่ 2: ทุ่ง", zh = "循环 2：目标花田", tr = "Döngü 2: Tarla", tl = "Cycle 2: Field" }
	T["Cycle 2 Planter"] = { vi = "Chu kỳ 2: Chọn Chậu", ru = "Цикл 2: Плантер", es = "Ciclo 2: Maceta", pt = "Ciclo 2: Vaso", id = "Siklus 2: Planter", th = "รอบที่ 2: กระถาง", zh = "循环 2：种植盆", tr = "Döngü 2: Saksı", tl = "Cycle 2: Planter" }
	T["Cycle 3 Field"] = { vi = "Chu kỳ 3: Chọn Bãi", ru = "Цикл 3: Поле", es = "Ciclo 3: Campo", pt = "Ciclo 3: Campo", id = "Siklus 3: Ladang", th = "รอบที่ 3: ทุ่ง", zh = "循环 3：目标花田", tr = "Döngü 3: Tarla", tl = "Cycle 3: Field" }
	T["Cycle 3 Planter"] = { vi = "Chu kỳ 3: Chọn Chậu", ru = "Цикл 3: Плантер", es = "Ciclo 3: Maceta", pt = "Ciclo 3: Vaso", id = "Siklus 3: Planter", th = "รอบที่ 3: กระถาง", zh = "循环 3：种植盆", tr = "Döngü 3: Saksı", tl = "Cycle 3: Planter" }
	T["Cycle 4 Field"] = { vi = "Chu kỳ 4: Chọn Bãi", ru = "Цикл 4: Поле", es = "Ciclo 4: Campo", pt = "Ciclo 4: Campo", id = "Siklus 4: Ladang", th = "รอบที่ 4: ทุ่ง", zh = "循环 4：目标花田", tr = "Döngü 4: Tarla", tl = "Cycle 4: Field" }
	T["Cycle 4 Planter"] = { vi = "Chu kỳ 4: Chọn Chậu", ru = "Цикл 4: Плантер", es = "Ciclo 4: Maceta", pt = "Ciclo 4: Vaso", id = "Siklus 4: Planter", th = "รอบที่ 4: กระถาง", zh = "循环 4：种植盆", tr = "Döngü 4: Saksı", tl = "Cycle 4: Planter" }
end)(I18N_EXACT) end
do (function(T)
	T["Cycle 5 Field"] = { vi = "Chu kỳ 5: Chọn Bãi", ru = "Цикл 5: Поле", es = "Ciclo 5: Campo", pt = "Ciclo 5: Campo", id = "Siklus 5: Ladang", th = "รอบที่ 5: ทุ่ง", zh = "循环 5：目标花田", tr = "Döngü 5: Tarla", tl = "Cycle 5: Field" }
	T["Cycle 5 Planter"] = { vi = "Chu kỳ 5: Chọn Chậu", ru = "Цикл 5: Плантер", es = "Ciclo 5: Maceta", pt = "Ciclo 5: Vaso", id = "Siklus 5: Planter", th = "รอบที่ 5: กระถาง", zh = "循环 5：种植盆", tr = "Döngü 5: Saksı", tl = "Cycle 5: Planter" }
	T["Cycle Engine Mode"] = { vi = "Chế độ Bộ điều khiển Chu kỳ", ru = "Режим движка циклов", es = "Modo del Motor de Ciclos", pt = "Modo do Motor de Ciclos", id = "Mode Mesin Siklus", th = "โหมดระบบรอบการปลูก", zh = "种植盆自动化调度模式", tr = "Döngü Motoru Modu", tl = "Cycle Engine Mode" }
	T["Cycle Harvest At %"] = { vi = "Thu hoạch Chu kỳ ở Mức %", ru = "Собирать цикл при %", es = "Cosechar Ciclo al %", pt = "Colher Ciclo em %", id = "Panen Siklus di %", th = "เก็บเกี่ยวตามรอบที่ %", zh = "循环种植盆成熟收获阈值 %", tr = "Döngü Hasat Yüzdesi", tl = "Ani ng Cycle sa %" }
	T["Cycles"] = { vi = "Theo Chu kỳ (1-5)", ru = "По циклам (1-5)", es = "Ciclos (1-5)", pt = "Ciclos (1-5)", id = "Siklus (1-5)", th = "ตามรอบ (1-5)", zh = "按循环配置 (1-5)", tr = "Döngüler (1-5)", tl = "Mga Cycle" }
	T["Dapper Bear Shop"] = { vi = "Cửa hàng Dapper Bear", ru = "Магазин Dapper Bear", es = "Tienda de Dapper Bear", pt = "Loja do Dapper Bear", id = "Toko Dapper Bear", th = "ร้านค้า Dapper Bear", zh = "Dapper 熊商店采购", tr = "Dapper Bear Mağazası", tl = "Tindahan ni Dapper Bear" }
	T["Dapper Purchase Priority"] = { vi = "Thứ tự Mua gói Dapper", ru = "Приоритет покупок Dapper", es = "Prioridad Compras Dapper", pt = "Prioridade Compras Dapper", id = "Prioritas Beli Dapper", th = "ลำดับการซื้อแพ็ก Dapper", zh = "Dapper 礼包购买顺序", tr = "Dapper Satın Alma Önceliği", tl = "Prayoridad sa Pagbili ng Dapper" }
	T["Dark"] = { vi = "Tối", ru = "Тёмная", es = "Oscuro", pt = "Escuro", id = "Gelap", th = "มืด", zh = "暗黑模式", tr = "Koyu", tl = "Madilim" }
	T["Darker"] = { vi = "Tối sâu", ru = "Тёмный (Darker)", es = "Más Oscuro", pt = "Mais Escuro", id = "Lebih Gelap", th = "มืดพิเศษ", zh = "深邃暗黑", tr = "Çok Koyu", tl = "Mas Madilim" }
	T["Day Only"] = { vi = "Chỉ Ban ngày", ru = "Только днём", es = "Solo Día", pt = "Apenas Dia", id = "Hanya Siang", th = "กลางวันเท่านั้น", zh = "仅限白天", tr = "Yalnızca Gündüz", tl = "Araw Lang" }
	T["De-escalate"] = { vi = "Hạ tốc xuống Hợp lệ", ru = "Снизить скорость", es = "Reducir velocidad", pt = "Reduzir velocidade", id = "Turunkan Kecepatan", th = "ลดความเร็วลงเป็นปกติ", zh = "降速切回安全模式", tr = "Hızı Düşür", tl = "Bagalan ang Bilis" }
	T["Default"] = { vi = "Mặc định", ru = "По умолчанию", es = "Predeterminado", pt = "Padrão", id = "Default", th = "ค่าเริ่มต้น", zh = "默认", tr = "Varsayılan", tl = "Default" }
	T["Default Mask"] = { vi = "Mặt nạ mặc định", ru = "Маска по умолчанию", es = "Máscara Predeterminada", pt = "Máscara Padrão", id = "Masker Default", th = "หน้ากากเริ่มต้น", zh = "默认面具", tr = "Varsayılan Maske", tl = "Default na Maskara" }
	T["Default Mask (Restore After Convert)"] = { vi = "Mặt nạ Mặc định (Đeo lại sau khi xả)", ru = "Маска по умолчанию", es = "Máscara Predeterminada", pt = "Máscara Padrão", id = "Masker Default", th = "หน้ากากหลัก (ใส่กลับหลังแปลง)", zh = "默认面具 (回巢产蜜后自动穿回)", tr = "Varsayılan Maske (Sonra Geri Tak)", tl = "Default Mask (Ibalik Pagka-convert)" }
	T["Discord User ID"] = { vi = "ID Người dùng Discord", ru = "Discord ID пользователя", es = "ID de Usuario de Discord", pt = "ID de Usuário Discord", id = "ID Pengguna Discord", th = "รหัสผู้ใช้ Discord", zh = "Discord 用户 ID", tr = "Discord Kullanıcı ID", tl = "Discord User ID" }
	T["Discord Webhook"] = { vi = "Thông báo Discord Webhook", ru = "Discord Вебхук", es = "Webhook de Discord", pt = "Webhook do Discord", id = "Webhook Discord", th = "แจ้งเตือน Discord Webhook", zh = "Discord 推送通知", tr = "Discord Webhook", tl = "Discord Webhook" }
	T["Dispensers, Blender, Memory, Shrine, Stickers"] = { vi = "Máy phát Quà, Blender, Lật hình, Đền gió, Sticker", ru = "Раздатчики, Блендер, Память, Святилище", es = "Dispensadores, Licuadora, Memoria, Santuario", pt = "Dispensers, Blender, Memória, Santuário", id = "Dispenser, Blender, Memory, Kuil, Stiker", th = "ตู้แจก เครื่องปั่น จับคู่ ศาลเจ้า สติกเกอร์", zh = "领奖机、搅拌机、翻牌、祭坛与贴纸", tr = "Dağıtıcı, Karıştırıcı, Hafıza, Tapınak, Çıkartma", tl = "Dispenser, Blender, Memory, Shrine, Sticker" }
	T["Dispensers, Clocks & Boosters"] = { vi = "Máy phát Quà, Đồng hồ & Booster", ru = "Раздатчики, Часы и Бустеры", es = "Dispensadores, Reloj y Boosters", pt = "Dispensadores, Relógio e Boosters", id = "Dispenser, Jam & Booster", th = "ตู้แจกของ นาฬิกา และบูสเตอร์", zh = "免费领奖机、财富钟与增幅器", tr = "Dağıtıcılar, Saat ve Güçlendiriciler", tl = "Mga Dispenser, Oras at Booster" }
	T["Displays a compact draggable HUD bar with live task, bag %, Honey/hr, and Pause button."] = { vi = "Hiện thanh Mini HUD nhỏ gọn có thể kéo di chuyển với tác vụ, % túi, Mật/giờ và nút Tạm dừng.", ru = "Показывает компактную перетаскиваемую панель с текущей задачей, рюкзаком, мёдом/ч и кнопкой паузы.", es = "Muestra una barra HUD flotante con tarea, % bolsa, Miel/hr y botón Pausar.", pt = "Exibe uma barra HUD flutuante com tarefa, % mochila, Mel/hr e botão Pausar.", id = "Menampilkan HUD mini yang bisa digeser berisi tugas, % tas, Madu/jam, dan tombol Jeda.", th = "แสดงแถบ Mini HUD ลอยแบบลากได้ พร้อมงานปัจจุบัน % กระเป๋า น้ำผึ้ง/ชม. และปุ่มหยุด", zh = "显示可拖动悬浮迷你状态栏，实时查看任务、背包%、时产蜂蜜及一键暂停按钮。", tr = "Anlık görev, çanta %, Bal/saat ve Duraklat düğmesi içeren taşınabilir mini HUD gösterir.", tl = "Nagpapakita ng maliit at nadadala na HUD na may task, bag %, Honey/hr, at Pause button." }
	T["Done"] = { vi = "Xong", ru = "Готово", es = "Listo", pt = "Pronto", id = "Selesai", th = "เสร็จ", zh = "确定", tr = "Tamam", tl = "Tapos" }
	T["Drop Token Priority"] = { vi = "Ưu tiên nhặt Token rơi", ru = "Приоритет подбора дропа", es = "Prioridad de Drops", pt = "Prioridade de Drops", id = "Prioritas Token Jatuh", th = "ลำดับการเก็บของดรอป", zh = "掉落物拾取优先级", tr = "Düşen Token Önceliği", tl = "Prayoridad ng Drop Token" }
	T["Drop priority for Mobs, Bosses, Sprouts, Puffshrooms, Planters & Events (1st picked = highest; empty = do not collect)."] = { vi = "Thứ tự ưu tiên nhặt đồ rơi từ Quái, Boss, Sprout, Nấm, Chậu cây & Sự kiện (chọn trước = ưu tiên hơn; để trống = không nhặt).", ru = "Приоритет подбора дропа с мобов, боссов, ростков, грибов и плантеров (1-й выбранный = высший; пусто = не собирать).", es = "Prioridad de drops para Mobs, Jefes, Brotes, Macetas y Eventos (1.º elegido = mayor; vacío = no recoger).", pt = "Prioridade de drops para Mobs, Chefes, Brotos, Vasos e Eventos (1.º = maior; vazio = não coletar).", id = "Prioritas drop dari Mob, Bos, Sprout, Planter & Event (pilihan 1 = tertinggi; kosong = abaikan).", th = "ลำดับการเก็บของดรอปจากมอน บอส ต้นอ่อน เห็ด กระถาง และอีเวนต์ (เลือกก่อน = สำคัญกว่า; ว่าง = ไม่เก็บ)", zh = "全局掉落拾取顺序，适用于怪物、首领、豆芽、蘑菇、种植盆与事件（先选优先级更高；留空不捡）。", tr = "Canavar, Boss, Filiz ve Saksı ganimet önceliği (ilk seçilen en yüksek; boş = toplama).", tl = "Prayoridad ng drop para sa Mobs, Bosses, Sprouts, at iba pa (unang pinili = una; walang laman = huwag kunin)." }
	T["Dry-run preview showing which stickers or Tickets would be used next."] = { vi = "Chạy thử để xem trước Sticker hoặc Vé nào sẽ được nạp vào Sticker Stack tiếp theo.", ru = "Предпросмотр без траты: какие стикеры или билеты будут использованы следующими.", es = "Vista previa sin gastar mostrando qué stickers o tickets se usarían después.", pt = "Prévia segura mostrando quais adesivos ou tickets seriam usados a seguir.", id = "Pratinjau aman untuk melihat stiker atau tiket mana yang akan dipakai berikutnya.", th = "ดูตัวอย่างล่วงหน้าแบบไม่ใช้ของจริงว่าสติกเกอร์หรือตั๋วไหนจะถูกใช้ต่อไป", zh = "安全模拟预览：显示下一次贴纸堆叠将会消耗的具体贴纸或门票。", tr = "Sırada hangi çıkartma veya biletlerin kullanılacağını harcamadan önizler.", tl = "Safe preview na nagpapakita kung aling stickers o Tickets ang susunod na gagamitin." }
	T["Dupe > Boost > Quest > Selected"] = { vi = "Dupe > Boost > Nhiệm vụ > Bãi chọn", ru = "Dupe > Буст > Квест > Выбранное", es = "Dupe > Boost > Misión > Elegido", pt = "Dupe > Boost > Missão > Escolhido", id = "Dupe > Boost > Misi > Dipilih", th = "Dupe > บูสต์ > เควสต์ > ที่เลือก", zh = "复制 > 增幅 > 任务 > 自选田", tr = "Dupe > Boost > Görev > Seçili", tl = "Dupe > Boost > Misyon > Napili" }
	T["Duplicates Only (Count >= 2 & Not Rare)"] = { vi = "Chỉ Sticker trùng (>=2 & Không hiếm)", ru = "Только дубликаты (>=2)", es = "Solo Duplicados (>=2)", pt = "Apenas Duplicados (>=2)", id = "Hanya Duplikat (>=2)", th = "เฉพาะสติกเกอร์ซ้ำ (>=2)", zh = "仅消耗非稀有重复贴纸 (>=2)", tr = "Yalnızca Kopyalar (>=2)", tl = "Mga Duplicate Lang (>=2)" }
	T["East"] = { vi = "Đông", ru = "Восток", es = "Este", pt = "Leste", id = "Timur", th = "ออก", zh = "东", tr = "Doğu", tl = "Silangan" }
	T["Economy & Planters"] = { vi = "Kinh tế & Chậu cây", ru = "Экономика и Плантеры", es = "Economía y Macetas", pt = "Economia e Vasos", id = "Ekonomi & Planter", th = "รายได้และกระถาง", zh = "收益与种植盆", tr = "Ekonomi ve Saksılar", tl = "Ekonomiya at Planter" }
	T["Empty = default order; select Whirligig / Micro-Converter / Ticket Converters."] = { vi = "Để trống = dùng thứ tự mặc định; hoặc chọn Whirligig / Micro-Converter / Ticket Converter.", ru = "Пусто = стандартный порядок; выберите Whirligig / Micro-Converter / Конвертеры.", es = "Vacío = orden predeterminado; elige Whirligig / Micro-Convertidor / Convertidores.", pt = "Vazio = ordem padrão; escolha Whirligig / Micro-Conversor / Conversores.", id = "Kosong = urutan default; pilih Whirligig / Micro-Converter / Konverter Tiket.", th = "ว่าง = ตามลำดับปกติ หรือเลือก Whirligig / Micro-Converter / Ticket Converter", zh = "留空按默认顺序使用；可自定义指定微风铃、微型转换器等道具。", tr = "Boş = varsayılan sıra; Whirligig / Micro-Converter / Bilet Dönüştürücü seçin.", tl = "Walang laman = default na ayos; pumili ng Whirligig / Micro-Converter / Ticket Converters." }
	T["Enable Alt Party Sync"] = { vi = "Bật Đồng bộ Alt Party", ru = "Включить синхронизацию", es = "Activar Sync Multi-Cuenta", pt = "Ativar Sync Multi-Contas", id = "Aktifkan Sync Alt Party", th = "เปิดใช้งานซิงค์ทีมหลายไอดี", zh = "启用多开组队同步", tr = "Alt Takım Senkronunu Aç", tl = "I-on ang Alt Party Sync" }
	T["Enable Server Hop"] = { vi = "Cho phép Đổi Server", ru = "Разрешить смену сервера", es = "Permitir Cambio de Servidor", pt = "Permitir Troca de Servidor", id = "Aktifkan Pindah Server", th = "อนุญาตการย้ายเซิร์ฟเวอร์", zh = "允许自动更换服务器", tr = "Sunucu Değişime İzin Ver", tl = "I-enable ang Server Hop" }
	T["Enable Session Kick Timer"] = { vi = "Bật Hẹn giờ Tự Thoát Game", ru = "Таймер выхода из сессии", es = "Temporizador de Desconexión", pt = "Timer para Desconectar", id = "Timer Keluar Otomatis", th = "ตั้งเวลาปิดเกมอัตโนมัติ", zh = "启用定时自动退服防挂机", tr = "Oturum Çıkış Zamanlayıcı", tl = "I-enable ang Session Kick Timer" }
	T["Endgame Field & SSA Mechanics"] = { vi = "Cơ chế Endgame & Sao SSA", ru = "Механики эндгейма и SSA", es = "Mecánicas Endgame y SSA", pt = "Mecânicas Endgame e SSA", id = "Mekanik Endgame & SSA", th = "ระบบ Endgame และ SSA", zh = "毕业花田技巧与终极星阵", tr = "Endgame Tarla ve SSA Mekanikleri", tl = "Endgame Field at SSA" }
	T["Endgame Pack B: Sticker Stack, Nectar Pot, Star Saw & Smart Hive"] = { vi = "Gói B: Sticker Stack, Nectar Pot, Star Saw & Tổ Thông minh", ru = "Пакет B: Стек стикеров, Горшок нектара, Пила и Умный улей", es = "Paquete B: Sticker Stack, Tarro de Néctar, Sierra y Colmena", pt = "Pacote B: Sticker Stack, Pote de Néctar, Serra e Colmeia", id = "Paket B: Sticker Stack, Nectar Pot, Star Saw & Sarang Pintar", th = "แพ็ก B: Sticker Stack, Nectar Pot, Star Saw และรังอัจฉริยะ", zh = "终局 B 包：贴纸堆叠、花蜜罐、星锯与智能洗蜂升级", tr = "Paket B: Çıkartma Yığını, Nektar Küpü, Yıldız Testere", tl = "Pack B: Sticker Stack, Nectar Pot, Star Saw at Smart Hive" }
	T["Endgame Pack C: Session Profiler, AI Advisor v2 & Adaptive Stealth"] = { vi = "Gói C: Phân tích Phiên, Cố vấn AI v2 & Ẩn danh Thích ứng", ru = "Пакет C: Профайлер, ИИ-Советник v2 и Адаптивный стелс", es = "Paquete C: Perfilador, Asesor IA v2 y Sigilo Adaptativo", pt = "Pacote C: Perfilador, Consultor IA v2 e Furtividade", id = "Paket C: Profiler Sesi, Penasihat AI v2 & Stealth Adaptif", th = "แพ็ก C: ตัววิเคราะห์เซสชัน, AI v2 และพรางตัวอัตโนมัติ", zh = "终局 C 包：会话性能分析、AI 顾问 v2 与自适应隐身", tr = "Paket C: Oturum Profili, AI v2 ve Uyarlanabilir Gizlilik", tl = "Pack C: Session Profiler, AI Advisor v2 at Stealth" }
	T["Endgame Pack D: Beequip Presets, Retro Challenge, Alt Sync & Mini HUD"] = { vi = "Gói D: Bộ Beequip, Retro Challenge, Đồng bộ Alt & Mini HUD", ru = "Пакет D: Пресеты Биквипов, Retro, Alt Sync и Mini HUD", es = "Paquete D: Beequips, Retro, Sync Multi-Cuenta y Mini HUD", pt = "Pacote D: Beequips, Retro, Sync Alt e Mini HUD", id = "Paket D: Preset Beequip, Retro, Sync Alt & Mini HUD", th = "แพ็ก D: พรีเซ็ต Beequip, Retro, ซิงค์ Alt และ Mini HUD", zh = "终局 D 包：蜜蜂装备预设、复古挑战、多开同步与迷你悬浮窗", tr = "Paket D: Beequip Setleri, Retro, Alt Senkronu ve Mini HUD", tl = "Pack D: Beequip Presets, Retro, Alt Sync at Mini HUD" }
	T["English"] = { vi = "English", ru = "English", es = "English", pt = "English", id = "English", th = "English", zh = "English", tr = "English", tl = "English" }
	T["Enter a number"] = { vi = "Nhập một số", ru = "Введите число", es = "Ingresa un número", pt = "Digite um número", id = "Masukkan angka", th = "กรอกตัวเลข", zh = "请输入数字", tr = "Bir sayı girin", tl = "Maglagay ng numero" }
	T["Enters Ant Challenge and survives full timer without dying."] = { vi = "Vào đấu trường Kiến (Ant Challenge) và sống sót hết giờ không để bị chết.", ru = "Заходит в Испытание муравьёв и выживает до конца таймера без смертей.", es = "Entra al Desafío de Hormigas y sobrevive todo el tiempo sin morir.", pt = "Entra no Desafio das Formigas e sobrevive todo o tempo sem morrer.", id = "Masuk ke Ant Challenge dan bertahan hidup hingga waktu habis tanpa mati.", th = "เข้าเล่นชาเลนจ์มด (Ant Challenge) และเอาชีวิตรอดจนจบเวลาโดยไม่ตาย", zh = "自动进入蚂蚁挑战场并走位躲避伤害直至计时结束。", tr = "Karınca Mücadelesine girer ve ölmeden süreyi tamamlar.", tl = "Pumapasok sa Ant Challenge at nakaka-survive hanggang matapos ang oras." }
	T["Epic"] = { vi = "Sử thi (Epic)", ru = "Эпический", es = "Épico", pt = "Épico", id = "Epik", th = "เอพิค", zh = "史诗", tr = "Destansı", tl = "Epic" }
	T["Epic+"] = { vi = "Sử thi trở lên (Epic+)", ru = "Эпик+", es = "Épico+", pt = "Épico+", id = "Epik+", th = "เอพิคขึ้นไป", zh = "史诗及以上", tr = "Destansı+", tl = "Epic+" }
	T["Equip Strange Goggles Before Digital Bee Init"] = { vi = "Đeo Kính Strange Goggles trước khi Init Digital Bee", ru = "Надеть Strange Goggles перед Digital Bee", es = "Equipar Gafas Extrañas antes", pt = "Equipar Óculos antes Digital Bee", id = "Pakai Kacamata Sebelum Init Digital Bee", th = "ใส่แว่นประหลาดก่อนเริ่มเควสต์ Digital Bee", zh = "初始化数码蜂前自动佩戴奇异护目镜", tr = "Digital Bee Öncesi Strange Goggles Tak", tl = "Isuot ang Strange Goggles Bago Init" }
	T["Exports your farm, quest, combat, and priority settings to clipboard (excludes Webhook & Discord ID)."] = { vi = "Xuất toàn bộ cài đặt farm, nhiệm vụ, chiến đấu & ưu tiên vào bộ nhớ tạm (không gồm Webhook & Discord ID).", ru = "Копирует настройки фарма, квестов, боя и приоритетов в буфер (без Вебхука и Discord ID).", es = "Exporta tus ajustes de farm, misiones y prioridad al portapapeles (sin Webhook ni ID).", pt = "Exporta suas configs de farm, missões e prioridade para a área de transferência.", id = "Ekspor pengaturan farm, misi, tempur & prioritas ke clipboard (tanpa Webhook/ID).", th = "ส่งออกการตั้งค่าฟาร์ม เควสต์ ต่อสู้ และลำดับงานไปยังคลิปบอร์ด (ไม่รวม Webhook/ID)", zh = "导出采集、任务、战斗及优先级配置到剪贴板（自动剔除私人 Webhook 和密钥）。", tr = "Farm, görev, savaş ve öncelik ayarlarını panoya kopyalar (Webhook ve ID hariç).", tl = "Ine-export ang settings sa clipboard (hindi kasama ang Webhook at Discord ID)." }
	T["Face Balloons During Tidal Surge"] = { vi = "Hướng mặt về Bong bóng khi Tidal Surge", ru = "Смотреть на шары при Tidal Surge", es = "Mirar Globos en Tidal Surge", pt = "Olhar Balões no Tidal Surge", id = "Hadap Balon saat Tidal Surge", th = "หันเข้าหาลูกโป่งตอน Tidal Surge", zh = "潮汐涌动时面向气球", tr = "Tidal Surge'da Balonlara Dön", tl = "Humarap sa Lobo sa Tidal Surge" }
	T["Face Blooms"] = { vi = "Hướng mặt về Hoa nở (Blooms)", ru = "Смотреть на Цветки (Blooms)", es = "Mirar Flores (Blooms)", pt = "Olhar Flores (Blooms)", id = "Hadap Bunga (Blooms)", th = "หันหน้าเข้าหาดอกไม้ (Blooms)", zh = "面向绽放花朵 (Blooms)", tr = "Çiçeklere (Blooms) Dön", tl = "Humarap sa Blooms" }
	T["Face Direction"] = { vi = "Hướng quay Mặt", ru = "Направление взгляда", es = "Dirección de Mirada", pt = "Direção do Olhar", id = "Arah Menghadap", th = "ทิศทางการหันหน้า", zh = "面朝固定方向", tr = "Bakış Yönü", tl = "Direksyon ng Mukha" }
	T["Face Golden Balloons During Tidal Surge"] = { vi = "Hướng mặt về Bong bóng Vàng khi Tidal Surge", ru = "Смотреть на золотые шары при Tidal Surge", es = "Mirar Globos Dorados en Tidal Surge", pt = "Olhar Balões Dourados no Tidal Surge", id = "Hadap Balon Emas saat Tidal Surge", th = "หันหาลูกโป่งทองตอน Tidal Surge", zh = "潮汐涌动时面向金色气球", tr = "Tidal Surge'da Altın Balonlara Dön", tl = "Humarap sa Golden Balloon sa Tidal Surge" }
	T["Face Golden Bubbles"] = { vi = "Hướng mặt về Bong bóng Vàng", ru = "Смотреть на Золотые пузыри", es = "Mirar Burbujas Doradas", pt = "Olhar Bolhas Douradas", id = "Hadap Gelembung Emas", th = "หันหน้าเข้าหาฟองสีทอง", zh = "面向金色泡泡", tr = "Altın Baloncuklara Dön", tl = "Humarap sa Golden Bubbles" }
	T["Face Method"] = { vi = "Cách quay Mặt", ru = "Способ поворота", es = "Método de Giro", pt = "Método de Rotação", id = "Metode Menghadap", th = "วิธีหันตัวละคร", zh = "角色转向方式", tr = "Yönlendirme Yöntemi", tl = "Paraan ng Pagharap" }
	T["Face With Bubble"] = { vi = "Quay mặt theo Bong bóng", ru = "Смотреть на пузыри", es = "Mirar a Burbujas", pt = "Olhar p/ Bolhas", id = "Hadap Gelembung", th = "หันหน้าเข้าฟองสบู่", zh = "气泡位置自动朝向", tr = "Baloncuklara Bak", tl = "Humarap sa Bubble" }
	T["Face With Fire"] = { vi = "Quay mặt theo Ngọn lửa", ru = "Смотреть на огонь", es = "Mirar al Fuego", pt = "Olhar p/ Fogo", id = "Hadap Api", th = "หันหน้าเข้ากองไฟ", zh = "火焰位置自动朝向", tr = "Ateşe Bak", tl = "Humarap sa Apoy" }
	T["Farm"] = { vi = "Farm", ru = "Фарм", es = "Farm", pt = "Farm", id = "Farm", th = "ฟาร์ม", zh = "采集配置", tr = "Farm", tl = "Farm" }
	T["Farm Blooms"] = { vi = "Farm Hoa nở (Blooms)", ru = "Фармить Цветки (Blooms)", es = "Farmear Flores (Blooms)", pt = "Farmar Flores (Blooms)", id = "Farm Bunga (Blooms)", th = "ฟาร์มดอกไม้ (Blooms)", zh = "采集绽放花朵 (Blooms)", tr = "Çiçekleri (Blooms) Farmla", tl = "I-farm ang Blooms" }
	T["Farm Combo Coconuts"] = { vi = "Nhặt Combo Dừa (Coconut)", ru = "Фармить комбо-кокосы", es = "Farmear Cocos Combo", pt = "Farmar Cocos Combo", id = "Farm Kelapa Kombo", th = "เก็บคอมโบมะพร้าว", zh = "收集连击椰子", tr = "Kombo Hindistancevizi Topla", tl = "I-farm ang Combo Coconuts" }
	T["Farm Guiding Star"] = { vi = "Farm Sao Dẫn Đường (Guiding Star)", ru = "Фармить Путеводную Звезду", es = "Farmear Guiding Star", pt = "Farmar Guiding Star", id = "Farm Guiding Star", th = "ฟาร์มดาวนำทาง (Guiding Star)", zh = "追随引导之星 (Guiding Star)", tr = "Guiding Star Farmla", tl = "I-farm ang Guiding Star" }
	T["Farm Petals (Petal Wand / Shuriken)"] = { vi = "Nhặt Cánh hoa (Petal Wand / Shuriken)", ru = "Фармить лепестки (Petal)", es = "Farmear Pétalos (Petal)", pt = "Farmar Pétalas (Petal)", id = "Farm Kelopak (Petal)", th = "เก็บกลีบดอกไม้ (Petal)", zh = "采集花瓣飞镖与花瓣", tr = "Taçyaprak Topla (Petal)", tl = "I-farm ang Petals" }
	T["Farm Snowflake Around The Map"] = { vi = "Nhặt Bông tuyết Khắp bản đồ", ru = "Сбирать снежинки по карте", es = "Farmear Copos por el Mapa", pt = "Farmar Flocos pelo Mapa", id = "Kumpulkan Salju di Map", th = "เก็บเกล็ดหิมะทั่วแมป", zh = "全图游走收集雪花", tr = "Haritada Kar Tanesi Topla", tl = "I-farm ang Snowflake sa Buong Map" }
	T["Farming"] = { vi = "Cày mật", ru = "Фарм", es = "Farmeo", pt = "Farm", id = "Farming", th = "ฟาร์ม", zh = "采集", tr = "Farm", tl = "Pag-farm" }
	T["Farms each selected field in equal time windows and measures actual Honey/hr."] = { vi = "Farm thử lần lượt từng bãi trong khoảng thời gian bằng nhau để đo Mật/giờ thực tế.", ru = "Фармит каждое выбранное поле равное время и замеряет реальный Мёд/час.", es = "Farmea cada campo elegido en ventanas iguales y mide la Miel/hr real.", pt = "Farma cada campo selecionado por tempos iguais e mede o Mel/hr real.", id = "Farm tiap ladang terpilih dalam waktu yang sama untuk mengukur Madu/jam asli.", th = "ทดลองฟาร์มแต่ละทุ่งที่เลือกด้วยเวลาเท่ากันเพื่อวัดอัตรา Honey/hr จริง", zh = "按相同时间窗口轮流测试所选花田，并统计真实每小时产蜜效率。", tr = "Seçili her tarlayı eşit sürede farmlar ve gerçek Bal/saat oranını ölçer.", tl = "Nagfa-farm sa bawat napiling field sa pantay na oras para sukatin ang Honey/hr." }
	T["Feed"] = { vi = "Cho Ong ăn", ru = "Кормёжка", es = "Alimentar", pt = "Alimentar", id = "Beri Makan", th = "ให้อาหาร", zh = "喂食蜜蜂", tr = "Besleme", tl = "Pagpapakain" }
	T["Feed Amount"] = { vi = "Số lượng Cho ăn", ru = "Количество корма", es = "Cantidad a Dar", pt = "Quantidade de Comida", id = "Jumlah Makanan", th = "จำนวนอาหารที่ให้", zh = "单次喂食数量", tr = "Besleme Miktarı", tl = "Dami ng Ipakakain" }
	T["Feed Item"] = { vi = "Loại Thức ăn / Trái cây", ru = "Предмет для кормления", es = "Alimento / Fruta", pt = "Item de Alimentação", id = "Item Makanan", th = "ชนิดอาหารที่ให้", zh = "喂食道具类型", tr = "Besleme Öğesi", tl = "Ipapakain na Item" }
	T["Feed Selected Cell"] = { vi = "Cho Ô Đã chọn Ăn Ngay", ru = "Покормить выбранную ячейку", es = "Alimentar Celda Ahora", pt = "Alimentar Célula Agora", id = "Beri Makan Sel Sekarang", th = "ให้อาหารช่องที่เลือกทันที", zh = "立即喂食选定蜂巢格子", tr = "Seçili Hücreyi Şimdi Besle", tl = "Pakainin ang Cell Ngayon" }
	T["Feeds the selected hive cell (X, Y) using the chosen item & amount."] = { vi = "Cho ong tại ô (X, Y) ăn loại vật phẩm & số lượng đã chọn.", ru = "Кормит выбранную ячейку улья (X, Y) указанным предметом и количеством.", es = "Alimenta la celda seleccionada (X, Y) con el objeto y cantidad elegidos.", pt = "Alimenta a célula selecionada (X, Y) com o item e quantidade escolhidos.", id = "Memberi makan sel sarang (X, Y) dengan item & jumlah yang dipilih.", th = "ให้อาหารผึ้งในช่อง (X, Y) ด้วยไอเทมและจำนวนที่เลือกไว้", zh = "向指定坐标 (X, Y) 的蜂巢格子喂食选定数量的道具。", tr = "Seçili kovan hücresini (X, Y) seçilen öğe ve miktarla besler.", tl = "Pinapakain ang napiling cell (X, Y) gamit ang napiling item at dami." }
	T["Field & Method Setup"] = { vi = "Cài đặt Bãi & Cách Farm", ru = "Поле и Метод фарма", es = "Campo y Método", pt = "Campo e Método", id = "Pengaturan Ladang", th = "ตั้งค่าทุ่งและวิธีฟาร์ม", zh = "花田与采集方式", tr = "Tarla ve Farm Yöntemi", tl = "Field at Paraan" }
	T["Field Actions"] = { vi = "Tương tác Bãi/Đồ chơi", ru = "Действия/Игрушки", es = "Acciones de Campo", pt = "Ações de Campo", id = "Aksi Ladang", th = "ใช้งานในทุ่ง", zh = "田地交互/玩具", tr = "Tarla Eylemleri", tl = "Aksyon sa Field" }
	T["Field Boosts & Sprouts"] = { vi = "Bãi Có Boost & Trồng Chồi (Sprout)", ru = "Бусты полей и Ростки", es = "Boosts de Campo y Brotes", pt = "Boosts de Campo e Brotos", id = "Boost Ladang & Sprout", th = "ฟาร์มบัฟทุ่ง & สปราวด์", zh = "花田增益联动与豆芽", tr = "Tarla Güçlendirme ve Filizler", tl = "Field Boost at Sprouts" }
	T["Field Bosses & Events"] = { vi = "Boss Bãi & Sự kiện", ru = "Полевые Боссы и События", es = "Jefes de Campo y Eventos", pt = "Chefes de Campo e Eventos", id = "Bos Ladang & Event", th = "บอสประจำฟิลด์และอีเวนต์", zh = "地图首领与世界事件", tr = "Tarla Bossları ve Etkinlikler", tl = "Mga Field Boss at Event" }
	T["Field Pattern"] = { vi = "Mẫu di chuyển trong Bãi", ru = "Паттерн движения на поле", es = "Patrón de Campo", pt = "Padrão no Campo", id = "Pola Gerak Ladang", th = "รูปแบบการเดินในทุ่ง", zh = "花田走位模式", tr = "Tarla Hareket Deseni", tl = "Pattern sa Field" }
	T["Field Priority Mode"] = { vi = "Thứ tự ưu tiên chọn Bãi", ru = "Приоритет выбора поля", es = "Prioridad de Campo", pt = "Prioridade de Campo", id = "Mode Prioritas Ladang", th = "ลำดับการเลือกทุ่งฟาร์ม", zh = "花田选择优先级", tr = "Tarla Öncelik Modu", tl = "Paraan ng Prayoridad ng Field" }
	T["Field Rotation Interval (min)"] = { vi = "Thời gian đổi bãi (phút)", ru = "Интервал смены поля (мин)", es = "Intervalo de Rotación (min)", pt = "Intervalo de Rotação (min)", id = "Interval Rotasi (menit)", th = "เวลาสลับทุ่ง (นาที)", zh = "花田轮换间隔 (分钟)", tr = "Tarla Değişim Süresi (dk)", tl = "Oras ng Pagpalit (min)" }
end)(I18N_EXACT) end
do (function(T)
	T["Field Selection Priority"] = { vi = "Thứ tự Ưu tiên Chọn Bãi", ru = "Приоритет выбора поля", es = "Prioridad Selección de Campo", pt = "Prioridade de Seleção de Campo", id = "Prioritas Pemilihan Ladang", th = "ลำดับความสำคัญในการเลือกทุ่ง", zh = "花田来源优先顺序", tr = "Tarla Seçim Önceliği", tl = "Prayoridad sa Pagpili ng Field" }
	T["Fields To Benchmark"] = { vi = "Chọn Các bãi Cần đo tốc độ", ru = "Поля для бенчмарка", es = "Campos para Benchmark", pt = "Campos para Testar", id = "Ladang yang Diuji", th = "เลือกทุ่งสำหรับทดสอบ", zh = "参与基准测试的花田", tr = "Karşılaştırılacak Tarlalar", tl = "Mga Field na I-benchmark" }
	T["File IPC (Same PC)"] = { vi = "File IPC (Chung 1 máy)", ru = "Файл IPC (Один ПК)", es = "Archivo IPC (Mismo PC)", pt = "Arquivo IPC (Mesmo PC)", id = "File IPC (1 PC)", th = "ไฟล์ IPC (เครื่องเดียวกัน)", zh = "本地文件通信 (同机多开)", tr = "Dosya IPC (Aynı PC)", tl = "File IPC (Isang PC)" }
	T["Filipino"] = { vi = "Tiếng Philippines", ru = "Филиппинский", es = "Filipino", pt = "Filipino", id = "Filipino", th = "ฟิลิปปินส์", zh = "菲律宾语 (Filipino)", tr = "Filipince", tl = "Filipino" }
	T["Fires PromoCodeEvent for all unredeemed Bee Swarm Simulator promo codes."] = { vi = "Gửi yêu cầu PromoCodeEvent để nhận toàn bộ giftcode BSS chưa nhập.", ru = "Отправляет PromoCodeEvent для всех неактивированных промокодов игры.", es = "Canjea mediante PromoCodeEvent todos los códigos pendientes de BSS.", pt = "Resgata via PromoCodeEvent todos os códigos promocionais ainda não usados.", id = "Mengaktifkan semua kode promo Bee Swarm Simulator yang belum ditukar.", th = "ส่งคำสั่ง PromoCodeEvent เพื่อรับโค้ดของขวัญ BSS ที่ยังไม่เคยใช้ทั้งหมด", zh = "通过官方接口一键兑换所有尚未领取的游戏有效兑换码。", tr = "Kullanılmamış tüm Bee Swarm Simulator promosyon kodlarını kullanır.", tl = "Ginagamit ang PromoCodeEvent para i-redeem ang lahat ng di pa nagagamit na code." }
	T["Follow Player"] = { vi = "Đi theo Người chơi", ru = "Следовать за игроком", es = "Seguir Jugador", pt = "Seguir Jogador", id = "Ikuti Pemain", th = "เดินตามผู้เล่นอื่น", zh = "跟随指定玩家", tr = "Oyuncuyu Takip Et", tl = "Sundan ang Manlalaro" }
	T["For Precise Token smart mode: stay on crosshair for instant convert once capacity reaches %."] = { vi = "Khi dùng tâm ngắm Precise thông minh: đứng yên trong tâm để xả mật khi túi đạt ngưỡng %.", ru = "Для умного прицела Precise: стоять на метке для мгнов. конверта от указанного %.", es = "Modo inteligente Precise: quédate en la mira para convertir rápido al llegar al %.", pt = "Modo inteligente Precise: fique na mira para converter instantâneo ao atingir %.", id = "Untuk mode Precise pintar: tetap di kekeran untuk konversi instan saat tas mencapai %.", th = "สำหรับโหมด Precise อัจฉริยะ: ยืนค้างบนเป้าเพื่อแปลงน้ำผึ้งเมื่อกระเป๋าถึง %", zh = "开启智能精准模式后：背包花粉达到该百分比时停留在标靶上触发瞬时产蜜。", tr = "Akıllı Precise modu için: kapasite % değerine ulaşınca nişangahta kalarak dönüştürür.", tl = "Para sa smart Precise mode: manatili sa crosshair para mag-convert sa nasabing %." }
	T["Free"] = { vi = "Miễn phí (Free)", ru = "Бесплатно", es = "Gratis", pt = "Grátis", id = "Gratis", th = "ฟรี", zh = "免费触发", tr = "Ücretsiz", tl = "Libre" }
	T["Fruit"] = { vi = "Nhặt Trái cây", ru = "Фрукты", es = "Frutas", pt = "Frutas", id = "Buah", th = "ผลไม้", zh = "水果", tr = "Meyve", tl = "Prutas" }
	T["Full 10-Language GUI Localization Overhaul"] = { vi = "Nâng cấp Dịch Hoàn chỉnh Giao diện 10 Ngôn ngữ", ru = "Полная локализация GUI на 10 языков", es = "Localización Completa de GUI (10 Idiomas)", pt = "Localização Completa de GUI (10 Idiomas)", id = "Pembaruan Lokalisasi Penuh 10 Bahasa", th = "อัปเกรดระบบแปลภาษาเมนูครบ 10 ภาษา", zh = "全界面 10 国语言完整本地化升级", tr = "Tam 10 Dilli Arayüz Yerelleştirmesi", tl = "Kumpletong 10-Wikang Lokalisasyon ng GUI" }
	T["Fuzzy Alt"] = { vi = "Alt Lông (Fuzzy)", ru = "Твинк Fuzzy", es = "Alt Fuzzy", pt = "Alt Fuzzy", id = "Alt Fuzzy", th = "ไอดีรอง Fuzzy", zh = "小号 (绒毛辅助)", tr = "Fuzzy Alt", tl = "Fuzzy Alt" }
	T["Fuzzy Bomb"] = { vi = "Bom Lông (Fuzzy)", ru = "Пушистая бомба", es = "Bomba Peluda", pt = "Bomba Peluda", id = "Bom Fuzzy", th = "ระเบิดขนฟู", zh = "绒毛炸弹", tr = "Fuzzy Bombası", tl = "Fuzzy Bomb" }
	T["GUI Language"] = { vi = "Ngôn ngữ Giao diện", ru = "Язык интерфейса", es = "Idioma de la Interfaz", pt = "Idioma da Interface", id = "Bahasa Antarmuka", th = "ภาษาของเมนู", zh = "界面语言", tr = "Arayüz Dili", tl = "Wika ng GUI" }
	T["Gather Interrupt Whitelist"] = { vi = "Nhóm Được phép Ngắt Farm", ru = "Разрешённые прерывания", es = "Lista Blanca de Interrupción", pt = "Lista Branca de Interrupção", id = "Whitelist Interupsi Farm", th = "งานที่อนุญาตให้แทรกขณะฟาร์ม", zh = "允许打断采集的任务分组", tr = "Toplama Kesintisi Beyaz Listesi", tl = "Gather Interrupt Whitelist" }
	T["Gear Upgrade Preset"] = { vi = "Bộ Cài đặt Nâng cấp Đồ", ru = "Пресет улучшений снаряж.", es = "Perfil de Mejoras", pt = "Perfil de Melhorias", id = "Preset Upgrade Gear", th = "พรีเซ็ตซื้ออัปเกรดอุปกรณ์", zh = "装备自动升级预设方案", tr = "Ekipman Yükseltme Seti", tl = "Preset sa Pag-upgrade ng Gamit" }
	T["Gear Upgrades"] = { vi = "Nâng cấp Trang bị", ru = "Улучшение снаряж.", es = "Mejoras de Equipo", pt = "Melhorias de Equip.", id = "Upgrade Perlengkapan", th = "อัปเกรดอุปกรณ์", zh = "装备升级", tr = "Ekipman Yükseltme", tl = "Pag-upgrade ng Gamit" }
	T["Global Loot & Rare Drops"] = { vi = "Nhặt đồ & Vật phẩm hiếm", ru = "Дроп и Редкие предметы", es = "Botín Global y Raros", pt = "Loot Global e Raros", id = "Loot Global & Langka", th = "ของดรอปและของหายาก", zh = "全局掉落与稀有道具", tr = "Global Ganimet ve Nadir", tl = "Global Loot at Bihira" }
	T["Global Strategy & Priority"] = { vi = "Chiến lược & Ưu tiên chung", ru = "Общая стратегия", es = "Estrategia Global", pt = "Estratégia Global", id = "Strategi & Prioritas", th = "กลยุทธ์และลำดับสำคัญ", zh = "全局策略与优先级", tr = "Genel Strateji ve Öncelik", tl = "Global na Estratehiya" }
	T["Goo"] = { vi = "Phủ Kẹo Goo", ru = "Жвачка (Goo)", es = "Goo", pt = "Goo", id = "Goo", th = "กัมมี่ (Goo)", zh = "黏胶 (Goo)", tr = "Goo", tl = "Goo" }
	T["Green"] = { vi = "Xanh lá", ru = "Зелёный", es = "Verde", pt = "Verde", id = "Hijau", th = "สีเขียว", zh = "绿", tr = "Yeşil", tl = "Berde" }
	T["Guiding Alt"] = { vi = "Alt Sao dẫn (Guiding)", ru = "Твинк Guiding", es = "Alt Guiding", pt = "Alt Guiding", id = "Alt Guiding", th = "ไอดีรอง Guiding", zh = "小号 (引导之星)", tr = "Guiding Alt", tl = "Guiding Alt" }
	T["Guiding Star Allowed Fields"] = { vi = "Bãi Guiding Star Cho phép", ru = "Поля для Guiding Star", es = "Campos Guiding Star", pt = "Campos Guiding Star", id = "Ladang Guiding Star", th = "ทุ่งสำหรับ Guiding Star", zh = "允许响应引导之星的花田", tr = "Guiding Star İzinli Tarlalar", tl = "Pinapayagang Guiding Star Fields" }
	T["Harvest Planter At %"] = { vi = "Thu hoạch Chậu ở Mức %", ru = "Собирать плантер на %", es = "Cosechar Maceta al %", pt = "Colher Vaso em %", id = "Panen Planter di %", th = "เก็บเกี่ยวกระถางเมื่อโตถึง %", zh = "种植盆成熟收获百分比", tr = "Saksı Hasat Yüzdesi", tl = "Anihin ang Planter sa %" }
	T["Helper: Auto Plant Magic Bean / Jelly Beans"] = { vi = "Phụ tá: Tự thả Đậu / Kẹo Đậu", ru = "Помощник: Бобы и Конфеты", es = "Ayudante: Plantar Frijoles", pt = "Ajudante: Plantar Feijões", id = "Pembantu: Tanam Kacang Ajaib", th = "ตัวช่วย: ปลูกถั่ว / โยนเยลลี่บีนอัตโนมัติ", zh = "辅助号：自动种植魔豆 / 撒糖豆", tr = "Yardımcı: Fasulye / Jelibon Ek", tl = "Helper: Auto Tanem ng Bean" }
	T["Helper: Bean Reserve Floor"] = { vi = "Phụ tá: Giữ tối thiểu Đậu", ru = "Помощник: Лимит бобов", es = "Ayudante: Reserva de Frijoles", pt = "Ajudante: Reserva de Feijões", id = "Pembantu: Cadangan Kacang", th = "ตัวช่วย: สำรองถั่วขั้นต่ำ", zh = "辅助号：保留最低豆子数", tr = "Yardımcı: Fasulye Rezervi", tl = "Helper: Reserbang Bean" }
	T["Hex"] = { vi = "Mã Hex", ru = "Hex", es = "Hex", pt = "Hex", id = "Hex", th = "Hex", zh = "十六进制", tr = "Hex", tl = "Hex" }
	T["Hide Other Players"] = { vi = "Ẩn Nhân vật Người chơi Khác", ru = "Скрыть других игроков", es = "Ocultar Otros Jugadores", pt = "Ocultar Outros Jogadores", id = "Sembunyikan Pemain Lain", th = "ซ่อนตัวละครผู้เล่นอื่น", zh = "隐藏其他玩家角色降低卡顿", tr = "Diğer Oyuncuları Gizle", tl = "Itago ang Ibang Manlalaro" }
	T["High > Low"] = { vi = "Cao > Thấp", ru = "Выше > Ниже", es = "Alto > Bajo", pt = "Alto > Baixo", id = "Tinggi > Rendah", th = "สูง > ต่ำ", zh = "高等级 > 低等级", tr = "Yüksek > Düşük", tl = "Mataas > Mababa" }
	T["High-Speed Mode"] = { vi = "Chế độ Tốc độ cao (Tween)", ru = "Быстрый режим (Tween)", es = "Modo Alta Velocidad", pt = "Modo Alta Velocidade", id = "Mode Kecepatan Tinggi", th = "โหมดความเร็วสูง (Tween)", zh = "高速飞行模式 (Tween)", tr = "Yüksek Hız Modu", tl = "High-Speed Mode" }
	T["Hive & Gear"] = { vi = "Tổ & Trang bị", ru = "Улей и Снаряж.", es = "Colmena y Equipo", pt = "Colmeia e Equip.", id = "Sarang & Gear", th = "รังและอุปกรณ์", zh = "蜂巢与装备", tr = "Kovan ve Ekipman", tl = "Hive at Gamit" }
	T["Hive Cell & Claim"] = { vi = "Ô Tổ & Nhận Tổ Ong", ru = "Ячейки и Захват улья", es = "Celdas y Reclamar Colmena", pt = "Células e Reivindicar Colmeia", id = "Sel Sarang & Klaim", th = "ช่องรังผึ้ง & จองรัง", zh = "蜂巢格子与认领蜂巢", tr = "Kovan Hücresi ve Sahiplenme", tl = "Cell at Pag-claim ng Hive" }
	T["Hive Conversion & Balloon"] = { vi = "Xả Túi Về Tổ & Bong bóng", ru = "Конвертация в улье и Шар", es = "Conversión en Colmena y Globo", pt = "Conversão na Colmeia e Balão", id = "Konversi Sarang & Balon", th = "กลับรังแปลงน้ำผึ้ง & ลูกโป่ง", zh = "回巢产蜜与气球转换", tr = "Kovan Dönüşümü ve Balon", tl = "Pag-convert sa Hive at Lobo" }
	T["Hive Management"] = { vi = "Quản lý Tổ ong", ru = "Управление ульем", es = "Gestión de Colmena", pt = "Gestão da Colmeia", id = "Manajemen Sarang", th = "จัดการรังผึ้ง", zh = "蜂巢管理", tr = "Kovan Yönetimi", tl = "Pamamahala ng Hive" }
	T["Hive Slots, Gear & New RBC"] = { vi = "Ô Tổ, Trang bị & Ván RBC mới", ru = "Ячейки, Снаряжение и Новый RBC", es = "Celdas, Equipo y Nuevo RBC", pt = "Células, Equip. e Novo RBC", id = "Slot Sarang, Gear & RBC Baru", th = "ช่องรัง อุปกรณ์ & เริ่ม RBC ใหม่", zh = "蜂巢扩格、装备升级与新 RBC", tr = "Kovan Yuvaları, Ekipman ve Yeni RBC", tl = "Hive Slot, Gamit at Bagong RBC" }
	T["Hold"] = { vi = "Giữ phím", ru = "Удержание", es = "Mantener", pt = "Segurar", id = "Tahan", th = "กดค้าง", zh = "按住生效", tr = "Basılı Tut", tl = "Hawakan" }
	T["Holds position on Precise Crosshair in-field once backpack reaches threshold %."] = { vi = "Đứng giữ vị trí trên Tâm ngắm Precise trong bãi khi túi đầy đạt mức %.", ru = "Удерживает позицию на прицеле Precise в поле при заполнении рюкзака на %.", es = "Mantiene posición en la Mira Precise del campo cuando la mochila alcanza el %.", pt = "Mantém posição na Mira Precise no campo ao atingir a porcentagem da mochila.", id = "Menahan posisi di Kekeran Precise di ladang saat kapasitas tas mencapai %.", th = "ยืนตำแหน่งบนจุดเล็ง Precise ในทุ่งเมื่อกระเป๋าเต็มถึงเปอร์เซ็นต์ที่กำหนด", zh = "背包达到目标百分比后，在花田内站定在精准标靶处进行转换。", tr = "Çanta eşik % değerine ulaşınca tarladaki Precise Nişangahında bekler.", tl = "Mananatili sa Precise Crosshair sa field kapag naabot ng bag ang threshold %." }
	T["Home"] = { vi = "Trang chủ", ru = "Главная", es = "Inicio", pt = "Início", id = "Beranda", th = "หน้าหลัก", zh = "主页", tr = "Ana Sayfa", tl = "Tahanan" }
	T["Honey"] = { vi = "Nhặt Token Mật", ru = "Мёд", es = "Miel", pt = "Mel", id = "Madu", th = "น้ำผึ้ง", zh = "蜂蜜令牌", tr = "Bal", tl = "Honey" }
	T["Honey & Boost Focus"] = { vi = "Tối đa Mật & Boost", ru = "Максимум мёда и буста", es = "Enfoque en Miel y Boost", pt = "Foco em Mel e Boost", id = "Fokus Madu & Boost", th = "เน้นน้ำผึ้งและบูสต์", zh = "刷蜜与爆发增幅", tr = "Bal ve Boost Odaklı", tl = "Pokus sa Honey at Boost" }
	T["Honey Reserve For Auto Level"] = { vi = "Mật Dự trữ Tối thiểu (Auto Level)", ru = "Резерв мёда для прокачки", es = "Reserva de Miel para Nivel", pt = "Reserva de Mel p/ Upar", id = "Cadangan Madu Auto Level", th = "น้ำผึ้งสำรองขั้นต่ำสำหรับอัปเวล", zh = "自动升级预留最低蜂蜜量", tr = "Oto Seviye İçin Bal Rezervi", tl = "Reserbang Honey sa Auto Level" }
	T["Honey/hr"] = { vi = "Mật/giờ", ru = "Мёд/час", es = "Miel/hr", pt = "Mel/hr", id = "Madu/jam", th = "น้ำผึ้ง/ชม.", zh = "蜂蜜/小时", tr = "Bal/saat", tl = "Honey/hr" }
	T["Hops to a non-full public server (requires Enable Server Hop ON)."] = { vi = "Chuyển sang một server công khai còn trống chỗ (cần bật Cho phép Đổi Server).", ru = "Переходит на неполный публичный сервер (требуется вкл. 'Разрешить смену').", es = "Salta a un servidor público con espacio (requiere Permitir Cambio de Servidor).", pt = "Troca para um servidor público com vagas (requer Troca de Servidor ativada).", id = "Pindah ke server publik yang belum penuh (wajib mengaktifkan Pindah Server).", th = "ย้ายไปยังเซิร์ฟเวอร์สาธารณะที่ยังไม่เต็ม (ต้องเปิดอนุญาตการย้ายเซิร์ฟเวอร์ก่อน)", zh = "自动切换至其他未满员的公开服务器（需先开启“允许自动换服”）。", tr = "Dolu olmayan herkese açık bir sunucuya geçer (Sunucu Değişimi açık olmalı).", tl = "Lilipat sa di-punong public server (kailangan naka-ON ang Enable Server Hop)." }
	T["How unknown tiles are flipped (known pairs are always matched immediately)."] = { vi = "Cách chọn lật các ô chưa mở (các cặp đã biết vị trí luôn được ghép ngay).", ru = "Как открывать неизвестные карты (найденные пары совмещаются сразу же).", es = "Cómo se voltean fichas desconocidas (los pares conocidos se emparejan al instante).", pt = "Como virar peças desconhecidas (pares já vistos são combinados na hora).", id = "Cara membuka ubin tersembunyi (pasangan yang sudah diketahui langsung dicocokkan).", th = "วิธีการสุ่มเปิดแผ่นป้ายที่ยังไม่เห็น (คู่ที่เห็นแล้วจะถูกจับคู่ทันที)", zh = "未知卡片的盲翻策略（已翻开记忆的配对卡片会立即优先配对）。", tr = "Bilinmeyen kartların nasıl açılacağı (bilinen çiftler anında eşlenir).", tl = "Paano bubuksan ang mga di-kilalang tile (ang alam na pares ay agad pinapares)." }
	T["Hub Status"] = { vi = "Trạng thái Beecon Hub", ru = "Статус Хаба", es = "Estado del Hub", pt = "Estado do Hub", id = "Status Hub", th = "สถานะการทำงาน Hub", zh = "Beecon Hub 运行总览", tr = "Hub Durumu", tl = "Katayuan ng Hub" }
	T["Idle - Select 2+ fields and click Start Field Benchmark."] = { vi = "Đang chờ - Chọn từ 2 bãi trở lên rồi nhấn Bắt đầu Đo tốc độ Bãi.", ru = "Ожидание - Выберите 2+ поля и нажмите 'Запустить тест полей'.", es = "Inactivo - Elige 2+ campos y pulsa Iniciar Benchmark.", pt = "Ocioso - Selecione 2+ campos e clique em Iniciar Benchmark.", id = "Diam - Pilih 2+ ladang lalu klik Mulai Benchmark Ladang.", th = "รอคำสั่ง - เลือก 2+ ทุ่งแล้วกดเริ่มทดสอบฟิลด์", zh = "空闲中 - 请选择至少 2 块花田并点击开始对比测田。", tr = "Beklemede - 2+ tarla seçip Alan Testini Başlat'a tıklayın.", tl = "Naka-idle - Pumili ng 2+ field at i-click ang Simulan ang Benchmark." }
	T["Ignored Planter Fields"] = { vi = "Bãi Không trồng Chậu (Bỏ qua)", ru = "Игнорируемые поля плантеров", es = "Campos Ignorados para Macetas", pt = "Campos Ignorados p/ Vasos", id = "Ladang Diabaikan Planter", th = "ทุ่งที่ยกเว้นไม่ปลูกกระถาง", zh = "种植盆跳过黑名单花田", tr = "Yoksayılan Saksı Tarlaları", tl = "Mga Binalewalang Planter Field" }
	T["Import Settings Code"] = { vi = "Nhập mã cấu hình", ru = "Импортировать код", es = "Importar Código", pt = "Importar Código", id = "Impor Kode Pengaturan", th = "นำเข้าโค้ดตั้งค่า", zh = "导入分享码", tr = "Ayar Kodunu İçe Aktar", tl = "I-import ang Code" }
	T["In-Game Passive (Cross-Device)"] = { vi = "Trong Game thụ động (Khác máy)", ru = "В игре (Разные устройства)", es = "En Juego (Otro dispositivo)", pt = "No Jogo (Outro aparelho)", id = "Pasif In-Game (Beda Alat)", th = "ในเกม (ต่างเครื่อง)", zh = "游戏内被动同步 (跨设备)", tr = "Oyun İçi Pasif (Farklı Cihaz)", tl = "In-Game Passive (Ibang Device)" }
	T["Include Performance Graph In Webhook"] = { vi = "Kèm Biểu đồ Hiệu suất vào Webhook", ru = "График эффективности в Вебхук", es = "Incluir Gráfico en Webhook", pt = "Incluir Gráfico no Webhook", id = "Sertakan Grafik di Webhook", th = "แนบกราฟรายได้ไปใน Webhook", zh = "推送中附带收益趋势图表", tr = "Webhook'a Performans Grafiği Ekle", tl = "Isama ang Graph sa Webhook" }
	T["Indonesian"] = { vi = "Tiếng Indonesia", ru = "Индонезийский", es = "Indonesio", pt = "Indonésio", id = "Bahasa Indonesia", th = "อินโดนีเซีย", zh = "印度尼西亚语", tr = "Endonezce", tl = "Indonesian" }
	T["Initialize Digital Bee"] = { vi = "Chạy Chuỗi Mở khóa Digital Bee", ru = "Инициализировать Digital Bee", es = "Inicializar Digital Bee", pt = "Inicializar Digital Bee", id = "Inisialisasi Digital Bee", th = "เริ่มลำดับปลดล็อก Digital Bee", zh = "执行数码蜂初始化步骤", tr = "Digital Bee Başlat", tl = "I-initialize ang Digital Bee" }
	T["Instant Convert Types"] = { vi = "Loại Vật phẩm Xả túi nhanh", ru = "Типы мгнов. конвертеров", es = "Tipos de Convertidor Instant.", pt = "Tipos de Conversor Instant.", id = "Jenis Konverter Instan", th = "ไอเทมแปลงน้ำผึ้งทันทีที่ใช้ได้", zh = "允许使用的即时转换道具", tr = "Anında Dönüştürücü Türleri", tl = "Uri ng Instant Converter" }
	T["Instant Converter Bag %"] = { vi = "Mức % Túi kích Xả túi nhanh", ru = "Порог мгнов. конверта (%)", es = "% Bolsa para Conv. Instant.", pt = "% Bolsa p/ Conv. Instant.", id = "% Tas Konverter Instan", th = "% กระเป๋าที่ใช้ตัวแปลงด่วน", zh = "触发即时转换的背包百分比", tr = "Anında Dönüştürücü Çanta %", tl = "Instant Converter Bag %" }
	T["Interface"] = { vi = "Giao diện", ru = "Интерфейс", es = "Interfaz", pt = "Interface", id = "Antarmuka", th = "อินเทอร์เฟซ", zh = "界面设置", tr = "Arayüz", tl = "Interface" }
	T["Invalid config name (empty)"] = { vi = "Tên cấu hình không hợp lệ (để trống)", ru = "Пустое имя конфига", es = "Nombre de perfil vacío", pt = "Nome de config. inválido", id = "Nama konfigurasi kosong", th = "ชื่อไฟล์ตั้งค่าห้ามว่าง", zh = "配置名称不能为空", tr = "Geçersiz yapılandırma adı (boş)", tl = "Walang laman ang pangalan" }
	T["Item Amount"] = { vi = "Số lượng Vật phẩm Cúng", ru = "Количество предметов", es = "Cantidad de Objeto", pt = "Quantidade de Item", id = "Jumlah Item", th = "จำนวนไอเทม", zh = "捐献道具数量", tr = "Eşya Miktarı", tl = "Dami ng Item" }
	T["Jump Power"] = { vi = "Lực Nhảy (Jump Power)", ru = "Сила прыжка", es = "Fuerza de Salto", pt = "Força do Pulo", id = "Daya Lompat", th = "ความสูงการกระโดด", zh = "跳跃力数值", tr = "Zıplama Gücü", tl = "Lakas ng Talon" }
	T["Keeps active Robo Bear Challenge rounds above normal bosses and quests."] = { vi = "Giữ các vòng Thử thách Robo Bear đang chạy ở mức ưu tiên cao hơn boss thường và nhiệm vụ.", ru = "Держит активный раунд RBC выше обычных боссов и квестов в очереди.", es = "Mantiene las rondas activas del Desafío Robo Bear por encima de jefes y misiones.", pt = "Mantém rodadas ativas do Desafio Robo Bear acima de chefes comuns e missões.", id = "Menjaga ronde RBC yang aktif tetap di atas bos biasa dan misi.", th = "รักษารอบ Robo Bear Challenge ที่กำลังเล่นให้สำคัญกว่าบอสทั่วไปและเควสต์", zh = "将进行中的机甲熊挑战保持在常规首领与任务之上的最高优先级。", tr = "Aktif Robo Bear Challenge turlarını normal boss ve görevlerin üstünde tutar.", tl = "Pinapanatili ang aktibong Robo Bear rounds sa itaas ng normal na boss at misyon." }
	T["Language"] = { vi = "Ngôn ngữ", ru = "Язык", es = "Idioma", pt = "Idioma", id = "Bahasa", th = "ภาษา", zh = "语言", tr = "Dil", tl = "Wika" }
	T["Language Changed"] = { vi = "Đã đổi ngôn ngữ", ru = "Язык изменён", es = "Idioma Cambiado", pt = "Idioma Alterado", id = "Bahasa Diubah", th = "เปลี่ยนภาษาแล้ว", zh = "语言已切换", tr = "Dil Değiştirildi", tl = "Napalitan ang Wika" }
	T["Latest Update"] = { vi = "Cập nhật mới nhất", ru = "Последнее обновление", es = "Última Actualización", pt = "Última Atualização", id = "Pembaruan Terbaru", th = "อัปเดตล่าสุด", zh = "最新更新", tr = "Son Güncelleme", tl = "Pinakabagong Update" }
	T["Latest Update: "] = { vi = "Cập nhật mới nhất: ", ru = "Последнее обновление: ", es = "Última Act.: ", pt = "Última At.: ", id = "Pembaruan: ", th = "อัปเดตล่าสุด: ", zh = "最新版本日期: ", tr = "Son Güncelleme: ", tl = "Pinakabagong Update: " }
	T["Leaf"] = { vi = "Đạp Lá cây", ru = "Листья", es = "Hojas", pt = "Folhas", id = "Daun", th = "ใบไม้", zh = "树叶", tr = "Yaprak", tl = "Dahon" }
	T["Legendary"] = { vi = "Huyền thoại (Legendary)", ru = "Легендарный", es = "Legendario", pt = "Lendário", id = "Legendaris", th = "ตำนาน", zh = "传说", tr = "Efsanevi", tl = "Legendary" }
	T["Legit (Walk Up)"] = { vi = "Hợp lệ (Đi bộ tới tận nơi)", ru = "Легит (Подходить пешком)", es = "Legit (Caminar)", pt = "Legit (Andar até lá)", id = "Legit (Jalan Kaki)", th = "สมจริง (เดินไปกดเอง)", zh = "合法模拟 (步行前往)", tr = "Meşru (Yürüyerek)", tl = "Legit (Lakad)" }
	T["Legit (Walk Up): Queues in Priority and walks near NPCs/Dispensers/Shops before activating.\nRemote (Instant): Runs Dispensers, Quests, Memory Match, Blender, Nectar, Shrine Donate, Gear, Converters in parallel in background without interrupting Priority. Ant Challenge & physical drops stay in Priority."] = { vi = "Hợp lệ (Đi bộ tới): Xếp hàng Priority và đi tới gần NPC/Máy trước khi bấm.\nTừ xa (Ngay lập tức): Chạy ngầm Máy phát, Nhiệm vụ, Lật hình, Blender, Nectar, Đền gió, Mua đồ, Xả túi song song không làm gián đoạn Farm. Ant Challenge & đồ rơi vẫn đi nhặt bình thường.", ru = "Легит (Пешком): Встаёт в очередь и подходит к NPC/Раздатчикам.\nУдалённо (Мгнов.): Запускает раздатчики, квесты, Memory Match, Блендер, Нектар и Шрайн в фоне без прерывания фарма!", es = "Legit (Caminar): Hace cola en Prioridad y camina hacia NPCs/Dispensadores.\nRemoto (Instantáneo): Ejecuta Dispensadores, Misiones, Memoria, Licuadora, Néctar y Donaciones en segundo plano sin interrumpir.", pt = "Legit (Andar): Entra na fila e caminha até NPCs/Dispensadores.\nRemoto (Instantâneo): Executa Dispensadores, Missões, Memória, Blender, Néctar e Santuário em segundo plano sem pausar o farm.", id = "Legit (Jalan): Antre Prioritas dan berjalan ke NPC/Dispenser.\nRemote (Instan): Jalankan Dispenser, Misi, Memory, Blender, Nektar, Kuil di latar belakang tanpa hentikan farm.", th = "สมจริง (เดินไป): เข้าคิวและเดินไปหา NPC/ตู้เอง\nทางไกล (ทันที): สั่งงานตู้ เควสต์ จับคู่ เครื่องปั่น น้ำหวาน ศาลเจ้า แบบเบื้องหลังโดยไม่ขัดจังหวะฟาร์ม", zh = "合法步行：按优先级排队并走到 NPC/领奖机旁交互。\n后台远程：领奖机、任务、翻牌、搅拌机、花蜜、祭坛和商店采购在后台瞬间并发执行，绝不打断主田采集。", tr = "Meşru (Yürüyerek): Öncelik sırasıyla NPC/Dağıtıcılara yürür.\nUzaktan (Anında): Dağıtıcı, Görev, Hafıza, Karıştırıcı ve Bağışları tarla farmını bölmeden arka planda anında çalıştırır.", tl = "Legit (Lakad): Pumipila sa Priority at lumalakad sa NPC/Dispenser.\nRemote (Agaran): Pinapatakbo ang Dispenser, Misyon, Memory, Blender, at Shrine sa background nang hindi inaabala ang farm." }
	T["Legit Cannon & Glider Travel"] = { vi = "Bắn Đại bác & Lướt Dù hợp lệ", ru = "Быстрый перелёт (Пушка + Планер)", es = "Viaje con Cañón y Planeador", pt = "Viagem de Canhão e Planador", id = "Terbang Meriam & Glider", th = "ยิงปืนใหญ่ + ร่มร่อนข้ามแผนที่", zh = "大炮与滑翔伞合法快速赶路", tr = "Top ve Planör ile Hızlı Seyahat", tl = "Legit Cannon at Glider" }
	T["Level Lowest Priority Bee Now"] = { vi = "Nâng cấp Ong ưu tiên ngay", ru = "Прокачать приоритетную пчелу", es = "Subir Nivel de Abeja Prioritaria", pt = "Upar Abelha Prioritária Agora", id = "Naikkan Level Lebah Prioritas", th = "อัปเลเวลผึ้งที่สำคัญที่สุดทันที", zh = "立即喂食升级高优低级蜂", tr = "Öncelikli Arıyı Şimdi Yükselt", tl = "I-level Up ang Prayoridad na Bee" }
	T["Light"] = { vi = "Sáng", ru = "Светлая", es = "Claro", pt = "Claro", id = "Terang", th = "สว่าง", zh = "明亮模式", tr = "Açık", tl = "Maliwanag" }
	T["Live A/B Field Benchmark"] = { vi = "Thử nghiệm Đo tốc độ Bãi (A/B)", ru = "Живой A/B тест полей", es = "Benchmark en Vivo de Campos", pt = "Benchmark de Campos ao Vivo", id = "Benchmark Lapangan A/B Langsung", th = "ทดสอบเทียบอัตราฟาร์มแต่ละฟิลด์ (A/B)", zh = "实时 A/B 刷田收益基准测试", tr = "Canlı A/B Alan Karşılaştırması", tl = "Live na A/B Field Benchmark" }
end)(I18N_EXACT) end
do (function(T)
	T["Live Dashboard"] = { vi = "Bảng Thống Kê Trực Tiếp", ru = "Живая панель статуса", es = "Panel en Vivo", pt = "Painel ao Vivo", id = "Dasbor Langsung", th = "แดชบอร์ดข้อมูลสด", zh = "实时状态仪表盘", tr = "Canlı Kontrol Paneli", tl = "Live na Dashboard" }
	T["Live Priority Queue & Presets"] = { vi = "Hàng đợi Ưu tiên & Mẫu cài sẵn", ru = "Живая очередь и Пресеты", es = "Cola de Prioridad y Perfiles", pt = "Fila de Prioridade e Perfis", id = "Antrean Prioritas & Preset", th = "คิวลำดับความสำคัญ & พรีเซ็ต", zh = "实时任务优先级队列与预设", tr = "Canlı Öncelik Sırası ve Setler", tl = "Live Queue at mga Preset" }
	T["Load config"] = { vi = "Tải cấu hình", ru = "Загрузить конфиг", es = "Cargar perfil", pt = "Carregar config.", id = "Muat konfigurasi", th = "โหลดตั้งค่า", zh = "加载配置", tr = "Yapılandırmayı yükle", tl = "I-load ang config" }
	T["Loading boss timers..."] = { vi = "Đang tải thời gian hồi Boss...", ru = "Загрузка таймеров боссов...", es = "Cargando tiempos de jefes...", pt = "Carregando tempos dos chefes...", id = "Memuat timer bos...", th = "กำลังโหลดเวลาเกิดบอส...", zh = "正在加载首领刷新计时...", tr = "Boss süreleri yükleniyor...", tl = "Nilo-load ang mga boss timer..." }
	T["Local Bridge (127.0.0.1)"] = { vi = "Cầu nối Cục bộ (127.0.0.1)", ru = "Локальный мост (127.0.0.1)", es = "Puente Local (127.0.0.1)", pt = "Ponte Local (127.0.0.1)", id = "Bridge Lokal (127.0.0.1)", th = "Local Bridge (127.0.0.1)", zh = "本地桥接服务 (127.0.0.1)", tr = "Yerel Köprü (127.0.0.1)", tl = "Local Bridge (127.0.0.1)" }
	T["Lock Active RBC to Top Priority"] = { vi = "Khóa Ván RBC Đang chạy lên Đầu tiên", ru = "Закрепить RBC высшим приоритетом", es = "Fijar RBC en Máxima Prioridad", pt = "Fixar RBC como Prioridade Máxima", id = "Kunci RBC di Prioritas Tertinggi", th = "ล็อกงาน RBC ไว้ลำดับสูงสุด", zh = "进行中的 RBC 挑战锁定最高优先级", tr = "Aktif RBC'yi En Üst Önceliğe Kilitle", tl = "I-lock ang Aktibong RBC sa Itaas" }
	T["Low > High"] = { vi = "Thấp > Cao", ru = "Ниже > Выше", es = "Bajo > Alto", pt = "Baixo > Alto", id = "Rendah > Tinggi", th = "ต่ำ > สูง", zh = "低等级 > 高等级", tr = "Düşük > Yüksek", tl = "Mababa > Mataas" }
	T["Lowest Tier"] = { vi = "Huy hiệu Cấp thấp nhất", ru = "Низший тир", es = "Menor Nivel", pt = "Menor Nível", id = "Tingkat Terendah", th = "ระดับต่ำสุดก่อน", zh = "最低徽章等级优先", tr = "En Düşük Seviye", tl = "Pinakamababang Tier" }
	T["Main Carry"] = { vi = "Acc Chính (Carry)", ru = "Основа (Main Carry)", es = "Cuenta Principal", pt = "Conta Principal", id = "Akun Utama (Carry)", th = "ไอดีหลัก (ตัวแบก)", zh = "主号 (主力输出)", tr = "Ana Taşıyıcı", tl = "Main Carry" }
	T["Main Field Farming"] = { vi = "Farm Bãi Chính", ru = "Основной фарм на поле", es = "Farmeo Principal en Campo", pt = "Farm Principal no Campo", id = "Farm Ladang Utama", th = "ฟาร์มทุ่งหลัก", zh = "主花田常规采集", tr = "Ana Tarla Farmı", tl = "Pangunahing Pag-farm" }
	T["Main Player Username (Passive Mode)"] = { vi = "Tên Acc Chính (Chế độ Thụ động)", ru = "Ник основы (Пассивный режим)", es = "Usuario Principal (Modo Pasivo)", pt = "Nome do Principal (Passivo)", id = "Username Akun Utama (Pasif)", th = "ชื่อไอดีหลัก (โหมดพาสซีฟ)", zh = "主号用户名 (同服被动追踪)", tr = "Ana Hesap Adı (Pasif Mod)", tl = "Username ng Main (Passive)" }
	T["MainAccountName"] = { vi = "TênAccChính", ru = "НикОсновы", es = "NombreCuentaPrincipal", pt = "NomeContaPrincipal", id = "NamaAkunUtama", th = "ชื่อไอดีหลัก", zh = "主账号用户名", tr = "AnaHesapAdi", tl = "PangalanNgMain" }
	T["Maintain 100 Puffshroom Blessing"] = { vi = "Giữ Buff 100 Puffshroom Blessing", ru = "Держать бафф 100 Пуффшрумов", es = "Mantener 100 Puffshroom Blessing", pt = "Manter 100 Puffshroom Blessing", id = "Pertahankan 100 Puffshroom Blessing", th = "รักษาบัฟ Puffshroom Blessing 100", zh = "维持 100 层烟雾蘑菇祝福", tr = "100 Puffshroom Kutsamasını Koru", tl = "Panatilihin ang 100 Puffshroom Blessing" }
	T["Maintains Sticker Stack buff safely (defaults to Tickets Only; never burns Star Signs or Vouchers)."] = { vi = "Giữ buff Sticker Stack an toàn (mặc định chỉ dùng Vé; không bao giờ đốt Star Sign hay Voucher hiếm).", ru = "Безопасно поддерживает бафф Sticker Stack (по умолчанию только за билеты; не тратит Star Sign/Voucher).", es = "Mantiene el buff Sticker Stack de forma segura (por defecto solo Tickets; nunca quema Star Signs).", pt = "Mantém o buff Sticker Stack com segurança (padrão apenas Tickets; nunca gasta Star Signs).", id = "Menjaga buff Sticker Stack dengan aman (default hanya Tiket; tak pernah buang Star Sign/Voucher).", th = "รักษาบัฟ Sticker Stack อย่างปลอดภัย (ค่าเริ่มต้นใช้แค่ตั๋ว ไม่เผา Star Sign หรือ Voucher หายาก)", zh = "安全维持贴纸堆叠增益（默认仅使用门票续杯，绝不误烧星象或稀有代金券）。", tr = "Sticker Stack güçlendirmesini güvenle korur (varsayılan Yalnızca Bilet; nadir eşya harcamaz).", tl = "Pinapanatili ang Sticker Stack buff nang ligtas (Tickets lang by default; di nag-aaksaya ng rare)." }
	T["Manual Slot 1"] = { vi = "Chậu Thủ công 1", ru = "Слот вручную 1", es = "Ranura Manual 1", pt = "Slot Manual 1", id = "Slot Manual 1", th = "ช่องปลูกเอง 1", zh = "手动种植槽 1", tr = "Manuel Yuva 1", tl = "Manual na Slot 1" }
	T["Manual Slot 2"] = { vi = "Chậu Thủ công 2", ru = "Слот вручную 2", es = "Ranura Manual 2", pt = "Slot Manual 2", id = "Slot Manual 2", th = "ช่องปลูกเอง 2", zh = "手动种植槽 2", tr = "Manuel Yuva 2", tl = "Manual na Slot 2" }
	T["Manual Slot 3"] = { vi = "Chậu Thủ công 3", ru = "Слот вручную 3", es = "Ranura Manual 3", pt = "Slot Manual 3", id = "Slot Manual 3", th = "ช่องปลูกเอง 3", zh = "手动种植槽 3", tr = "Manuel Yuva 3", tl = "Manual na Slot 3" }
	T["Max Active Planters"] = { vi = "Số Chậu Trồng Tối đa", ru = "Макс. активных плантеров", es = "Máx. Macetas Activas", pt = "Máx. Vasos Ativos", id = "Maks Planter Aktif", th = "จำนวนกระถางสูงสุดที่ปลูกพร้อมกัน", zh = "同时种植的最大盆数", tr = "Maks. Aktif Saksı", tl = "Pinakamaraming Aktibong Planter" }
	T["Max Combo Coconuts"] = { vi = "Số Combo Dừa Tối đa", ru = "Макс. комбо-кокосов", es = "Máx. Cocos Combo", pt = "Máx. Cocos Combo", id = "Maks Kelapa Kombo", th = "จำนวนคอมโบมะพร้าวสูงสุด", zh = "单轮最多收集连击椰子数", tr = "Maks. Kombo Hindistancevizi", tl = "Max Combo Coconuts" }
	T["Maximum Puffshroom Level"] = { vi = "Cấp Nấm Tối đa", ru = "Макс. уровень Пуффшрума", es = "Nivel Máximo de Puffshroom", pt = "Nível Máximo de Puffshroom", id = "Level Maks Puffshroom", th = "เลเวลเห็ดสูงสุด", zh = "最高击杀蘑菇等级", tr = "Maks. Puffshroom Seviyesi", tl = "Pinakamataas na Puffshroom Level" }
	T["Memory Match"] = { vi = "Lật hình (Memory Match)", ru = "Игра Память (Memory Match)", es = "Juego de Memoria", pt = "Jogo da Memória", id = "Memory Match", th = "จับคู่ภาพ (Memory Match)", zh = "自动翻牌小游戏", tr = "Hafıza Oyunu (Memory Match)", tl = "Memory Match" }
	T["Memory Match Machines"] = { vi = "Chọn Máy Lật hình (Theo thứ tự)", ru = "Автоматы Memory Match", es = "Máquinas de Memory Match", pt = "Máquinas de Memory Match", id = "Mesin Memory Match", th = "ตู้ Memory Match ที่ต้องการเล่น", zh = "要自动完成的翻牌机器队列", tr = "Hafıza Oyunu Makineleri", tl = "Mga Memory Match Machine" }
	T["Memory Match Play Mode"] = { vi = "Cách lật Ô Memory Match", ru = "Режим игры Memory Match", es = "Modo de Juego Memory Match", pt = "Modo de Jogo Memory Match", id = "Mode Main Memory Match", th = "โหมดการเปิดไพ่ Memory Match", zh = "翻牌盲开选格模式", tr = "Hafıza Oyunu Modu", tl = "Paraan sa Memory Match" }
	T["Message Frequency (seconds)"] = { vi = "Tần suất Gửi tin (Giây)", ru = "Частота сообщений (сек)", es = "Frecuencia de Envío (seg)", pt = "Frequência de Envio (seg)", id = "Frekuensi Pesan (detik)", th = "ความถี่ในการส่งข้อความ (วินาที)", zh = "推送间隔时间 (秒)", tr = "Mesaj Sıklığı (saniye)", tl = "Dalas ng Mensahe (segundo)" }
	T["Min Target Stat %"] = { vi = "Chỉ số Mục tiêu Tối thiểu %", ru = "Мин. целевой стат %", es = "% Mín. Estadística Objetivo", pt = "% Mín. Atributo Alvo", id = "% Stat Target Minimum", th = "ค่าสเตตัสเป้าหมายขั้นต่ำ %", zh = "目标属性最低百分比", tr = "Min. Hedef Özellik %", tl = "Pinakamababang Target Stat %" }
	T["Mini HUD & 3D Field Overlay"] = { vi = "HUD Nổi Gọn nhẹ & Đánh dấu Bãi 3D", ru = "Мини-HUD и 3D-маркеры поля", es = "Mini HUD y Marcador 3D", pt = "Mini HUD e Marcador 3D", id = "Mini HUD & Overlay 3D", th = "Mini HUD ลอยตัว & มาร์กเกอร์ 3D", zh = "迷你悬浮窗与 3D 田地标记", tr = "Mini HUD ve 3D Alan İşaretçisi", tl = "Mini HUD at 3D Field Overlay" }
	T["Minimize Bind"] = { vi = "Phím thu gọn UI", ru = "Клавиша скрытия", es = "Tecla Minimizar", pt = "Tecla Minimizar", id = "Tombol Minimize", th = "ปุ่มย่อหน้าต่าง", zh = "最小化快捷键", tr = "Küçültme Tuşu", tl = "Keybind sa Pag-minimize" }
	T["Minimum Mutation %"] = { vi = "Mức Đột biến Tối thiểu %", ru = "Мин. процент мутации %", es = "Porcentaje Mín. Mutación %", pt = "% Mínimo de Mutação", id = "Persentase Mutasi Min %", th = "เปอร์เซ็นต์กลายพันธุ์ขั้นต่ำ %", zh = "最低接受变异百分比 %", tr = "Min. Mutasyon %", tl = "Pinakamababang Mutation %" }
	T["Minimum Puffshroom Level"] = { vi = "Cấp Nấm Tối thiểu", ru = "Мин. уровень Пуффшрума", es = "Nivel Mínimo de Puffshroom", pt = "Nível Mínimo de Puffshroom", id = "Level Min Puffshroom", th = "เลเวลเห็ดต่ำสุด", zh = "最低击杀蘑菇等级", tr = "Min. Puffshroom Seviyesi", tl = "Pinakamababang Puffshroom Level" }
	T["Minimum Puffshroom Rarity"] = { vi = "Độ Hiếm Nấm Tối thiểu", ru = "Мин. редкость Пуффшрума", es = "Rareza Mínima de Puffshroom", pt = "Raridade Mínima de Puffshroom", id = "Kelangkaan Min Puffshroom", th = "ความหายากเห็ดขั้นต่ำ", zh = "最低击杀蘑菇稀有度", tr = "Min. Puffshroom Nadirliği", tl = "Pinakamababang Rarity ng Puffshroom" }
	T["Miscellaneous"] = { vi = "Lặt vặt (Misc)", ru = "Разное", es = "Varios", pt = "Diversos", id = "Lain-lain", th = "เบ็ดเตล็ด", zh = "其他杂项", tr = "Çeşitli", tl = "Iba pa" }
	T["Mixed Brick Field"] = { vi = "Bãi Gạch Hỗn hợp", ru = "Смешанное кирпичное поле", es = "Campo Ladrillos Mixto", pt = "Campo Tijolos Misto", id = "Ladang Bata Campuran", th = "ทุ่งอิฐผสม", zh = "混合砖块田", tr = "Karışık Tuğla Tarlası", tl = "Mixed Brick Field" }
	T["Mob"] = { vi = "Đánh Quái", ru = "Мобы", es = "Mobs", pt = "Mobs", id = "Mob", th = "ตีมอน", zh = "打怪", tr = "Canavar", tl = "Mob" }
	T["Mob & Boss Farming"] = { vi = "Đánh Quái & Boss", ru = "Фарм мобов и боссов", es = "Mobs y Jefes", pt = "Mobs e Chefes", id = "Farm Mob & Bos", th = "ตีมอนและบอส", zh = "怪物与首领", tr = "Canavar ve Boss Farm", tl = "Mob at Boss Farm" }
	T["Model Name"] = { vi = "Tên Mô hình AI (Model)", ru = "Название модели", es = "Nombre del Modelo", pt = "Nome do Modelo", id = "Nama Model", th = "ชื่อโมเดล AI", zh = "模型名称 (Model Name)", tr = "Model Adı", tl = "Pangalan ng Model" }
	T["Monitors nearby players dwelling near you and server admins/creator."] = { vi = "Theo dõi người chơi đứng gần bạn quá lâu và kiểm tra Admin/Creator trong server.", ru = "Отслеживает игроков, подолгу стоящих рядом с вами, а также админов на сервере.", es = "Vigila a jugadores que permanecen cerca de ti y detecta admins/creadores en el servidor.", pt = "Monitora jogadores parados perto de você e detecta admins/criadores no servidor.", id = "Memantau pemain yang berdiam diri di dekatmu serta admin/kreator di server.", th = "เฝ้าระวังผู้เล่นที่ยืนอยู่ใกล้คุณนานผิดปกติ รวมถึงแอดมิน/ผู้สร้างเกมในเซิร์ฟเวอร์", zh = "实时监测长时间停留在你身边的其他玩家，以及服务器内的管理员或开发者。", tr = "Yakınınızda bekleyen oyuncuları ve sunucudaki yönetici/yapımcıları izler.", tl = "Binabantayan ang mga manlalarong nakatambay sa malapit at ang mga admin/creator sa server." }
	T["Monthly Rewards"] = { vi = "Quà Tháng (Monthly)", ru = "Ежемесячные награды", es = "Recompensas Mensuales", pt = "Prêmios Mensais", id = "Hadiah Bulanan", th = "รางวัลรายเดือน", zh = "月度组合奖励", tr = "Aylık Ödüller", tl = "Buwanang Gantimpala" }
	T["Move Task Down (-Lower Priority)"] = { vi = "Đẩy Tác vụ Xuống (-Giảm ưu tiên)", ru = "Сдвинуть задачу ниже", es = "Bajar Prioridad de Tarea", pt = "Mover Tarefa p/ Baixo", id = "Turunkan Prioritas Tugas", th = "เลื่อนงานลง (ความสำคัญต่ำลง)", zh = "将选定任务下移 (降低优先级)", tr = "Görevi Aşağı Taşı (-Öncelik)", tl = "Ibaba ang Task (-Prayoridad)" }
	T["Move Task Up (+Higher Priority)"] = { vi = "Đẩy Tác vụ Lên (+Tăng ưu tiên)", ru = "Сдвинуть задачу выше", es = "Subir Prioridad de Tarea", pt = "Mover Tarefa p/ Cima", id = "Naikkan Prioritas Tugas", th = "เลื่อนงานขึ้น (ความสำคัญสูงขึ้น)", zh = "将选定任务上移 (提高优先级)", tr = "Görevi Yukarı Taşı (+Öncelik)", tl = "Itaas ang Task (+Prayoridad)" }
	T["Moves the selected task one slot earlier in the queue."] = { vi = "Đẩy tác vụ đã chọn lên sớm hơn 1 bậc trong hàng đợi.", ru = "Перемещает выбранную задачу на одну позицию выше в очереди.", es = "Sube la tarea seleccionada una posición antes en la cola.", pt = "Move a tarefa selecionada uma posição acima na fila.", id = "Menggeser tugas terpilih satu posisi lebih awal di antrean.", th = "เลื่อนงานที่เลือกขึ้นไปก่อนหน้า 1 อันดับในคิว", zh = "将当前选定的任务在执行队列中向前移动一位。", tr = "Seçili görevi sırada bir basamak yukarı taşır.", tl = "Iniaangat ang napiling task nang isang puwesto sa pila." }
	T["Moves the selected task one slot later in the queue."] = { vi = "Đẩy tác vụ đã chọn xuống muộn hơn 1 bậc trong hàng đợi.", ru = "Перемещает выбранную задачу на одну позицию ниже в очереди.", es = "Baja la tarea seleccionada una posición después en la cola.", pt = "Move a tarefa selecionada uma posição abaixo na fila.", id = "Menggeser tugas terpilih satu posisi lebih akhir di antrean.", th = "เลื่อนงานที่เลือกลงไปด้านหลัง 1 อันดับในคิว", zh = "将当前选定的任务在执行队列中向后移动一位。", tr = "Seçili görevi sırada bir basamak aşağı taşır.", tl = "Ibinababa ang napiling task nang isang puwesto sa pila." }
	T["Multi-Account Alt Party Sync"] = { vi = "Đồng bộ Tổ đội Nhiều Acc (Alt)", ru = "Синхронизация Твинков (Alt Party)", es = "Sincronización Multi-Cuenta", pt = "Sincronia Multi-Contas", id = "Sinkronisasi Pesta Alt", th = "ซิงค์ทีมหลายไอดี (Alt Party)", zh = "多开小号协同组队 (Alt Sync)", tr = "Çoklu Hesap Takım Senkronu", tl = "Multi-Account Alt Party Sync" }
	T["Multi-Language GUI & Endgame Pack A: Smart Farm + Legit Speed"] = { vi = "Giao diện Đa ngôn ngữ & Gói A: Smart Farm + Tốc độ Hợp lệ", ru = "Мультиязычный GUI и Пакет A: Умный фарм + Легит скорость", es = "GUI Multilingüe y Paquete A: Farm Inteligente + Velocidad Legit", pt = "GUI Multilíngue e Pacote A: Farm Inteligente + Velocidade Legit", id = "GUI Multi-Bahasa & Paket A: Smart Farm + Kecepatan Legit", th = "เมนูหลายภาษา & แพ็ก A: ฟาร์มอัจฉริยะ + ความเร็วปลอดภัย", zh = "多语言界面与终局 A 包：智能采田与合法炮台滑翔加速", tr = "Çok Dilli Arayüz ve Paket A: Akıllı Farm + Meşru Hız", tl = "Multi-Language GUI at Pack A: Smart Farm + Legit Speed" }
	T["Mythic"] = { vi = "Thần thoại (Mythic)", ru = "Мифический", es = "Mítico", pt = "Mítico", id = "Mistik", th = "มิธิค", zh = "神话", tr = "Mitik", tl = "Mythic" }
	T["Mythic > Common"] = { vi = "Mythic > Common (Hiếm trước)", ru = "Мифик > Обычный", es = "Mítico > Común", pt = "Mítico > Comum", id = "Mistik > Umum", th = "Mythic > Common", zh = "神话 > 普通", tr = "Mitik > Yaygın", tl = "Mythic > Common" }
	T["Native Auto-Jelly Stop Rarity"] = { vi = "Độ hiếm Dừng quay Auto-Jelly", ru = "Остановка нативного Auto-Jelly", es = "Detener Auto-Jelly en Rareza", pt = "Parar Auto-Jelly na Raridade", id = "Batas Berhenti Auto-Jelly", th = "หยุด Auto-Jelly เมื่อได้ระดับ", zh = "服务端自动洗蜂停止稀有度", tr = "Yerel Auto-Jelly Durma Nadirliği", tl = "Paghinto ng Native Auto-Jelly" }
	T["Navigation & Speed Safety"] = { vi = "Di chuyển & An toàn tốc độ", ru = "Навигация и Скорость", es = "Navegación y Velocidad", pt = "Navegação e Velocidade", id = "Navigasi & Kecepatan", th = "การเดินทางและความเร็ว", zh = "移动与速度安全", tr = "Navigasyon ve Hız", tl = "Nabigasyon at Bilis" }
	T["Nectar"] = { vi = "Thu Nectar", ru = "Нектар", es = "Néctar", pt = "Néctar", id = "Nektar", th = "น้ำหวาน", zh = "花蜜", tr = "Nektar", tl = "Nectar" }
	T["Nectar Pot Banking"] = { vi = "Kho dự trữ Nectar Pot", ru = "Банк Нектара (Горшок)", es = "Banco de Tarro de Néctar", pt = "Banco de Pote de Néctar", id = "Simpanan Nectar Pot", th = "คลังเก็บน้ำหวาน (Nectar Pot)", zh = "花蜜罐储存银行", tr = "Nektar Küpü Bankası", tl = "Bangko ng Nectar Pot" }
	T["Night Only"] = { vi = "Chỉ Ban đêm", ru = "Только ночью", es = "Solo Noche", pt = "Apenas Noite", id = "Hanya Malam", th = "กลางคืนเท่านั้น", zh = "仅限夜晚", tr = "Yalnızca Gece", tl = "Gabi Lang" }
	T["No"] = { vi = "Không", ru = "Нет", es = "No", pt = "Não", id = "Tidak", th = "ไม่", zh = "否", tr = "Hayır", tl = "Hindi" }
	T["No active planters planted (0/3)."] = { vi = "Chưa có chậu cây nào đang trồng (0/3).", ru = "Нет посаженных плантеров (0/3).", es = "No hay macetas plantadas (0/3).", pt = "Nenhum vaso plantado (0/3).", id = "Belum ada planter ditanam (0/3).", th = "ยังไม่มีกระถางที่ปลูกอยู่ (0/3)", zh = "当前没有正在生长的种植盆 (0/3)。", tr = "Ekili aktif saksı yok (0/3).", tl = "Walang aktibong planter na nakatanim (0/3)." }
	T["None"] = { vi = "Không có", ru = "Нет", es = "Ninguno", pt = "Nenhum", id = "Tidak ada", th = "ไม่มี", zh = "无", tr = "Yok", tl = "Wala" }
	T["None (Random Walk)"] = { vi = "Không (Đi ngẫu nhiên)", ru = "Нет (Случайная ходьба)", es = "Ninguno (Aleatorio)", pt = "Nenhum (Aleatório)", id = "Tidak ada (Acak)", th = "ไม่ใช้ (เดินสุ่ม)", zh = "无 (随机漫步)", tr = "Yok (Rastgele Yürü)", tl = "Wala (Random Walk)" }
	T["North"] = { vi = "Bắc", ru = "Север", es = "Norte", pt = "Norte", id = "Utara", th = "เหนือ", zh = "北", tr = "Kuzey", tl = "Hilaga" }
	T["OFF (Default): Pathfinding\nON: Tween (outside fields only; in-field farming & token pickup always walk)."] = { vi = "TẮT (Mặc định): Đi đường hợp lệ (Pathfinding)\nBẬT: Bay Tween ngoài bãi (bên trong bãi luôn đi bộ an toàn).", ru = "ВЫКЛ (по умолч.): Поиск пути пешком\nВКЛ: Tween-полёт (только между полями; внутри поля всегда ходьба).", es = "OFF (Defecto): Pathfinding\nON: Tween (solo fuera de campos; dentro del campo siempre camina).", pt = "OFF (Padrão): Pathfinding\nON: Tween (só fora dos campos; dentro do campo sempre anda).", id = "OFF (Default): Pathfinding\nON: Tween (hanya luar ladang; di dalam ladang selalu berjalan).", th = "ปิด (ค่าเริ่มต้น): เดินหาเส้นทางปกติ\nเปิด: บิน Tween เฉพาะนอกทุ่ง (ในทุ่งฟาร์มเดินเสมอ)", zh = "关闭（默认）：使用地面寻路步行\n开启：在花田外快速飞行赶路（进入花田采集和捡牌始终安全步行）。", tr = "KAPALI (Varsayılan): Yol Bulma\nAÇIK: Tween (sadece tarlalar arası; tarla içinde her zaman yürür).", tl = "OFF (Default): Pathfinding\nON: Tween (sa labas ng field lang; sa loob ay laging lakad)." }
	T["Offline Smart Engine (Built-In)"] = { vi = "AI Cục bộ Thông minh (Có sẵn)", ru = "Локальный умный движок", es = "Motor Inteligente Local", pt = "Motor Inteligente Local", id = "Mesin Pintar Offline", th = "ระบบวิเคราะห์ออฟไลน์ในตัว", zh = "内置离线智能引擎 (0延迟)", tr = "Çevrimdışı Akıllı Motor", tl = "Offline Smart Engine (Built-In)" }
	T["Online LLM Copilot (Optional BYOK / Local Bridge)"] = { vi = "Trợ lý AI Trực tuyến (Tùy chọn API Key / Local Bridge)", ru = "Онлайн ИИ-Помощник (BYOK / Локальный мост)", es = "Copiloto LLM Online (BYOK / Puente Local)", pt = "Copiloto LLM Online (BYOK / Ponte Local)", id = "Kopilot LLM Online (BYOK / Bridge Lokal)", th = "ผู้ช่วย AI ออนไลน์ (ใส่ API Key หรือ Local Bridge)", zh = "在线大模型顾问 (自带密钥 / 本地桥接)", tr = "Çevrimiçi LLM Asistanı (BYOK / Yerel Köprü)", tl = "Online na AI Copilot (BYOK / Local Bridge)" }
	T["OpenRouter / OpenAI Compatible"] = { vi = "OpenRouter / Chuẩn OpenAI", ru = "OpenRouter / OpenAI", es = "OpenRouter / OpenAI", pt = "OpenRouter / OpenAI", id = "OpenRouter / OpenAI", th = "OpenRouter / OpenAI", zh = "OpenRouter / OpenAI 接口", tr = "OpenRouter / OpenAI", tl = "OpenRouter / OpenAI" }
	T["Outside-field travel speed when High-Speed Mode is enabled."] = { vi = "Tốc độ bay khi di chuyển giữa các bãi lúc bật High-Speed Mode.", ru = "Скорость полёта между полями при включённом быстром режиме.", es = "Velocidad de viaje fuera de campos con el Modo Alta Velocidad activo.", pt = "Velocidade de deslocamento fora dos campos com Alta Velocidade ativa.", id = "Kecepatan perjalanan di luar ladang saat Mode Kecepatan Tinggi aktif.", th = "ความเร็วในการบินนอกทุ่งเมื่อเปิด High-Speed Mode", zh = "开启高速模式后在花田之间穿梭的飞行速度。", tr = "Yüksek Hız Modu açıkken tarla dışı seyahat hızı.", tl = "Bilis ng paglipat sa labas ng field kapag naka-on ang High-Speed Mode." }
	T["Overwrite config"] = { vi = "Ghi đè cấu hình", ru = "Перезаписать конфиг", es = "Sobrescribir perfil", pt = "Sobrescrever", id = "Timpa konfigurasi", th = "บันทึกทับ", zh = "覆盖配置", tr = "Üzerine yaz", tl = "I-overwrite ang config" }
	T["Paid"] = { vi = "Trả phí (Paid)", ru = "Платно", es = "De Pago", pt = "Pago", id = "Berbayar", th = "จ่ายเงิน", zh = "付费开启", tr = "Ücretli", tl = "May Bayad" }
	T["Party Code (File IPC)"] = { vi = "Mã Nhóm (File IPC)", ru = "Код группы (File IPC)", es = "Código de Grupo (File IPC)", pt = "Código do Grupo (File IPC)", id = "Kode Pesta (File IPC)", th = "รหัสปาร์ตี้ (File IPC)", zh = "队伍暗号 (本地文件 IPC)", tr = "Grup Kodu (File IPC)", tl = "Party Code (File IPC)" }
	T["Paste BSSCFG1:... code here"] = { vi = "Dán mã BSSCFG1:... vào đây", ru = "Вставьте код BSSCFG1:... сюда", es = "Pega el código BSSCFG1:... aquí", pt = "Cole o código BSSCFG1:... aqui", id = "Tempel kode BSSCFG1:... di sini", th = "วางโค้ด BSSCFG1:... ที่นี่", zh = "在此粘贴 BSSCFG1:... 分享码", tr = "BSSCFG1:... kodunu buraya yapıştır", tl = "I-paste ang BSSCFG1:... code dito" }
	T["Paste Gemini / OpenRouter key (optional for Local Bridge)"] = { vi = "Dán API Key Gemini / OpenRouter (không bắt buộc nếu dùng Local Bridge)", ru = "Ключ Gemini / OpenRouter (необязательно для моста)", es = "Pega clave Gemini / OpenRouter (opcional)", pt = "Cole chave Gemini / OpenRouter (opcional)", id = "Tempel kunci Gemini / OpenRouter (opsional)", th = "วางคีย์ Gemini / OpenRouter (ไม่บังคับถ้าใช้ Bridge)", zh = "粘贴 Gemini / OpenRouter 密钥 (本地桥接可留空)", tr = "Gemini / OpenRouter anahtarı yapıştır (isteğe bağlı)", tl = "I-paste ang Gemini / OpenRouter key (opsyonal)" }
	T["Pause"] = { vi = "Tạm dừng", ru = "Пауза", es = "Pausar", pt = "Pausar", id = "Jeda", th = "หยุดพัก", zh = "暂停", tr = "Duraklat", tl = "I-pause" }
	T["Per-Boss Loadout & Robo Party"] = { vi = "Trang bị Riêng từng Boss & Robo Party", ru = "Снаряжение для боссов и Робо-Пати", es = "Equipo por Jefe y Robo Party", pt = "Equipamento por Chefe e Robo Party", id = "Set per Bos & Robo Party", th = "ตั้งค่าอุปกรณ์รายบอสและ Robo Party", zh = "分首领配装与机甲派对", tr = "Boss Bazlı Ekipman ve Robo Parti", tl = "Loadout bawat Boss at Robo Party" }
	T["Ping Discord User ID"] = { vi = "Tag (Ping) ID Discord", ru = "Упоминать Discord ID (Ping)", es = "Mencionar Discord User ID", pt = "Marcar Discord User ID", id = "Tag ID Pengguna Discord", th = "แท็กแจ้งเตือน Discord ID", zh = "在推送中 @Discord 用户", tr = "Discord Kullanıcı ID Etiketle", tl = "I-ping ang Discord ID" }
	T["Ping Watchdog Threshold (ms)"] = { vi = "Ngưỡng Cảnh báo Ping Cao (ms)", ru = "Порог пинга Watchdog (мс)", es = "Umbral de Ping (ms)", pt = "Limite de Ping (ms)", id = "Batas Peringatan Ping (ms)", th = "เกณฑ์เตือนปิงสูง (ms)", zh = "高延迟警戒阈值 (毫秒)", tr = "Ping İzleyici Eşiği (ms)", tl = "Ping Watchdog Threshold (ms)" }
	T["Planter & Nectar Focus"] = { vi = "Ưu tiên Chậu & Nectar", ru = "Плантеры и Нектар", es = "Macetas y Néctar", pt = "Vasos e Néctar", id = "Fokus Planter & Nektar", th = "เน้นกระถางและน้ำหวาน", zh = "种植盆与花蜜优先", tr = "Saksı ve Nektar Odaklı", tl = "Pokus sa Planter at Nectar" }
end)(I18N_EXACT) end
do (function(T)
	T["Planter Cycles (1-5) & Monthly Rewards"] = { vi = "Chu kỳ Chậu cây (1-5) & Quà Tháng", ru = "Циклы плантеров (1-5) и Награды", es = "Ciclos de Macetas (1-5) y Mensual", pt = "Ciclos de Vasos (1-5) e Mensais", id = "Siklus Planter (1-5) & Hadiah Bulanan", th = "รอบปลูกกระถาง (1-5) & รางวัลรายเดือน", zh = "种植盆循环 (1-5) 与月度组合奖励", tr = "Saksı Döngüleri (1-5) ve Aylık Ödüller", tl = "Planter Cycles (1-5) at Buwanang Gantimpala" }
	T["Planter Settings"] = { vi = "Cài đặt Chậu cây", ru = "Настройки плантеров", es = "Ajustes de Macetas", pt = "Config. de Vasos", id = "Pengaturan Planter", th = "ตั้งค่ากระถาง", zh = "种植盆设置", tr = "Saksı Ayarları", tl = "Setting ng Planter" }
	T["Planter Type"] = { vi = "Loại Chậu cây (Planter)", ru = "Тип плантера", es = "Tipo de Maceta", pt = "Tipo de Vaso", id = "Jenis Planter", th = "ชนิดของกระถาง", zh = "种植盆类型", tr = "Saksı Türü", tl = "Uri ng Planter" }
	T["Planters"] = { vi = "Chậu cây", ru = "Плантеры", es = "Macetas", pt = "Vasos", id = "Planter", th = "กระถาง", zh = "种植盆", tr = "Saksılar", tl = "Mga Planter" }
	T["Planters & Nectar Condenser"] = { vi = "Chậu cây & Máy Cô đặc Nectar", ru = "Плантеры и Конденсатор нектара", es = "Macetas y Condensador de Néctar", pt = "Vasos e Condensador de Néctar", id = "Planter & Kondensor Nektar", th = "กระถาง & เครื่องกลั่นน้ำหวาน", zh = "种植盆与花蜜浓缩器", tr = "Saksılar ve Nektar Yoğunlaştırıcı", tl = "Mga Planter at Nectar Condenser" }
	T["Planters Only"] = { vi = "Chỉ mua Chậu cây", ru = "Только плантеры", es = "Solo Macetas", pt = "Apenas Vasos", id = "Hanya Planter", th = "เฉพาะกระถาง", zh = "仅购买种植盆", tr = "Yalnızca Saksılar", tl = "Planters Lang" }
	T["Plants Manual Slots 1-3 (auto-disables Auto Balance Nectar when enabled)."] = { vi = "Trồng theo Ô Thủ công 1-3 (tự động tắt Cân bằng Nectar khi bật).", ru = "Сажает вручную настроенные слоты 1-3 (автоотключает авто-баланс нектара).", es = "Planta las Ranuras Manuales 1-3 (desactiva Auto Equilibrar Néctar).", pt = "Planta os Slots Manuais 1-3 (desativa Auto Equilibrar Néctar).", id = "Menanam Slot Manual 1-3 (mematikan Auto Balance Nektar saat aktif).", th = "ปลูกกระถางตามช่องตั้งเอง 1-3 (ปิดระบบบาลานซ์น้ำหวานอัตโนมัติทันที)", zh = "按照手动设置的 1-3 号槽位放置种植盆（开启时会自动关闭智能平衡）。", tr = "Manuel 1-3 yuvalarını eker (açıldığında Otomatik Nektar Dengeyi kapatır).", tl = "Itinatanim ang Manual Slots 1-3 (pinapatay ang Auto Balance Nectar)." }
	T["Player & Performance"] = { vi = "Nhân vật & Tối ưu Hiệu năng", ru = "Персонаж и Производительность", es = "Jugador y Rendimiento", pt = "Jogador e Desempenho", id = "Pemain & Performa", th = "ตัวละคร & เพิ่มความลื่น FPS", zh = "角色移动与性能优化", tr = "Oyuncu ve Performans", tl = "Manlalaro at Bilis" }
	T["Pollen"] = { vi = "Hút Phấn", ru = "Пыльца", es = "Polen", pt = "Pólen", id = "Serbuk Sari", th = "เกสรดอกไม้", zh = "采花粉", tr = "Polen", tl = "Pollen" }
	T["Portuguese"] = { vi = "Tiếng Bồ Đào Nha", ru = "Португальский", es = "Portugués", pt = "Português", id = "Bahasa Portugis", th = "โปรตุเกส", zh = "葡萄牙语 (Português)", tr = "Portekizce", tl = "Portuguese" }
	T["Precise Crosshair"] = { vi = "Tâm ngắm Precise", ru = "Прицел Precise", es = "Mira Precise", pt = "Mira Precise", id = "Kekeran Precise", th = "จุดเล็ง Precise", zh = "精准标靶 (普通)", tr = "Precise Nişangah", tl = "Precise Crosshair" }
	T["Precise Crosshair (Gifted)"] = { vi = "Tâm ngắm Precise (Gifted)", ru = "Прицел Precise (Gifted)", es = "Mira Precise (Gifted)", pt = "Mira Precise (Gifted)", id = "Kekeran Precise (Gifted)", th = "จุดเล็ง Precise (Gifted)", zh = "精准标靶 (天赋)", tr = "Precise Nişangah (Gifted)", tl = "Precise Crosshair (Gifted)" }
	T["Precise Crosshair Convert %"] = { vi = "Xả túi tại Tâm ngắm Precise ở %", ru = "Конверт на прицеле при %", es = "Convertir en Mira Precise al %", pt = "Converter na Mira Precise em %", id = "Konversi di Kekeran di %", th = "แปลงน้ำผึ้งบนเป้า Precise ที่ %", zh = "站在精准靶心转换的背包 %", tr = "Precise Nişangahta Dönüştür %", tl = "Precise Crosshair Convert %" }
	T["Precise Crosshair Stay %"] = { vi = "Đứng giữ Tâm ngắm Precise ở %", ru = "Стоять на прицеле при %", es = "Mantener Mira Precise al %", pt = "Ficar na Mira Precise em %", id = "Diam di Kekeran di %", th = "ค้างบนเป้า Precise เพื่อแปลงที่ %", zh = "触发在精准靶心等待的背包 %", tr = "Precise Nişangahta Kal %", tl = "Precise Crosshair Stay %" }
	T["Preset Slot"] = { vi = "Chọn Bộ lưu (Slot)", ru = "Слот пресета", es = "Ranura de Perfil", pt = "Slot do Perfil", id = "Slot Preset", th = "ช่องพรีเซ็ต", zh = "预设槽位", tr = "Set Yuvası", tl = "Slot ng Preset" }
	T["Press LeftControl to toggle the interface."] = { vi = "Nhấn LeftControl để ẩn/hiện giao diện.", ru = "Нажмите LeftControl для скрытия меню.", es = "Pulsa LeftControl para ocultar.", pt = "Pressione LeftControl para ocultar.", id = "Tekan LeftControl untuk buka/tutup UI.", th = "กด LeftControl เพื่อซ่อน/แสดงเมนู", zh = "按 LeftControl 键显示或隐藏界面。", tr = "Arayüz için LeftControl tuşuna basın.", tl = "Pindutin ang LeftControl para i-toggle ang UI." }
	T["Preview Donatable Stickers"] = { vi = "Xem trước Sticker Sẽ dùng (Chạy thử)", ru = "Предпросмотр стикеров", es = "Vista Previa de Stickers", pt = "Prévia de Adesivos", id = "Pratinjau Stiker Tersedia", th = "ดูตัวอย่างสติกเกอร์ที่จะเติม", zh = "预览即将使用的贴纸或门票", tr = "Kullanılacak Çıkartmaları Önizle", tl = "Silipin ang Ido-donate na Stickers" }
	T["Primary Field"] = { vi = "Bãi Chính", ru = "Основное поле", es = "Campo Principal", pt = "Campo Principal", id = "Ladang Utama", th = "ทุ่งหลัก", zh = "主刷花田", tr = "Birincil Tarla", tl = "Pangunahing Field" }
	T["Prioritize Level Over Rarity"] = { vi = "Ưu tiên Cấp Nấm Cao hơn Độ hiếm", ru = "Уровень важнее редкости", es = "Priorizar Nivel sobre Rareza", pt = "Priorizar Nível sobre Raridade", id = "Utamakan Level dari Kelangkaan", th = "เน้นเลเวลมากกว่าความหายาก", zh = "等级优先级高于稀有度", tr = "Seviyeyi Nadirlikten Üstün Tut", tl = "Unahin ang Level kaysa Rarity" }
	T["Prioritize Monthly Reward Planter Combos"] = { vi = "Ưu tiên Combo Quà Tháng Chậu cây", ru = "Приоритет месячных комбо", es = "Priorizar Combos Mensuales", pt = "Priorizar Combos Mensais", id = "Utamakan Kombo Bulanan", th = "เน้นคอมโบกระถางรางวัลรายเดือน", zh = "优先组合月度保底奖励种植盆", tr = "Aylık Ödül Saksılarını Önceliklendir", tl = "Unahin ang Monthly Reward Combos" }
	T["Prioritize farming these fields whenever they have an active field boost."] = { vi = "Ưu tiên qua farm các bãi này bất cứ khi nào bãi đó có hiệu ứng Field Boost.", ru = "Приоритетно фармить эти поля, пока на них действует Field Boost.", es = "Prioriza farmear estos campos siempre que tengan un boost activo.", pt = "Prioriza farmar estes campos sempre que tiverem um boost ativo.", id = "Prioritaskan farm ladang ini setiap kali ada efek Field Boost aktif.", th = "ให้ความสำคัญกับการฟาร์มทุ่งเหล่านี้ทันทีที่มีบัฟ Field Boost ทำงานอยู่", zh = "每当勾选的花田存在 Field Boost 增益时，自动优先切换过去采集。", tr = "Bu tarlalarda aktif bir boost varken farmlamaya öncelik verir.", tl = "Inuuna ang pag-farm sa mga field na ito kapag may aktibong field boost." }
	T["Prioritizes Token Link clusters, expiring buff tokens, and smooth sweep paths."] = { vi = "Ưu tiên Token Link gần nhiều token, cứu token buff sắp biến mất và đi theo lộ trình mượt.", ru = "Выбирает Token Link в скоплениях, спасает исчезающие баффы и сглаживает маршрут.", es = "Prioriza grupos de Token Link, buffs por expirar y rutas suaves.", pt = "Prioriza grupos de Token Link, buffs expirando e rotas suaves.", id = "Memprioritaskan Token Link di kerumunan dan buff yang hampir hilang.", th = "ให้ความสำคัญ Token Link ใกล้กลุ่มโทเค็นและช่วยเก็บโทเค็นบัฟที่ใกล้หมดเวลา", zh = "优先拾取密集区的 Token Link、即将消失的增益令牌，并保持平滑路线。", tr = "Token Link kümelerini ve süresi dolan güçlendirmeleri önceliklendirir.", tl = "Inuuna ang Token Link clusters at naglalahong buff tokens." }
	T["Prioritizes fields with incomplete pollen badges when no quest/boost overrides."] = { vi = "Ưu tiên qua các bãi chưa hoàn thành huy hiệu phấn khi không vướng nhiệm vụ hay boost.", ru = "Приоритет полям с незавершёнными значками пыльцы, если нет квестов или бустов.", es = "Prioriza campos con insignias de polen incompletas si no hay misiones/boosts.", pt = "Prioriza campos com insígnias de pólen incompletas sem missões/boosts.", id = "Prioritaskan ladang dengan lencana belum selesai saat tidak ada misi/boost.", th = "เน้นฟาร์มทุ่งที่เหรียญตราเกสรยังไม่ครบเมื่อไม่มีเควสต์หรือบูสต์แทรก", zh = "没有更高优先级的任务或增幅时，自动优先刷尚未完成徽章的花田。", tr = "Görev veya boost yoksa tamamlanmamış polen rozetli tarlalara öncelik verir.", tl = "Inuuna ang mga field na di pa tapos ang pollen badges kapag walang quest/boost." }
	T["Priority"] = { vi = "Ưu tiên", ru = "Приоритет", es = "Prioridad", pt = "Prioridade", id = "Prioritas", th = "ลำดับสำคัญ", zh = "优先级", tr = "Öncelik", tl = "Prayoridad" }
	T["Priority Preset"] = { vi = "Mẫu ưu tiên", ru = "Профиль приоритетов", es = "Perfil de Prioridad", pt = "Perfil de Prioridade", id = "Preset Prioritas", th = "พรีเซ็ตลำดับสำคัญ", zh = "优先级预设", tr = "Öncelik Ön Ayarı", tl = "Preset ng Prayoridad" }
	T["Priority Puffshroom Fields"] = { vi = "Bãi Nấm Puffshroom Ưu tiên", ru = "Приоритетные поля для грибов", es = "Campos Prioritarios Puffshroom", pt = "Campos Prioritários Puffshroom", id = "Ladang Prioritas Puffshroom", th = "ทุ่งพัฟชรูมสำคัญก่อน", zh = "优先前往刷烟雾蘑菇的花田", tr = "Öncelikli Puffshroom Tarlaları", tl = "Prayoridad na Puffshroom Fields" }
	T["Profiler & Diagnostics"] = { vi = "Phân tích & Chẩn đoán Phiên", ru = "Профайлер и Диагностика", es = "Perfilador y Diagnóstico", pt = "Perfilador e Diagnóstico", id = "Profiler & Diagnostik", th = "วิเคราะห์เซสชันและปัญหา", zh = "性能分析与瓶颈诊断", tr = "Profilleyici ve Tanılama", tl = "Profiler at Diagnostics" }
	T["Puffshroom"] = { vi = "Nấm Puffshroom", ru = "Пуффшрум", es = "Puffshroom", pt = "Puffshroom", id = "Puffshroom", th = "พัฟชรูม", zh = "烟雾蘑菇", tr = "Puffshroom", tl = "Puffshroom" }
	T["Puffshroom Farming"] = { vi = "Farm Nấm Puffshroom", ru = "Фарм Пуффшрумов", es = "Farmeo de Puffshrooms", pt = "Farm de Puffshroom", id = "Farm Puffshroom", th = "ฟาร์มเห็ดพัฟชรูม", zh = "收集烟雾蘑菇", tr = "Puffshroom Farm", tl = "Puffshroom Farm" }
	T["Puffshroom Level Priority"] = { vi = "Ưu tiên Cấp độ Puffshroom", ru = "Приоритет уровня грибов", es = "Prioridad de Nivel Puffshroom", pt = "Prioridade de Nível Puffshroom", id = "Prioritas Level Puffshroom", th = "ลำดับเลเวลพัฟชรูม", zh = "烟雾蘑菇等级顺序", tr = "Puffshroom Seviye Önceliği", tl = "Prayoridad sa Puffshroom Level" }
	T["Puffshroom Min Time Left (sec)"] = { vi = "Thời gian Nấm còn tối thiểu (giây)", ru = "Мин. остаток времени гриба (с)", es = "Tiempo Mín. de Puffshroom (s)", pt = "Tempo Mín. de Puffshroom (s)", id = "Sisa Waktu Min Puffshroom (dtk)", th = "เวลาเห็ดเหลือขั้นต่ำ (วินาที)", zh = "响应蘑菇最低剩余时间 (秒)", tr = "Puffshroom Kalan Süre (sn)", tl = "Natitirang Oras ng Puffshroom (sec)" }
	T["Puffshroom Rarity Priority"] = { vi = "Ưu tiên Độ hiếm Puffshroom", ru = "Приоритет редкости грибов", es = "Prioridad de Rareza Puffshroom", pt = "Prioridade de Raridade Puffshroom", id = "Prioritas Kelangkaan Puffshroom", th = "ลำดับความหายากพัฟชรูม", zh = "烟雾蘑菇稀有度顺序", tr = "Puffshroom Nadirlik Önceliği", tl = "Prayoridad sa Puffshroom Rarity" }
	T["Puffshrooms"] = { vi = "Nấm Puffshrooms", ru = "Пуффшрумы (Грибы)", es = "Puffshrooms", pt = "Puffshrooms", id = "Puffshroom", th = "เห็ดพัฟชรูม", zh = "烟雾蘑菇 (Puffshroom)", tr = "Puffshroomlar", tl = "Mga Puffshroom" }
	T["Purchases selected affordable bundles in Dapper Bear Shop."] = { vi = "Mua các gói đang đủ khả năng trong Cửa hàng Dapper Bear.", ru = "Покупает выбранные доступные наборы в магазине Dapper Bear.", es = "Compra los paquetes seleccionados disponibles en la tienda de Dapper Bear.", pt = "Compra os pacotes selecionados disponíveis na loja do Dapper Bear.", id = "Membeli paket terpilih yang terjangkau di Toko Dapper Bear.", th = "ซื้อแพ็กเกจที่เลือกและมีงบพอในร้าน Dapper Bear อัตโนมัติ", zh = "自动购买 Dapper 熊商店内选定且资源充足的礼包。", tr = "Dapper Bear Mağazasında seçili uygun paketleri satın alır.", tl = "Binibili ang napiling abot-kayang bundles sa Dapper Bear Shop." }
	T["Quest > Boost > Dupe > Selected"] = { vi = "Nhiệm vụ > Boost > Dupe > Bãi chọn", ru = "Квест > Буст > Dupe > Выбранное", es = "Misión > Boost > Dupe > Elegido", pt = "Missão > Boost > Dupe > Escolhido", id = "Misi > Boost > Dupe > Dipilih", th = "เควสต์ > บูสต์ > Dupe > ที่เลือก", zh = "任务 > 增幅 > 复制 > 自选田", tr = "Görev > Boost > Dupe > Seçili", tl = "Misyon > Boost > Dupe > Napili" }
	T["Quest Focus"] = { vi = "Ưu tiên Nhiệm vụ", ru = "Фокус на квестах", es = "Enfoque en Misiones", pt = "Foco em Missões", id = "Fokus Misi", th = "เน้นทำเควสต์", zh = "任务优先", tr = "Görev Odaklı", tl = "Pokus sa Misyon" }
	T["Quest Priority & Task Types"] = { vi = "Thứ tự Nhiệm vụ & Loại Yêu cầu", ru = "Приоритет квестов и Типы задач", es = "Prioridad y Tipos de Misión", pt = "Prioridade e Tipos de Missão", id = "Prioritas Misi & Jenis Tugas", th = "ลำดับเควสต์และประเภทภารกิจ", zh = "任务发布者与任务类型优先级", tr = "Görev Önceliği ve Türleri", tl = "Prayoridad at Uri ng Misyon" }
	T["Quest Settings"] = { vi = "Cài đặt Nhiệm vụ", ru = "Настройки квестов", es = "Ajustes de Misiones", pt = "Config. de Missões", id = "Pengaturan Misi", th = "ตั้งค่าเควสต์", zh = "任务设置", tr = "Görev Ayarları", tl = "Setting ng Misyon" }
	T["Question for AI (Optional)"] = { vi = "Câu hỏi gửi AI (Không bắt buộc)", ru = "Вопрос для ИИ (Необязательно)", es = "Pregunta para la IA (Opcional)", pt = "Pergunta para IA (Opcional)", id = "Pertanyaan untuk AI (Opsional)", th = "คำถามถึง AI (ไม่บังคับ)", zh = "向 AI 提问的内容 (可选)", tr = "AI İçin Soru (İsteğe Bağlı)", tl = "Tanong para sa AI (Opsyonal)" }
	T["Quests"] = { vi = "Nhiệm vụ", ru = "Квесты", es = "Misiones", pt = "Missões", id = "Misi", th = "เควสต์", zh = "任务", tr = "Görevler", tl = "Mga Misyon" }
	T["Quests & Combat"] = { vi = "Nhiệm vụ & Chiến đấu", ru = "Квесты и Бой", es = "Misiones y Combate", pt = "Missões e Combate", id = "Misi & Tempur", th = "เควสต์และการต่อสู้", zh = "任务与战斗", tr = "Görevler ve Savaş", tl = "Misyon at Laban" }
	T["Quests & Quest Mobs / Toys"] = { vi = "Nhiệm vụ & Quái/Đồ chơi NV", ru = "Квесты и Квест-мобы / Игрушки", es = "Misiones y Mobs / Juguetes", pt = "Missões e Mobs / Brinquedos", id = "Misi & Mob / Mainan Misi", th = "เควสต์ & มอนเควสต์ / ของเล่น", zh = "任务系统与任务怪/玩具交互", tr = "Görevler ve Görev Mob/Oyuncakları", tl = "Mga Misyon at Quest Mob / Laruan" }
	T["Quick Actions"] = { vi = "Thao tác Nhanh", ru = "Быстрые действия", es = "Acciones Rápidas", pt = "Ações Rápidas", id = "Aksi Cepat", th = "คำสั่งด่วน", zh = "快捷控制", tr = "Hızlı İşlemler", tl = "Mabilis na Aksyon" }
	T["Quick Equip Accessory"] = { vi = "Đeo nhanh Phụ kiện / Balo", ru = "Быстро надеть аксессуар", es = "Equipar Accesorio Rápido", pt = "Equipar Acessório Rápido", id = "Pasang Aksesori Cepat", th = "สวมใส่อุปกรณ์เสริมด่วน", zh = "快速装备背包/腰带等配件", tr = "Hızlı Aksesuar Kuşan", tl = "Mabilis na Pagsuot ng Accessory" }
	T["Quick Equip Collector"] = { vi = "Đeo nhanh Gậy thu mật (Collector)", ru = "Быстро надеть инструмент", es = "Equipar Colector Rápido", pt = "Equipar Coletor Rápido", id = "Pasang Pengumpul Cepat", th = "สวมใส่อาวุธเก็บน้ำผึ้งด่วน", zh = "快速切换采集器工具", tr = "Hızlı Toplayıcı Kuşan", tl = "Mabilis na Pagsuot ng Collector" }
	T["Quick Equip Mask"] = { vi = "Đeo nhanh Mặt nạ (Mask)", ru = "Быстро надеть маску", es = "Equipar Máscara Rápido", pt = "Equipar Máscara Rápido", id = "Pasang Masker Cepat", th = "สวมใส่หน้ากากด่วน", zh = "快速切换佩戴面具", tr = "Hızlı Maske Kuşan", tl = "Mabilis na Pagsuot ng Mask" }
	T["Quick Start (Farm + Quests)"] = { vi = "Chạy Nhanh (Farm + Nhiệm vụ)", ru = "Быстрый старт (Фарм + Квесты)", es = "Inicio Rápido (Farm + Misiones)", pt = "Início Rápido (Farm + Missões)", id = "Mulai Cepat (Farm + Misi)", th = "เริ่มด่วน (ฟาร์ม + เควสต์)", zh = "一键启动 (采集 + 任务)", tr = "Hızlı Başlat (Farm + Görev)", tl = "Mabilisang Simula" }
	T["Quick Start Ready"] = { vi = "Sẵn sàng chạy nhanh", ru = "Быстрый старт готов", es = "Inicio Rápido Listo", pt = "Início Rápido Pronto", id = "Mulai Cepat Siap", th = "พร้อมเริ่มใช้งานด่วน", zh = "快捷启动已就绪", tr = "Hızlı Başlat Hazır", tl = "Handa na ang Quick Start" }
	T["Quick Start: Safe Farm & Convert"] = { vi = "Chạy Nhanh: Farm & Xả Mật An Toàn", ru = "Быстрый старт: Фарм + Конверт", es = "Inicio Rápido: Farm y Conversión", pt = "Início Rápido: Farm e Conversão", id = "Mulai Cepat: Farm & Konversi Aman", th = "เริ่มด่วน: ฟาร์ม & แปลงน้ำผึ้งปลอดภัย", zh = "一键启动：安全自动采集与产蜜", tr = "Hızlı Başlat: Güvenli Farm ve Dönüşüm", tl = "Mabilisang Simula: Ligtas na Farm" }
	T["Quickly switch all task priorities for your current goal."] = { vi = "Đổi nhanh toàn bộ thứ tự ưu tiên tác vụ theo mục tiêu hiện tại của bạn.", ru = "Быстро переключает все приоритеты задач под выбранную цель.", es = "Cambia rápidamente todas las prioridades según tu objetivo actual.", pt = "Altera rapidamente todas as prioridades de tarefas para seu objetivo.", id = "Mengganti semua prioritas tugas dengan cepat sesuai tujuanmu.", th = "สลับลำดับความสำคัญทั้งหมดอย่างรวดเร็วตามเป้าหมายปัจจุบัน", zh = "一键切换整套任务优先级方案以匹配当前发育目标。", tr = "Mevcut hedefinize göre tüm görev önceliklerini hızla değiştirir.", tl = "Mabilisang pinapalitan ang lahat ng prayoridad ayon sa iyong layunin." }
	T["RBC Drive Bundle"] = { vi = "Gói Mua Drive RBC", ru = "Набор RBC Драйвов", es = "Paquete de Drives RBC", pt = "Pacote de Drives RBC", id = "Paket Drive RBC", th = "แพ็กเกจ Drive RBC", zh = "购买 RBC 驱动盘包类型", tr = "RBC Drive Paketi", tl = "RBC Drive Bundle" }
	T["RBC Preferred Hive Color"] = { vi = "Màu Tổ Ưu tiên trong RBC", ru = "Предпочитаемый цвет RBC", es = "Color de Colmena en RBC", pt = "Cor de Colmeia no RBC", id = "Warna Sarang RBC", th = "สีรังที่เน้นใน RBC", zh = "RBC 首选蜂巢颜色流派", tr = "RBC Tercih Edilen Kovan Rengi", tl = "Nais na Kulay sa RBC" }
	T["RBC Stop & Claim At Round (0 = Off)"] = { vi = "Dừng & Nhận quà RBC ở Vòng (0 = Tắt)", ru = "Стоп и награда на раунде (0 = Выкл)", es = "Detener y Reclamar Ronda (0 = Off)", pt = "Parar e Resgatar no Round (0 = Off)", id = "Berhenti & Klaim Ronde (0 = Mati)", th = "หยุดและรับรางวัลรอบที่ (0 = ปิด)", zh = "到达指定回合自动结算领奖 (0=不限)", tr = "Şu Turda Dur ve Ödül Al (0 = Kapalı)", tl = "Ihinto at Kunin sa Round (0 = Off)" }
	T["RBC Strategy Preset"] = { vi = "Chiến thuật Đánh RBC Mẫu", ru = "Пресет стратегии RBC", es = "Estrategia de RBC", pt = "Estratégia de RBC", id = "Preset Strategi RBC", th = "กลยุทธ์เล่น RBC", zh = "RBC 策略流派预设", tr = "RBC Strateji Seti", tl = "Preset ng Estratehiya sa RBC" }
	T["RBC Target Max Round"] = { vi = "Vòng RBC Mục tiêu Tối đa", ru = "Целевой макс. раунд RBC", es = "Ronda Máxima Objetivo RBC", pt = "Round Máximo Alvo RBC", id = "Target Ronde Maks RBC", th = "รอบสูงสุดเป้าหมาย RBC", zh = "RBC 目标冲击最高回合数", tr = "RBC Hedef Maks. Tur", tl = "Target na Pinakamataas na Round" }
	T["Random"] = { vi = "Ngẫu nhiên", ru = "Случайно", es = "Aleatorio", pt = "Aleatório", id = "Acak", th = "สุ่ม", zh = "随机翻牌", tr = "Rastgele", tl = "Random" }
	T["Rare"] = { vi = "Hiếm (Rare)", ru = "Редкий", es = "Raro", pt = "Raro", id = "Langka", th = "หายาก", zh = "稀有", tr = "Nadir", tl = "Rare" }
	T["Rare Items to Instant TP"] = { vi = "Vật phẩm hiếm để TP nhặt ngay", ru = "Редкие предметы для ТП", es = "Objetos Raros (TP Instant.)", pt = "Itens Raros (TP Instant.)", id = "Item Langka untuk TP Instan", th = "ของหายากสำหรับ TP เก็บทันที", zh = "瞬移拾取的稀有道具", tr = "Anında TP Nadir Eşyalar", tl = "Bihirang Item para i-TP" }
	T["Rare Tokens (Instant TP)"] = { vi = "Token Hiếm (TP Nhặt ngay)", ru = "Редкие токены (Мгнов. ТП)", es = "Tokens Raros (TP Instant.)", pt = "Tokens Raros (TP Instant.)", id = "Token Langka (TP Instan)", th = "โทเค็นหายาก (TP ทันที)", zh = "稀有令牌 (瞬移拾取)", tr = "Nadir Tokenler (Anında TP)", tl = "Bihirang Token (Instant TP)" }
	T["Red"] = { vi = "Đỏ", ru = "Красный", es = "Rojo", pt = "Vermelho", id = "Merah", th = "สีแดง", zh = "红色", tr = "Kırmızı", tl = "Pula" }
	T["Red Brick Field"] = { vi = "Bãi Gạch Đỏ", ru = "Красное кирпичное поле", es = "Campo Ladrillos Rojo", pt = "Campo Tijolos Vermelho", id = "Ladang Bata Merah", th = "ทุ่งอิฐแดง", zh = "红色砖块田", tr = "Kırmızı Tuğla Tarlası", tl = "Red Brick Field" }
	T["Red Field Mask"] = { vi = "Mặt nạ Bãi Đỏ", ru = "Маска для красных полей", es = "Máscara Campo Rojo", pt = "Máscara Campo Vermelho", id = "Masker Ladang Merah", th = "หน้ากากทุ่งสีแดง", zh = "红色花田专用面具", tr = "Kırmızı Tarla Maskesi", tl = "Maskara sa Red Field" }
	T["Red Hive Push (R20-25)"] = { vi = "Tổ Đỏ Leo Tầng (R20-25)", ru = "Красный пуш (R20-25)", es = "Colmena Roja (R20-25)", pt = "Colmeia Vermelha (R20-25)", id = "Hive Merah (R20-25)", th = "รังแดงไต่รอบ (R20-25)", zh = "红蜂冲层 (R20-25)", tr = "Kırmızı İtiş (R20-25)", tl = "Red Hive Push (R20-25)" }
	T["Redeem All Promo Codes"] = { vi = "Nhập Toàn bộ Giftcode BSS", ru = "Активировать все промокоды", es = "Canjear Todos los Códigos", pt = "Resgatar Todos os Códigos", id = "Tukar Semua Kode Promo", th = "กรอกโค้ดโปรโมชั่นทั้งหมดทันที", zh = "一键兑换全部有效游戏兑换码", tr = "Tüm Promosyon Kodlarını Kullan", tl = "I-redeem Lahat ng Promo Codes" }
	T["Refresh Flames (Heat/Stack)"] = { vi = "Làm mới Ngọn lửa (Heat/Stack)", ru = "Обновлять пламя (Heat/Stack)", es = "Refrescar Llamas (Heat/Stack)", pt = "Atualizar Chamas (Heat/Stack)", id = "Segarkan Api (Heat/Stack)", th = "รีเฟรชเปลวไฟ (Heat/Stack)", zh = "刷新火焰层数与热度", tr = "Alevleri Yenile (Heat/Stack)", tl = "I-refresh ang Flames" }
	T["Refresh Player List"] = { vi = "Làm mới Danh sách Người chơi", ru = "Обновить список игроков", es = "Actualizar Lista de Jugadores", pt = "Atualizar Lista de Jogadores", id = "Segarkan Daftar Pemain", th = "รีเฟรชรายชื่อผู้เล่น", zh = "刷新当前服务器玩家列表", tr = "Oyuncu Listesini Yenile", tl = "I-refresh ang Listahan ng Manlalaro" }
	T["Refresh Priority Queue"] = { vi = "Làm mới Bảng Hàng đợi Ưu tiên", ru = "Обновить очередь приоритета", es = "Actualizar Cola de Prioridad", pt = "Atualizar Fila de Prioridade", id = "Segarkan Antrean Prioritas", th = "รีเฟรชตารางลำดับงาน", zh = "刷新当前优先级队列显示", tr = "Öncelik Sırasını Yenile", tl = "I-refresh ang Priority Queue" }
	T["Refresh Safety Report"] = { vi = "Làm mới Báo cáo An toàn", ru = "Обновить отчёт защиты", es = "Actualizar Informe Seguridad", pt = "Atualizar Relatório Segurança", id = "Segarkan Laporan Keamanan", th = "รีเฟรชรายงานความปลอดภัย", zh = "刷新安全检测状态报告", tr = "Güvenlik Raporunu Yenile", tl = "I-refresh ang Safety Report" }
	T["Refresh list"] = { vi = "Làm mới danh sách", ru = "Обновить список", es = "Actualizar lista", pt = "Atualizar lista", id = "Segarkan daftar", th = "รีเฟรชรายการ", zh = "刷新列表", tr = "Listeyi yenile", tl = "I-refresh ang list" }
	T["Regular Mobs & Combat Gear"] = { vi = "Quái thường & Trang bị Đánh nhau", ru = "Обычные мобы и Снаряжение", es = "Mobs Normales y Equipo", pt = "Mobs Comuns e Equipamento", id = "Mob Biasa & Gear Tempur", th = "มอนทั่วไป & อุปกรณ์ต่อสู้", zh = "常规怪物与战斗装备切换", tr = "Normal Canavarlar ve Savaş Ekipmanı", tl = "Mga Regular na Mob at Gamit" }
end)(I18N_EXACT) end
do (function(T)
	T["Reject Unmatched Offers"] = { vi = "Từ chối Giao dịch Không khớp", ru = "Отклонять лишние офферы", es = "Rechazar Ofertas no Válidas", pt = "Recusar Ofertas Diferentes", id = "Tolak Penawaran Tidak Cocok", th = "ปฏิเสธข้อเสนอที่ไม่ตรงกัน", zh = "自动拒绝不匹配的交易请求", tr = "Eşleşmeyen Teklifleri Reddet", tl = "Tanggihan ang Maling Offer" }
	T["Remote (Instant)"] = { vi = "Từ xa (Kích hoạt ngay ngầm)", ru = "Удалённо (Мгновенно)", es = "Remoto (Instantáneo)", pt = "Remoto (Instantâneo)", id = "Remote (Instan)", th = "ทางไกล (กดทันทีเบื้องหลัง)", zh = "后台远程 (即时触发)", tr = "Uzaktan (Anında)", tl = "Remote (Agaran)" }
	T["Remote Activation Method"] = { vi = "Cách Kích hoạt Từ xa / Chạy đến", ru = "Метод активации объектов", es = "Método de Activación Remota", pt = "Método de Ativação Remota", id = "Metode Aktivasi Remote", th = "วิธีเปิดใช้งาน Toy / ตู้ / เควสต์", zh = "功能触发方式 (步行/后台远程)", tr = "Uzaktan Tetikleme Yöntemi", tl = "Paraan ng Remote Activation" }
	T["Remote Activation Mode"] = { vi = "Chế độ kích hoạt Remote", ru = "Режим активации объектов", es = "Modo de Activación Remota", pt = "Modo de Ativação Remota", id = "Mode Aktivasi Remote", th = "โหมดเปิดใช้งาน Toy/Remote", zh = "远程触发模式", tr = "Uzaktan Tetikleme Modu", tl = "Remote Activation Mode" }
	T["Renders lightweight 3D markers in Workspace showing your active Saturator/Mark anchor & field center."] = { vi = "Hiển thị điểm đánh dấu 3D siêu nhẹ ngay tại vị trí neo Saturator & tâm bãi đang farm.", ru = "Показывает лёгкие 3D-маркеры активного якоря Saturator/Mark и центра поля.", es = "Muestra marcadores 3D ligeros del ancla Saturator/Mark y centro del campo.", pt = "Mostra marcadores 3D leves da âncora Saturator/Mark e centro do campo.", id = "Menampilkan penanda 3D ringan untuk jangkar Saturator/Mark & pusat ladang.", th = "แสดงจุดมาร์กเกอร์ 3D แบบเบาสำหรับจุดตั้ง Saturator/Mark และกลางทุ่ง", zh = "在游戏世界内渲染轻量级 3D 标记，直观展示当前锚点与花田中心。", tr = "Çalışma alanında aktif Saturator/Mark çapasını ve tarla merkezini 3D gösterir.", tl = "Nagpapakita ng magaan na 3D markers ng aktibong Saturator anchor at gitna ng field." }
	T["Reorder Individual Task"] = { vi = "Đổi Thứ tự Từng Tác vụ", ru = "Порядок отдельных задач", es = "Reordenar Tarea Individual", pt = "Reordenar Tarefa Individual", id = "Atur Ulang Tugas", th = "จัดลำดับงานแต่ละรายการ", zh = "微调单个任务顺序", tr = "Tekil Görevi Yeniden Sırala", tl = "Baguhin ang Ayos ng Task" }
	T["Require Gifted"] = { vi = "Bắt buộc Phải là Ong Gifted", ru = "Требовать Одарённую (Gifted)", es = "Requerir Gifted", pt = "Exigir Gifted", id = "Wajib Gifted", th = "ต้องเป็นผึ้ง Gifted เท่านั้น", zh = "要求必须洗出闪光 (Gifted)", tr = "Gifted Gereksin", tl = "Kailangan ay Gifted" }
	T["Require Max Bubble Bloat For Balloon Convert"] = { vi = "Chờ Đầy Bubble Bloat trước khi Xả Bóng", ru = "Ждать макс. Bubble Bloat для шара", es = "Esperar Max Bubble Bloat", pt = "Exigir Max Bubble Bloat", id = "Tunggu Max Bubble Bloat", th = "รอ Bubble Bloat เต็มก่อนแปลงลูกโป่ง", zh = "需要满泡泡膨胀层数后再转换气球", tr = "Balon İçin Maks. Bubble Bloat Gerekli", tl = "Kailangan Max Bubble Bloat Bago Convert" }
	T["Reset Default Priorities"] = { vi = "Khôi phục Ưu tiên Mặc định", ru = "Сбросить приоритеты", es = "Restablecer Prioridades", pt = "Restaurar Prioridades", id = "Reset Prioritas Default", th = "คืนค่าลำดับความสำคัญเริ่มต้น", zh = "恢复默认任务优先级队列", tr = "Varsayılan Öncelikleri Sıfırla", tl = "I-reset ang Default Priorities" }
	T["Reset Session Profiler"] = { vi = "Đặt lại Profiler Phiên", ru = "Сбросить профайлер сессии", es = "Reiniciar Perfilador", pt = "Resetar Perfilador da Sessão", id = "Reset Profiler Sesi", th = "รีเซ็ตตัววิเคราะห์เซสชัน", zh = "重置当前会话分析", tr = "Oturum Profilleyicisini Sıfırla", tl = "I-reset ang Session Profiler" }
	T["Reset When Converting (If Far From Hive)"] = { vi = "Nhân vật Tự hồi sinh khi Xả (Nếu ở quá xa)", ru = "Ресет при конверте (если далеко)", es = "Reiniciar al Convertir (Lejos)", pt = "Resetar ao Converter (Longe)", id = "Reset Karakter saat Jauh", th = "รีเซ็ตตัวละครเมื่อกลับรัง (ถ้าไกล)", zh = "远离蜂巢时直接重开回巢产蜜", tr = "Uzaktaysa Dönüşümde Sıfırla", tl = "I-reset Kapag Magko-convert (Kung Malayo)" }
	T["Restores recommended default tiers and sub-order."] = { vi = "Khôi phục lại tầng ưu tiên và thứ tự chuẩn mặc định ban đầu.", ru = "Восстанавливает рекомендуемые уровни приоритета и порядок по умолчанию.", es = "Restablece los niveles y orden recomendados por defecto.", pt = "Restaura os níveis e ordem padrão recomendados.", id = "Mengembalikan tingkat prioritas dan urutan bawaan yang disarankan.", th = "คืนค่าลำดับชั้นและลำดับย่อยเริ่มต้นที่แนะนำ", zh = "将所有任务的优先级分层与先后顺序重置为官方推荐默认值。", tr = "Önerilen varsayılan öncelik seviyelerini ve sırasını geri yükler.", tl = "Ibinabalik ang inirekomendang default tiers at pagkakasunud-sunod." }
	T["Resume"] = { vi = "Tiếp tục", ru = "Продолжить", es = "Reanudar", pt = "Retomar", id = "Lanjut", th = "ทำต่อ", zh = "继续", tr = "Devam", tl = "Ituloy" }
	T["Retro Brick Field"] = { vi = "Bãi Gạch Retro", ru = "Кирпичное поле (Retro)", es = "Campo de Ladrillos Retro", pt = "Campo de Tijolos Retro", id = "Lapangan Bata Retro", th = "ทุ่งอิฐ Retro", zh = "复古砖块花田", tr = "Retro Tuğla Alanı", tl = "Retro Brick Field" }
	T["Retro Swarm Challenge"] = { vi = "Thử thách Retro Swarm", ru = "Ретро Рой (Retro Challenge)", es = "Desafío Retro Swarm", pt = "Desafio Retro Swarm", id = "Tantangan Retro Swarm", th = "ภารกิจ Retro Swarm", zh = "复古蜂群挑战 (Retro Challenge)", tr = "Retro Sürü Mücadelesi", tl = "Retro Swarm Challenge" }
	T["Reversible performance optimization (turn OFF to restore visuals)."] = { vi = "Tối ưu hiệu năng an toàn, có thể khôi phục (tắt đi để hiện lại hình ảnh).", ru = "Обратимая оптимизация производительности (выключите для возврата графики).", es = "Optimización de rendimiento reversible (apaga para restaurar gráficos).", pt = "Otimização de desempenho reversível (desative para restaurar visuais).", id = "Optimasi performa aman yang bisa dibalikkan (matikan untuk pulihkan visual).", th = "ลดเอฟเฟกต์เพิ่ม FPS แบบย้อนกลับได้ (ปิดสวิตช์เพื่อคืนภาพเดิม)", zh = "可逆基础性能优化（关闭开关即可完整恢复原本画质）。", tr = "Geri alınabilir performans iyileştirmesi (görseller için KAPATIN).", tl = "Maibabalik na pagpapabilis ng laro (i-OFF para ibalik ang graphics)." }
	T["Reversible ultra low-detail mode (turn OFF to restore visuals)."] = { vi = "Chế độ siêu nhẹ ẩn tối đa chi tiết thừa (tắt đi để khôi phục hình ảnh).", ru = "Обратимый режим ультра-низкой детализации (выключите для возврата).", es = "Modo ultra bajo detalle reversible (apaga para restaurar gráficos).", pt = "Modo ultra baixo detalhe reversível (desative para restaurar visuais).", id = "Mode detail super rendah yang bisa dibalikkan (matikan untuk pulihkan).", th = "โหมดลดรายละเอียดระดับสูงสุดแบบย้อนกลับได้ (ปิดเพื่อคืนค่าเดิม)", zh = "可逆极限低画质模式（关闭即可恢复所有材质和场景细节）。", tr = "Geri alınabilir ultra düşük detay modu (görseller için KAPATIN).", tl = "Maibabalik na ultra low-detail mode (i-OFF para ibalik ang visuals)." }
	T["Reversibly hides other player characters to reduce lag."] = { vi = "Tạm ẩn nhân vật của người chơi khác để giảm giật lag (tắt để hiện lại).", ru = "Временно скрывает персонажей других игроков для снижения лагов.", es = "Oculta temporalmente a otros jugadores para reducir el lag.", pt = "Oculta outros jogadores temporariamente para reduzir o lag.", id = "Menyembunyikan karakter pemain lain sementara untuk mengurangi lag.", th = "ซ่อนตัวละครของผู้เล่นอื่นชั่วคราวเพื่อลดอาการแล็ก", zh = "可逆隐藏同服其他玩家角色外观以减轻卡顿。", tr = "Kasmayı azaltmak için diğer oyuncuları geçici olarak gizler.", tl = "Pansamantalang itinatago ang ibang player para mabawasan ang lag." }
	T["Robo Bear Challenge (RBC)"] = { vi = "Thử thách Robo Bear (RBC)", ru = "Испытание Робо-Медведя (RBC)", es = "Desafío Robo Bear (RBC)", pt = "Desafio Robo Bear (RBC)", id = "Tantangan Robo Bear (RBC)", th = "ภารกิจ Robo Bear (RBC)", zh = "机器熊挑战 (RBC)", tr = "Robo Bear Mücadelesi (RBC)", tl = "Robo Bear Challenge (RBC)" }
	T["Roll Double Passive (500B)"] = { vi = "Quay Thẻ 2 Nội tại (500B Mật)", ru = "Крутить 2 пассивки (500B)", es = "Girar Doble Pasiva (500B)", pt = "Rolar Dupla Passiva (500B)", id = "Roll Dual Pasif (500B)", th = "สุ่มพาซซีฟคู่ (500B)", zh = "抽取双被动星阵 (500B 蜂蜜)", tr = "Çift Pasif Çevir (500B)", tl = "Roll Double Passive (500B)" }
	T["Roll Moon Amulet Once"] = { vi = "Quay Bùa Mặt Trăng 1 Lần", ru = "Крутануть Луну Амулет раз", es = "Girar Amuleto Lunar 1 Vez", pt = "Rolar Amuleto Lunar 1 Vez", id = "Roll Moon Amulet Sekali", th = "สุ่ม Moon Amulet 1 ครั้ง", zh = "单次重洗月亮护身符", tr = "Ay Muskasını Bir Kez Çevir", tl = "I-roll ang Moon Amulet nang Isang Beses" }
	T["Roll SSA Once"] = { vi = "Quay Bùa Sao SSA 1 Lần", ru = "Крутануть SSA 1 раз", es = "Girar SSA 1 Vez", pt = "Rolar SSA 1 Vez", id = "Roll SSA Sekali", th = "สุ่ม SSA 1 ครั้ง", zh = "单次重洗终极星芒护身符", tr = "SSA'yı Bir Kez Çevir", tl = "I-roll ang SSA nang Isang Beses" }
	T["Rose"] = { vi = "Hồng (Rose)", ru = "Роза", es = "Rosa", pt = "Rosa", id = "Mawar", th = "กุหลาบ", zh = "玫瑰粉", tr = "Gül", tl = "Rosas" }
	T["Rotates configured Cycles 1-5 or Monthly Reward combos automatically."] = { vi = "Tự động xoay vòng Chu kỳ 1-5 hoặc các combo Quà Tháng đã cài đặt.", ru = "Автоматически чередует циклы 1-5 или комбинации месячных наград.", es = "Rota automáticamente los Ciclos 1-5 o combos de Recompensa Mensual.", pt = "Alterna automaticamente os Ciclos 1-5 ou combos de Prêmio Mensal.", id = "Memutar Siklus 1-5 yang diatur atau kombo Hadiah Bulanan secara otomatis.", th = "หมุนเวียนรอบการปลูก 1-5 หรือคอมโบรางวัลรายเดือนให้อัตโนมัติ", zh = "自动按预设 1-5 循环序列或月度组合路线轮流种植与收获。", tr = "Ayarlı 1-5 Döngülerini veya Aylık Ödül kombolarını otomatik döndürür.", tl = "Kusang umiikot sa naka-set na Cycles 1-5 o Monthly Reward combos." }
	T["Runs DigitalBeeEvent InitStep sequence (1..8)."] = { vi = "Chạy chuỗi sự kiện DigitalBeeEvent InitStep (từ 1 đến 8).", ru = "Запускает последовательность DigitalBeeEvent InitStep (1..8).", es = "Ejecuta la secuencia DigitalBeeEvent InitStep (1..8).", pt = "Executa a sequência DigitalBeeEvent InitStep (1..8).", id = "Menjalankan urutan DigitalBeeEvent InitStep (1..8).", th = "รันลำดับขั้นตอน DigitalBeeEvent InitStep (1..8)", zh = "自动执行数码蜂初始化事件序列步骤 (1..8)。", tr = "DigitalBeeEvent InitStep sırasını (1..8) çalıştırır.", tl = "Pinapatakbo ang DigitalBeeEvent InitStep sequence (1..8)." }
	T["Russian"] = { vi = "Tiếng Nga (Русский)", ru = "Русский", es = "Ruso", pt = "Russo", id = "Bahasa Rusia", th = "รัสเซีย (Русский)", zh = "俄语 (Русский)", tr = "Rusça", tl = "Russian" }
	T["Safely navigates to valid unblacklisted hidden stickers and collects them."] = { vi = "Di chuyển an toàn tới các sticker ẩn hợp lệ (không bị chặn) và nhặt chúng.", ru = "Безопасно направляется к незапрещённым скрытым стикерам и собирает их.", es = "Navega de forma segura hacia stickers ocultos válidos y los recoge.", pt = "Navega com segurança até adesivos ocultos válidos e os coleta.", id = "Berjalan aman menuju stiker tersembunyi yang valid dan mengambilnya.", th = "เดินไปเก็บสติกเกอร์ซ่อนที่ไม่อยู่ในบัญชีดำอย่างปลอดภัย", zh = "安全寻路前往未在黑名单内的地图隐藏贴纸并拾取。", tr = "Kara listede olmayan gizli çıkartmalara güvenle gider ve toplar.", tl = "Ligtas na lumalapit sa mga valid hidden stickers at kinokolekta ang mga ito." }
	T["Safely swaps your hive Beequips to the selected preset (never discards or uses wax)."] = { vi = "Đổi bộ Beequip trong tổ sang mẫu đã lưu an toàn (không bao giờ xóa hay bôi Wax).", ru = "Безопасно меняет биквипы улья на выбранный пресет (не удаляет и не мажет воск).", es = "Cambia de forma segura los Beequips de tu colmena (nunca borra ni usa cera).", pt = "Troca os Beequips da colmeia com segurança (nunca descarta ou usa cera).", id = "Menukar Beequip sarang ke preset terpilih dengan aman (tanpa hapus/wax).", th = "สลับ Beequip ในรังเป็นชุดที่เลือกอย่างปลอดภัย (ไม่มีวันลบหรือลงแวกซ์)", zh = "安全切换已穿戴的蜜蜂装备至选定预设（绝不分解装备或消耗蜡烛）。", tr = "Kovan Beequiplerini seçili sete güvenle geçirir (asla silmez veya balmumu kullanmaz).", tl = "Ligtas na pinapalitan ang Beequips sa napiling preset (hindi nagtatapon o nagwa-wax)." }
	T["Safely unequips all currently equipped Beequips back into your Case."] = { vi = "Tháo toàn bộ Beequip đang đeo trả về hộp Case một cách an toàn.", ru = "Безопасно снимает все надетые биквипы обратно в кейс.", es = "Desequipa de forma segura todos los Beequips actuales devolviéndolos al estuche.", pt = "Desequipa com segurança todos os Beequips atuais de volta ao estojo.", id = "Melepas semua Beequip yang sedang dipakai kembali ke dalam Case dengan aman.", th = "ถอด Beequip ทั้งหมดที่ใส่อยู่กลับเข้ากระเป๋า Case อย่างปลอดภัย", zh = "安全卸下蜂巢中当前已装备的全部蜜蜂装备并放回收纳盒。", tr = "Takılı tüm Beequipleri güvenle Çantaya geri çıkarır.", tl = "Ligtas na inaalis ang lahat ng suot na Beequips pabalik sa Case." }
	T["Safety Diagnostics"] = { vi = "Chẩn đoán An toàn Chống Ban", ru = "Диагностика безопасности", es = "Diagnóstico de Seguridad", pt = "Diagnóstico de Segurança", id = "Diagnostik Keamanan", th = "ตรวจสอบความปลอดภัยระบบ", zh = "反作弊与安全状态诊断", tr = "Güvenlik Tanılaması", tl = "Pagsusuri sa Kaligtasan" }
	T["Safety Status"] = { vi = "Trạng thái An toàn Chống Ban", ru = "Статус безопасности", es = "Estado de Seguridad", pt = "Estado de Segurança", id = "Status Keamanan", th = "สถานะความปลอดภัย", zh = "反作弊安全诊断详情", tr = "Güvenlik Durumu", tl = "Katayuan ng Kaligtasan" }
	T["Save Current Beequips To Preset"] = { vi = "Lưu Beequip hiện tại vào Bộ", ru = "Сохранить текущие биквипы", es = "Guardar Beequips Actuales", pt = "Salvar Beequips Atuais", id = "Simpan Beequip Saat Ini", th = "บันทึก Beequip ปัจจุบันลงพรีเซ็ต", zh = "保存当前已穿戴蜜蜂装备", tr = "Mevcut Beequipleri Kaydet", tl = "I-save ang Beequips sa Preset" }
	T["Save config"] = { vi = "Lưu cấu hình", ru = "Сохранить конфиг", es = "Guardar perfil", pt = "Salvar config.", id = "Simpan konfig", th = "บันทึกค่าตั้งค่า", zh = "保存配置", tr = "Yapılandırmayı kaydet", tl = "I-save ang config" }
	T["Scans your live stats offline in 0ms and computes optimal upgrades, warnings, and safe settings."] = { vi = "Quét chỉ số acc hiện tại trong 0ms không cần mạng để tính nâng cấp tối ưu, cảnh báo và cấu hình.", ru = "Мгновенно сканирует ваши статы офлайн (0мс) и рассчитывает лучшие апгрейды и настройки.", es = "Escanea tus estadísticas en 0ms sin internet y calcula mejoras, avisos y ajustes óptimos.", pt = "Analisa seus dados offline em 0ms e calcula upgrades ideais, alertas e configurações.", id = "Memindai statistik langsung secara offline dalam 0ms untuk saran upgrade & pengaturan terbaik.", th = "สแกนข้อมูลบัญชีแบบออฟไลน์ใน 0ms เพื่อคำนวณการอัปเกรด คำเตือน และตั้งค่าที่ดีที่สุด", zh = "0 延迟纯本地扫描实时账号数据，计算最优升级路线、风险提示与安全参数。", tr = "Canlı istatistiklerinizi çevrimdışı 0ms'de tarar; en iyi yükseltmeleri ve ayarları hesaplar.", tl = "Sinusuri nang offline sa 0ms ang stats mo para kalkulahin ang upgrades at ligtas na settings." }
	T["Script Information"] = { vi = "Thông tin Script", ru = "Информация о скрипте", es = "Información del Script", pt = "Informações do Script", id = "Informasi Skrip", th = "ข้อมูลสคริปต์", zh = "脚本版本与来源信息", tr = "Script Bilgisi", tl = "Impormasyon ng Script" }
	T["Search items..."] = { vi = "Tìm mục...", ru = "Поиск...", es = "Buscar...", pt = "Buscar...", id = "Cari item...", th = "ค้นหารายการ...", zh = "搜索选项...", tr = "Öğe ara...", tl = "Maghanap..." }
	T["Search..."] = { vi = "Tìm kiếm...", ru = "Поиск...", es = "Buscar...", pt = "Buscar...", id = "Cari...", th = "ค้นหา...", zh = "搜索...", tr = "Ara...", tl = "Maghanap..." }
	T["Seasonal (Beesmas) & Promo / Digital Bee"] = { vi = "Sự kiện Beesmas, Code & Digital Bee", ru = "Beesmas, Промокоды и Digital Bee", es = "Beesmas, Códigos y Digital Bee", pt = "Beesmas, Códigos e Digital Bee", id = "Beesmas, Promo & Digital Bee", th = "กิจกรรม Beesmas โค้ด & Digital Bee", zh = "圣诞活动、兑换码与数码蜂初始化", tr = "Beesmas, Promosyon ve Digital Bee", tl = "Beesmas, Promo Codes at Digital Bee" }
	T["Seconds Before Convert"] = { vi = "Chờ X Giây Trước khi Về tổ xả", ru = "Секунд до конвертации", es = "Segundos Antes de Convertir", pt = "Segundos Antes de Converter", id = "Jeda Sebelum Konversi (dtk)", th = "รอ (วินาที) ก่อนกลับรังแปลง", zh = "满包后等待几秒再回巢", tr = "Dönüştürmeden Önce Saniye", tl = "Segundo Bago Mag-convert" }
	T["Seconds Per Field"] = { vi = "Số giây test mỗi bãi", ru = "Секунд на каждое поле", es = "Segundos por Campo", pt = "Segundos por Campo", id = "Detik per Lapangan", th = "เวลาทดสอบต่อฟิลด์ (วินาที)", zh = "每块田地测试时长 (秒)", tr = "Alan Başına Süre (sn)", tl = "Segundo Bawat Field" }
	T["Select Dapper Bundles (Empty = All Affordable)"] = { vi = "Chọn Gói Dapper (Trống = Mua hết nếu đủ)", ru = "Наборы Dapper (Пусто = Все)", es = "Paquetes Dapper (Vacío = Todos)", pt = "Pacotes Dapper (Vazio = Todos)", id = "Paket Dapper (Kosong = Semua)", th = "เลือกแพ็ก Dapper (ว่าง = ซื้อทั้งหมดที่พอ)", zh = "指定购买 Dapper 礼包 (留空=全买)", tr = "Dapper Paketleri Seç", tl = "Piliin ang Dapper Bundles" }
	T["Select Farm Method"] = { vi = "Chọn Phương thức Farm", ru = "Методы фарма", es = "Métodos de Farmeo", pt = "Métodos de Farm", id = "Pilih Metode Farm", th = "เลือกวิธีฟาร์ม", zh = "选择采集方式", tr = "Farm Yöntemleri", tl = "Paraan ng Pag-farm" }
	T["Select Field"] = { vi = "Chọn Bãi Farm", ru = "Выбор поля", es = "Seleccionar Campo", pt = "Selecionar Campo", id = "Pilih Ladang", th = "เลือกทุ่งฟาร์ม", zh = "选择花田", tr = "Tarla Seç", tl = "Piliin ang Field" }
	T["Select Field 2 (Rotation)"] = { vi = "Chọn Bãi 2 (Xoay vòng)", ru = "Поле 2 (Ротация)", es = "Campo 2 (Rotación)", pt = "Campo 2 (Rotação)", id = "Ladang 2 (Rotasi)", th = "ทุ่งที่ 2 (สลับฟาร์ม)", zh = "轮换花田 2", tr = "2. Tarla (Döngü)", tl = "Field 2 (Rotasyon)" }
	T["Select Field 3 (Rotation)"] = { vi = "Chọn Bãi 3 (Xoay vòng)", ru = "Поле 3 (Ротация)", es = "Campo 3 (Rotación)", pt = "Campo 3 (Rotação)", id = "Ladang 3 (Rotasi)", th = "ทุ่งที่ 3 (สลับฟาร์ม)", zh = "轮换花田 3", tr = "3. Tarla (Döngü)", tl = "Field 3 (Rotasyon)" }
	T["Select Field Boost"] = { vi = "Chọn Bãi Ưu tiên khi Có Boost", ru = "Поля с активным бустом", es = "Seleccionar Campo con Boost", pt = "Selecionar Campo c/ Boost", id = "Pilih Ladang Ber-Boost", th = "เลือกทุ่งที่มีบัฟ Boost", zh = "指定自动跟进的增幅花田", tr = "Boostlu Tarla Seç", tl = "Piliin ang May Boost na Field" }
	T["Select Item to Donate"] = { vi = "Chọn Vật phẩm Đem cúng Đền Gió", ru = "Предмет для пожертвования", es = "Objeto a Donar al Santuario", pt = "Item para Doar ao Santuário", id = "Item Donasi Kuil Angin", th = "เลือกไอเทมที่จะบริจาคศาลเจ้า", zh = "选择祭坛捐献道具", tr = "Bağışlanacak Eşyayı Seç", tl = "Piliin ang Ido-donate" }
	T["Select Mobs"] = { vi = "Chọn Quái cần Đánh", ru = "Выбор мобов", es = "Seleccionar Mobs", pt = "Selecionar Mobs", id = "Pilih Mob", th = "เลือกมอนสเตอร์ที่ต้องการตี", zh = "选择自动击杀的怪物", tr = "Canavarları Seç", tl = "Piliin ang mga Mob" }
	T["Select NPCs in order of priority."] = { vi = "Chọn các NPC theo thứ tự ưu tiên (chọn trước = làm trước).", ru = "Выберите NPC в порядке приоритета (первый выбранный = высший).", es = "Selecciona los NPCs en orden de prioridad.", pt = "Selecione os NPCs em ordem de prioridade.", id = "Pilih NPC sesuai urutan prioritas.", th = "เลือก NPC ตามลำดับความสำคัญ", zh = "按优先级顺序选择要自动接取和提交任务的 NPC。", tr = "NPC'leri öncelik sırasına göre seçin.", tl = "Piliin ang mga NPC ayon sa prayoridad." }
	T["Select Nectars to Condense"] = { vi = "Chọn Nectar Cần cô đặc", ru = "Нектары для конденсации", es = "Néctares a Condensar", pt = "Néctares para Condensar", id = "Nektar untuk Dikondensasi", th = "เลือกน้ำหวานที่จะกลั่นเป็นขวด", zh = "选择自动浓缩的花蜜类型", tr = "Yoğunlaştırılacak Nektarları Seç", tl = "Piliin ang Nectars na I-condense" }
	T["Select Quest Givers"] = { vi = "Chọn NPC Giao Nhiệm vụ", ru = "Выбор квестовых NPC", es = "Seleccionar NPCs de Misión", pt = "Selecionar NPCs de Missão", id = "Pilih Pemberi Misi (NPC)", th = "เลือก NPC ที่จะทำเควสต์", zh = "选择自动接取任务的 NPC", tr = "Görev Vericileri Seç", tl = "Piliin ang mga Quest Giver" }
	T["Select Quest Task Types"] = { vi = "Chọn Loại Nhiệm vụ Cần làm", ru = "Типы задач квестов", es = "Tipos de Tarea de Misión", pt = "Tipos de Tarefa de Missão", id = "Pilih Jenis Tugas Misi", th = "เลือกประเภทภารกิจในเควสต์", zh = "选择要自动完成的任务目标类型", tr = "Görev Türlerini Seç", tl = "Piliin ang Uri ng Misyon" }
	T["Select Rare Items"] = { vi = "Chọn Vật phẩm Hiếm (TP Nhặt ngay)", ru = "Редкие предметы (Мгнов. ТП)", es = "Objetos Raros (TP Instant.)", pt = "Itens Raros (TP Instant.)", id = "Pilih Item Langka (TP Instan)", th = "เลือกของหายาก (TP เก็บทันที)", zh = "选择瞬移拾取的稀有令牌", tr = "Nadir Eşyaları Seç", tl = "Piliin ang Bihirang Item" }
	T["Select Task"] = { vi = "Chọn Tác vụ Cần dời", ru = "Выбор задачи", es = "Seleccionar Tarea", pt = "Selecionar Tarefa", id = "Pilih Tugas", th = "เลือกงานที่จะย้ายลำดับ", zh = "选择要调整顺序的任务", tr = "Görevi Seç", tl = "Piliin ang Task" }
	T["Select bee tokens in priority order (1st picked = highest; empty = none)."] = { vi = "Chọn token ong theo thứ tự ưu tiên (chọn trước = ưu tiên nhất; trống = không ưu tiên).", ru = "Выберите токены пчёл по приоритету (1-й = высший; пусто = нет).", es = "Elige tokens de abeja por prioridad (1.º = mayor; vacío = ninguno).", pt = "Escolha tokens de abelha por prioridade (1.º = maior; vazio = nenhum).", id = "Pilih token lebah sesuai urutan prioritas (ke-1 = tertinggi; kosong = tidak ada).", th = "เลือกโทเค็นผึ้งตามลำดับ (เลือกก่อน = สำคัญสุด; ว่าง = ไม่เน้น)", zh = "按优先顺序选择蜜蜂技能令牌（先选优先级更高；留空=不限）。", tr = "Arı tokenlerini öncelik sırasına göre seçin (1. seçilen = en yüksek).", tl = "Piliin ang bee tokens ayon sa prayoridad (unang pinili = pinakamataas)." }
	T["Select nectar(s) to condense (12h nectar -> 4h vial)."] = { vi = "Chọn loại nectar cần cô đặc (12 giờ nectar -> 1 lọ Nectar Vial 4 giờ).", ru = "Выберите нектары для конденсации (12ч нектара -> флакон 4ч).", es = "Selecciona néctares a condensar (12h néctar -> vial de 4h).", pt = "Selecione néctares para condensar (12h -> frasco de 4h).", id = "Pilih nektar untuk dikondensasi (12 jam nektar -> botol 4 jam).", th = "เลือกน้ำหวานที่ต้องการกลั่น (น้ำหวาน 12 ชม. -> ขวด 4 ชม.)", zh = "选择需要自动浓缩的花蜜种类（消耗 12 小时浓缩为 4 小时花蜜瓶）。", tr = "Yoğunlaştırılacak nektarları seçin (12s nektar -> 4s şişe).", tl = "Piliin ang nectars na iko-condense (12h nectar -> 4h vial)." }
	T["Select one or more Memory Match machines in priority order (1st picked = highest)."] = { vi = "Chọn một hoặc nhiều máy Memory Match theo thứ tự ưu tiên (chọn trước = ưu tiên nhất).", ru = "Выберите один или несколько автоматов Памяти в порядке приоритета.", es = "Elige una o más máquinas Memory Match por prioridad (1.ª = mayor).", pt = "Selecione uma ou mais máquinas Memory Match por prioridade (1.ª = maior).", id = "Pilih satu atau lebih mesin Memory Match sesuai urutan prioritas.", th = "เลือกตู้ Memory Match อย่างน้อย 1 ตู้ตามลำดับความสำคัญ", zh = "按优先顺序选择一个或多个翻牌机器（先选的机器优先级更高）。", tr = "Öncelik sırasına göre bir veya daha fazla Memory Match makinesi seçin.", tl = "Pumili ng isa o higit pang Memory Match machines ayon sa prayoridad." }
	T["Select quest task types in priority order (1st picked = highest)."] = { vi = "Chọn loại yêu cầu nhiệm vụ theo thứ tự ưu tiên (chọn trước = ưu tiên cao nhất).", ru = "Выберите типы задач квестов по приоритету (1-й = высший).", es = "Elige tipos de tarea de misión por prioridad (1.º = mayor).", pt = "Selecione tipos de tarefa de missão por prioridade (1.º = maior).", id = "Pilih jenis tugas misi sesuai urutan prioritas.", th = "เลือกประเภทภารกิจในเควสต์ตามลำดับความสำคัญ", zh = "按优先顺序选择任务目标类型（先选的目标类型优先级更高）。", tr = "Görev türlerini öncelik sırasına göre seçin (1. = en yüksek).", tl = "Piliin ang uri ng quest tasks ayon sa prayoridad (1st = pinakamataas)." }
	T["Select rare tokens to instantly TP and collect (1st picked = highest priority)."] = { vi = "Chọn các token hiếm để dịch chuyển (TP) nhặt ngay lập tức (chọn trước = ưu tiên nhất).", ru = "Выберите редкие токены для мгнов. ТП и сбора (1-й = высший приоритет).", es = "Elige tokens raros para hacer TP instantáneo y recogerlos.", pt = "Selecione tokens raros para dar TP instantâneo e coletar.", id = "Pilih token langka untuk langsung TP dan mengambilnya.", th = "เลือกโทเค็นหายากสำหรับ TP ไปเก็บทันที (เลือกก่อน = สำคัญสุด)", zh = "选择要立即瞬移过去拾取的稀有掉落令牌（先选优先级最高）。", tr = "Anında TP ile toplanacak nadir tokenleri seçin (1. = en öncelikli).", tl = "Piliin ang mga bihirang token na agad i-TP at kolektahin (1st = pinakauna)." }
	T["Select regular mobs in order of priority."] = { vi = "Chọn các loại quái thường theo thứ tự ưu tiên.", ru = "Выберите обычных мобов в порядке приоритета.", es = "Selecciona los mobs normales en orden de prioridad.", pt = "Selecione os mobs comuns em ordem de prioridade.", id = "Pilih mob biasa sesuai urutan prioritas.", th = "เลือกมอนสเตอร์ทั่วไปตามลำดับความสำคัญ", zh = "按优先级顺序选择要自动清剿的常规怪物。", tr = "Normal canavarları öncelik sırasına göre seçin.", tl = "Piliin ang mga regular na mob ayon sa prayoridad." }
	T["Selected > Quest > Boost > Dupe"] = { vi = "Bãi chọn > Nhiệm vụ > Boost > Dupe", ru = "Выбранное > Квест > Буст > Dupe", es = "Elegido > Misión > Boost > Dupe", pt = "Escolhido > Missão > Boost > Dupe", id = "Dipilih > Misi > Boost > Dupe", th = "ที่เลือก > เควสต์ > บูสต์ > Dupe", zh = "自选田 > 任务 > 增幅 > 复制", tr = "Seçili > Görev > Boost > Dupe", tl = "Napili > Misyon > Boost > Dupe" }
	T["Sends a single test embed to your configured Discord webhook URL."] = { vi = "Gửi một tin nhắn thử nghiệm tới đường dẫn Discord Webhook đã nhập.", ru = "Отправляет одно тестовое сообщение на указанный Discord Webhook.", es = "Envía un mensaje de prueba al Discord Webhook configurado.", pt = "Envia uma mensagem de teste para o Webhook do Discord configurado.", id = "Mengirim satu pesan uji coba ke URL Webhook Discord Anda.", th = "ส่งข้อความทดสอบ 1 ครั้งไปยัง Discord Webhook URL ที่ตั้งค่าไว้", zh = "向已填写的 Discord Webhook 链接发送一条测试消息卡片。", tr = "Ayarlı Discord webhook URL'sine tek bir test mesajı gönderir.", tl = "Nagpapadala ng isang test message sa iyong Discord webhook URL." }
	T["Sends grounded stats to your selected provider and validates its JSON settings_patch via guardrails."] = { vi = "Gửi chỉ số acc tới nhà cung cấp AI đã chọn và kiểm duyệt cấu hình JSON trả về qua bộ lọc an toàn.", ru = "Отправляет статы выбранному ИИ-провайдеру и безопасно проверяет JSON-ответ.", es = "Envía tus datos al proveedor elegido y valida su parche JSON con seguridad.", pt = "Envia dados ao provedor escolhido e valida o JSON de ajustes com segurança.", id = "Mengirim statistik ke penyedia AI dan memvalidasi patch JSON secara aman.", th = "ส่งข้อมูลบัญชีไปยัง AI ที่เลือกและตรวจสอบความปลอดภัยของค่าที่แนะนำให้ก่อนใช้", zh = "将真实数据发送给选定的在线 AI，并通过安全护栏校验返回的 JSON 配置补丁。", tr = "İstatistikleri seçili AI sağlayıcısına yollar ve dönen JSON ayarını güvenle doğrular.", tl = "Ipinapadala ang stats sa napiling AI provider at sinusuri nang ligtas ang JSON patch." }
	T["Sequential (Left to Right)"] = { vi = "Tuần tự (Trái sang Phải)", ru = "По порядку (Слева направо)", es = "Secuencial (Izq. a Der.)", pt = "Sequencial (Esq. p/ Dir.)", id = "Berurutan (Kiri ke Kanan)", th = "เรียงตามลำดับ (ซ้ายไปขวา)", zh = "顺序翻牌 (从左到右)", tr = "Sıralı (Soldan Sağa)", tl = "Sunud-sunod (Kaliwa-Kanan)" }
	T["Server Hop"] = { vi = "Đổi Server ngay", ru = "Сменить сервер", es = "Cambiar Servidor", pt = "Trocar Servidor", id = "Pindah Server", th = "ย้ายเซิร์ฟทันที", zh = "立即换服躲避", tr = "Sunucu Değiştir", tl = "Lumipat ng Server" }
	T["Server Hop Now"] = { vi = "Đổi Server Ngay lập tức", ru = "Сменить сервер сейчас", es = "Cambiar de Servidor Ahora", pt = "Trocar de Servidor Agora", id = "Pindah Server Sekarang", th = "ย้ายเซิร์ฟเวอร์ทันที", zh = "立即切换至其他公开服务器", tr = "Şimdi Sunucu Değiştir", tl = "Lumipat ng Server Ngayon" }
	T["Session Kick Timer (Minutes)"] = { vi = "Thời gian Hẹn giờ Thoát (Phút)", ru = "Таймер выхода (Минуты)", es = "Temporizador de Salida (Min)", pt = "Timer de Saída (Min)", id = "Timer Keluar (Menit)", th = "ตั้งเวลาออกเกม (นาที)", zh = "定时自动退服时长 (分钟)", tr = "Oturum Çıkış Süresi (Dakika)", tl = "Session Kick Timer (Minuto)" }
	T["Session Summary"] = { vi = "Tóm tắt phiên", ru = "Итоги сессии", es = "Resumen de Sesión", pt = "Resumo da Sessão", id = "Ringkasan Sesi", th = "สรุปเซสชัน", zh = "本次会话统计", tr = "Oturum Özeti", tl = "Buod ng Sesyon" }
	T["Set as autoload"] = { vi = "Đặt tự tải khi mở", ru = "Автозагрузка", es = "Auto-cargar", pt = "Auto-carregar", id = "Muat Otomatis", th = "ตั้งเป็นโหลดอัตโนมัติ", zh = "设为自动加载", tr = "Otomatik yükle yap", tl = "Itakda na autoload" }
	T["Settings"] = { vi = "Cài đặt", ru = "Настройки", es = "Ajustes", pt = "Configurações", id = "Pengaturan", th = "ตั้งค่า", zh = "设置", tr = "Ayarlar", tl = "Mga Setting" }
end)(I18N_EXACT) end
do (function(T)
	T["Settings Share Code"] = { vi = "Mã chia sẻ cấu hình", ru = "Код экспорта настроек", es = "Código de Ajustes", pt = "Código de Config.", id = "Kode Bagikan Pengaturan", th = "โค้ดแชร์การตั้งค่า", zh = "配置分享码", tr = "Ayar Paylaşım Kodu", tl = "Code ng Settings" }
	T["Shareable Settings (Copy & Import)"] = { vi = "Chia sẻ Cài đặt (Sao chép & Nhập)", ru = "Обмен настройками", es = "Compartir Ajustes", pt = "Compartilhar Config.", id = "Bagikan Pengaturan", th = "แชร์การตั้งค่า", zh = "分享配置 (复制与导入)", tr = "Ayarları Paylaş", tl = "Ibahagi ang Settings" }
	T["Shift Lock"] = { vi = "Khóa góc nhìn (Shift Lock)", ru = "Shift Lock", es = "Shift Lock", pt = "Shift Lock", id = "Shift Lock", th = "Shift Lock", zh = "锁定视角 (Shift Lock)", tr = "Shift Lock", tl = "Shift Lock" }
	T["Show 3D Field Anchor Overlay"] = { vi = "Hiện Đánh dấu Neo Bãi 3D", ru = "Показать 3D-якорь поля", es = "Mostrar Ancla 3D en Campo", pt = "Mostrar Âncora 3D no Campo", id = "Tampilkan Penanda Jangkar 3D", th = "แสดงจุดมาร์กเกอร์สมอฟิลด์ 3D", zh = "显示 3D 花田锚点与中心高亮", tr = "3D Alan Çapasını Göster", tl = "Ipakita ang 3D Field Anchor" }
	T["Show Active Quests"] = { vi = "Hiện Nhiệm vụ Đang làm", ru = "Показать активные квесты", es = "Mostrar Misiones Activas", pt = "Mostrar Missões Ativas", id = "Tampilkan Misi Aktif", th = "แสดงเควสต์ที่กำลังทำ", zh = "显示进行中任务", tr = "Aktif Görevleri Göster", tl = "Ipakita ang Aktibong Misyon" }
	T["Show Bee Position"] = { vi = "Đánh dấu Vị trí Đàn Ong", ru = "Показать позицию пчёл", es = "Mostrar Posición de Abejas", pt = "Mostrar Posição das Abelhas", id = "Tampilkan Posisi Lebah", th = "แสดงตำแหน่งผึ้ง", zh = "显示蜜蜂实时坐标标记", tr = "Arı Konumunu Göster", tl = "Ipakita ang Posisyon ng Bee" }
	T["Show Daily Honey"] = { vi = "Hiện Mật / Ngày", ru = "Показать мёд в день", es = "Mostrar Miel Diaria", pt = "Mostrar Mel Diário", id = "Tampilkan Madu Harian", th = "แสดงน้ำผึ้งต่อวัน", zh = "显示每日预测蜂蜜", tr = "Günlük Balı Göster", tl = "Ipakita ang Arawang Honey" }
	T["Show Honey Per Hour"] = { vi = "Hiện Mật / Giờ", ru = "Показать мёд в час", es = "Mostrar Miel por Hora", pt = "Mostrar Mel por Hora", id = "Tampilkan Madu per Jam", th = "แสดงน้ำผึ้งต่อชั่วโมง", zh = "显示每小时蜂蜜", tr = "Saatlik Balı Göster", tl = "Ipakita ang Honey/Hr" }
	T["Show Key Items"] = { vi = "Hiện Vật phẩm Chính", ru = "Показать ключевые предметы", es = "Mostrar Objetos Clave", pt = "Mostrar Itens Principais", id = "Tampilkan Item Penting", th = "แสดงไอเทมสำคัญ", zh = "显示关键道具数量", tr = "Önemli Eşyaları Göster", tl = "Ipakita ang Mahahalagang Item" }
	T["Show Mini Floating HUD"] = { vi = "Hiện Thanh Trạng thái Nổi (Mini HUD)", ru = "Показать мини-HUD", es = "Mostrar Mini HUD Flotante", pt = "Mostrar Mini HUD Flutuante", id = "Tampilkan Mini Floating HUD", th = "แสดงแถบสถานะแบบย่อ (Mini HUD)", zh = "显示迷你悬浮状态栏", tr = "Mini Yüzen HUD Göster", tl = "Ipakita ang Mini Floating HUD" }
	T["Show Nectars"] = { vi = "Hiện Các loại Nectar", ru = "Показать нектары", es = "Mostrar Néctares", pt = "Mostrar Néctares", id = "Tampilkan Nektar", th = "แสดงระดับน้ำหวาน (Nectar)", zh = "显示花蜜百分比", tr = "Nektarları Göster", tl = "Ipakita ang mga Nectar" }
	T["Show Planters"] = { vi = "Hiện Trạng thái Chậu cây", ru = "Показать плантеры", es = "Mostrar Macetas", pt = "Mostrar Vasos", id = "Tampilkan Planter", th = "แสดงสถานะกระถาง", zh = "显示种植盆状态", tr = "Saksıları Göster", tl = "Ipakita ang mga Planter" }
	T["Show Profiler & Bottlenecks"] = { vi = "Hiện Profiler & Điểm nghẽn", ru = "Показать профайлер в вебхуке", es = "Mostrar Perfilador en Webhook", pt = "Mostrar Perfilador no Webhook", id = "Tampilkan Profiler & Bottleneck", th = "แสดงผลวิเคราะห์ใน Webhook", zh = "显示效率分析与瓶颈报告", tr = "Profilleyici ve Darboğazları Göster", tl = "Ipakita ang Profiler at Bottlenecks" }
	T["Show Total Honey"] = { vi = "Hiện Tổng Mật Ong", ru = "Показать общий мёд", es = "Mostrar Miel Total", pt = "Mostrar Mel Total", id = "Tampilkan Total Madu", th = "แสดงน้ำผึ้งทั้งหมด", zh = "显示总蜂蜜量", tr = "Toplam Balı Göster", tl = "Ipakita ang Kabuuang Honey" }
	T["Skips 13 low-value common stickers when scanning HiddenStickers."] = { vi = "Bỏ qua 13 sticker phổ thông giá trị thấp khi quét HiddenStickers.", ru = "Пропускает 13 частых дешёвых стикеров при сканировании карты.", es = "Omite 13 stickers comunes de bajo valor al buscar stickers ocultos.", pt = "Ignora 13 adesivos comuns de baixo valor ao buscar escondidos.", id = "Melewati 13 stiker umum bernilai rendah saat memindai stiker tersembunyi.", th = "ข้ามสติกเกอร์ธรรมดามูลค่าต่ำ 13 ชนิดเวลาสแกนหาในแมป", zh = "扫描地图隐藏贴纸时自动跳过 13 种低价值常见贴纸。", tr = "Gizli çıkartmaları tararken 13 düşük değerli yaygın çıkartmayı atlar.", tl = "Nilalaktawan ang 13 mumurahing common stickers kapag nag-scan ng HiddenStickers." }
	T["Smart Mid-Game"] = { vi = "Thông minh (Mid-Game)", ru = "Умный (Mid-Game)", es = "Inteligente (Mid-Game)", pt = "Inteligente (Mid-Game)", id = "Cerdas (Mid-Game)", th = "อัจฉริยะ (กลางเกม)", zh = "智能中期配装", tr = "Akıllı Orta Oyun", tl = "Smart Mid-Game" }
	T["Smart Planters & Nectar"] = { vi = "Chậu Thông minh & Cân bằng Nectar", ru = "Умные плантеры и Нектар", es = "Macetas Inteligentes y Néctar", pt = "Vasos Inteligentes e Néctar", id = "Planter Pintar & Nektar", th = "กระถางอัจฉริยะ & บาลานซ์น้ำหวาน", zh = "智能种植盆与五种花蜜管理", tr = "Akıllı Saksılar ve Nektar", tl = "Smart Planters at Nectar" }
	T["Smart Token AI (Cluster & Link)"] = { vi = "AI Nhặt Token Thông Minh (Cụm & Link)", ru = "Умный ИИ токенов (Кластеры и Link)", es = "IA Inteligente de Tokens", pt = "IA Inteligente de Tokens", id = "AI Token Pintar (Klaster & Link)", th = "AI เก็บโทเค็นอัจฉริยะ (กลุ่ม & Link)", zh = "智能 Token AI (密集区与连锁)", tr = "Akıllı Token Yapay Zekası", tl = "Smart Token AI (Cluster at Link)" }
	T["Snapshots your currently equipped Beequips & hive cell positions into the selected slot."] = { vi = "Lưu lại bộ Beequip đang đeo cùng vị trí ô tổ vào bộ lưu (Slot) đã chọn.", ru = "Сохраняет текущие биквипы и их ячейки в выбранный слот пресета.", es = "Guarda los Beequips actuales y sus celdas en la ranura seleccionada.", pt = "Salva os Beequips atuais e suas células no slot selecionado.", id = "Menyimpan Beequip yang dipakai beserta posisi selnya ke slot terpilih.", th = "บันทึกชุด Beequip ที่ใส่อยู่และตำแหน่งช่องรังลงในพรีเซ็ตที่เลือก", zh = "记录当前所有已穿戴蜜蜂装备及其对应蜂巢格坐标并存入选定槽位。", tr = "Takılı Beequipleri ve kovan hücre konumlarını seçili yuvaya kaydeder.", tl = "Sini-save ang kasalukuyang suot na Beequips at cell positions sa napiling slot." }
	T["SnowFlake"] = { vi = "Nhặt Bông tuyết", ru = "Снежинки", es = "Copos de Nieve", pt = "Flocos de Neve", id = "Kepingan Salju", th = "เกล็ดหิมะ", zh = "雪花", tr = "Kar Tanesi", tl = "Snowflake" }
	T["Solo Spawner Bosses (King/Tunnel/Commando/Crab)"] = { vi = "Boss Hang/Bãi (King/Tunnel/Commando/Crab)", ru = "Соло-боссы (King/Tunnel/Commando/Crab)", es = "Jefes Solitarios (King/Tunnel/Commando/Crab)", pt = "Chefes Solo (King/Tunnel/Commando/Crab)", id = "Bos Solo (King/Tunnel/Commando/Crab)", th = "บอสเดี่ยว (King/Tunnel/Commando/Crab)", zh = "定点单人首领 (甲虫王/隧道熊/小鸡/螃蟹)", tr = "Solo Bosslar (King/Tunnel/Commando/Crab)", tl = "Mga Solo Boss (King/Tunnel/Commando/Crab)" }
	T["South"] = { vi = "Nam", ru = "Юг", es = "Sur", pt = "Sul", id = "Selatan", th = "ใต้", zh = "南", tr = "Güney", tl = "Timog" }
	T["Spanish"] = { vi = "Tiếng Tây Ban Nha", ru = "Испанский (Español)", es = "Español", pt = "Espanhol", id = "Bahasa Spanyol", th = "สเปน (Español)", zh = "西班牙语 (Español)", tr = "İspanyolca", tl = "Spanish" }
	T["Spectator & Admin Guard"] = { vi = "Cảnh báo Người xem & Admin", ru = "Защита от наблюдателей и админов", es = "Guardia de Espectadores y Admins", pt = "Guarda de Espectadores e Admins", id = "Penjaga Penonton & Admin", th = "ระบบตรวจจับผู้สังเกตการณ์/แอดมิน", zh = "旁观者与管理员检测警卫", tr = "İzleyici ve Yönetici Koruması", tl = "Spectator at Admin Guard" }
	T["Spectator Alert Radius (studs)"] = { vi = "Bán kính cảnh báo (studs)", ru = "Радиус обнаружения (стады)", es = "Radio de Alerta (studs)", pt = "Raio de Alerta (studs)", id = "Radius Peringatan (studs)", th = "ระยะตรวจจับ (studs)", zh = "旁观者警戒半径 (studs)", tr = "İzleyici Uyarı Yarıçapı (studs)", tl = "Layo ng Alerto sa Spectator (studs)" }
	T["Spectator Dwell Time (sec)"] = { vi = "Thời gian đứng gần (giây)", ru = "Время ожидания рядом (сек)", es = "Tiempo de Espera (seg)", pt = "Tempo de Permanência (seg)", id = "Waktu Diam di Dekat (detik)", th = "เวลาที่อยู่ใกล้เกินกำหนด (วินาที)", zh = "旁观停留触发时间 (秒)", tr = "Yakında Bekleme Süresi (sn)", tl = "Tagal ng Pagtambay (sec)" }
	T["Spectator Guard Action"] = { vi = "Hành động khi phát hiện", ru = "Действие при обнаружении", es = "Acción de Guardia", pt = "Ação da Guarda", id = "Aksi Penjaga Penonton", th = "การดำเนินการเมื่อพบ", zh = "检测到旁观者时执行", tr = "İzleyici Koruma Eylemi", tl = "Aksyon ng Spectator Guard" }
	T["Speed Power"] = { vi = "Tốc độ Chạy (WalkSpeed)", ru = "Скорость бега", es = "Velocidad de Movimiento", pt = "Velocidade de Corrida", id = "Kecepatan Lari", th = "ความเร็วในการวิ่ง", zh = "角色步行移动速度", tr = "Koşma Hızı", tl = "Bilis ng Takbo" }
	T["Sprinkler Position"] = { vi = "Vị trí Đặt Sprinkler", ru = "Позиция разбрызгивателя", es = "Posición del Aspersor", pt = "Posição do Aspersor", id = "Posisi Sprinkler", th = "ตำแหน่งวางสปริงเกอร์", zh = "花田内洒水器放置位置", tr = "Fıskiye Konumu", tl = "Posisyon ng Sprinkler" }
	T["Sprout Allowed Fields (Empty = All)"] = { vi = "Bãi Thả/Nhặt Sprout Cho phép", ru = "Поля для Ростков (Пусто = Все)", es = "Campos de Brotes (Vacío = Todos)", pt = "Campos de Brotos (Vazio = Todos)", id = "Ladang Sprout (Kosong = Semua)", th = "ทุ่งสำหรับต้นอ่อน (ว่าง = ทั้งหมด)", zh = "允许响应/种植豆芽的花田", tr = "İzinli Filiz Tarlaları", tl = "Mga Field ng Sprout" }
	T["Sprout Amount To Plant"] = { vi = "Số lượng Đậu Muốn trồng", ru = "Количество бобов к посадке", es = "Cantidad de Brotes a Plantar", pt = "Quantidade de Brotos", id = "Jumlah Sprout Ditanam", th = "จำนวนต้นอ่อนที่ต้องการปลูก", zh = "每次连续种植魔豆数量", tr = "Ekilecek Filiz Sayısı", tl = "Dami ng Itatanim na Sprout" }
	T["Sprout Plant Time Filter"] = { vi = "Lọc Thời điểm Trồng Đậu (Ngày/Đêm)", ru = "Фильтр времени посадки", es = "Filtro Horario para Brotes", pt = "Filtro de Horário p/ Brotos", id = "Filter Waktu Tanam Sprout", th = "ช่วงเวลาที่อนุญาตให้ปลูกต้นอ่อน", zh = "魔豆种植昼夜时间限制", tr = "Filiz Ekme Zaman Filtresi", tl = "Filter ng Oras ng Sprout" }
	T["Sprout Rarity Filter (Empty = All)"] = { vi = "Lọc Độ hiếm Chồi (Trống = Tất cả)", ru = "Фильтр редкости ростков", es = "Filtro Rareza de Brotes", pt = "Filtro Raridade de Brotos", id = "Filter Kelangkaan Sprout", th = "กรองความหายากของต้นอ่อน", zh = "仅自动参与指定稀有度豆芽", tr = "Filiz Nadirlik Filtresi", tl = "Rarity Filter ng Sprout" }
	T["Sprout/Bean Helper"] = { vi = "Alt Thả Đậu / Sprout", ru = "Помощник с бобами", es = "Ayudante de Brotes", pt = "Ajudante de Brotos", id = "Pembantu Bean/Sprout", th = "ไอดีช่วยโยนถั่ว/สเปราท์", zh = "小号 (种魔豆/撒糖豆)", tr = "Filiz/Fasulye Yardımcısı", tl = "Tagatanim ng Bean" }
	T["Sprouts & Fireflies"] = { vi = "Chồi non (Sprouts) & Đom đóm", ru = "Ростки и Светлячки", es = "Brotes y Luciérnagas", pt = "Brotos e Vagalumes", id = "Sprout & Kunang-kunang", th = "ต้นอ่อน & หิ่งห้อย", zh = "魔法豆芽与萤火虫", tr = "Filizler ve Ateşböcekleri", tl = "Mga Sprout at Alitaptap" }
	T["Stand In Precise Crosshair To Convert"] = { vi = "Đứng vào Tâm Precise để Xả nhanh", ru = "Стоять в прицеле для конверта", es = "Convertir en Mira Precise", pt = "Converter na Mira Precise", id = "Berdiri di Kekeran untuk Konversi", th = "ยืนบนเป้า Precise เพื่อแปลงน้ำผึ้ง", zh = "站在精准靶心内触发即时转换", tr = "Dönüşmek İçin Precise Nişangahında Dur", tl = "Tumayo sa Precise Crosshair para Mag-convert" }
	T["Star Saw & Coordinated Boost Orchestrator"] = { vi = "Star Saw & Điều phối Boost Đồng bộ", ru = "Звёздная пила и Оркестратор буста", es = "Sierra Estelar y Orquestador de Boost", pt = "Serra Estelar e Orquestrador de Boost", id = "Star Saw & Orkestrator Boost", th = "Star Saw และระบบบูสต์ครบชุด", zh = "星锯与一键协同增益调度", tr = "Yıldız Testere ve Boost Yöneticisi", tl = "Star Saw at Boost Orchestrator" }
	T["Star Saw Bag %"] = { vi = "Mức % Túi kích Star Saw", ru = "% для Star Saw", es = "% Bolsa para Sierra Estelar", pt = "% Bolsa para Star Saw", id = "% Tas Pakai Star Saw", th = "% กระเป๋าที่ใช้ Star Saw", zh = "触发星锯清包百分比 %", tr = "Star Saw Çanta %", tl = "Star Saw Bag %" }
	T["Start Coordinated Boost"] = { vi = "Bắt đầu Boost Đồng bộ", ru = "Запустить синхронный буст", es = "Iniciar Boost Coordinado", pt = "Iniciar Boost Coordenado", id = "Mulai Boost Terkoordinasi", th = "เริ่มบูสต์แบบประสานอัตโนมัติ", zh = "启动一键协同大爆发", tr = "Koordineli Boost Başlat", tl = "Simulan ang Coordinated Boost" }
	T["Start Field Benchmark"] = { vi = "Bắt đầu đo bãi (Benchmark)", ru = "Запустить тест полей", es = "Iniciar Benchmark", pt = "Iniciar Benchmark", id = "Mulai Benchmark Lapangan", th = "เริ่มทดสอบฟิลด์", zh = "开始对比测田", tr = "Alan Testini Başlat", tl = "Simulan ang Field Benchmark" }
	T["Start Send Webhook"] = { vi = "Bắt đầu Tự động Gửi Webhook", ru = "Запустить отправку Вебхука", es = "Iniciar Envío de Webhook", pt = "Iniciar Envio de Webhook", id = "Mulai Kirim Webhook", th = "เริ่มส่งรายงาน Webhook อัตโนมัติ", zh = "开启定时发送 Discord 报告", tr = "Webhook Gönderimini Başlat", tl = "Simulan ang Pagpadala ng Webhook" }
	T["Starts safe daily farming (Auto Dig, Farm Selected Field, Convert, Sprinkler, Anti-AFK) with Walk Around + Token."] = { vi = "Bật nhanh cấu hình cày an toàn hằng ngày (Đào, Farm Bãi, Xả mật, Sprinkler, Chống AFK) với Đi bộ + Nhặt Token.", ru = "Запускает безопасный ежедневный фарм (копание, поле, конверт, сплинкер, Анти-АФК).", es = "Inicia el farmeo seguro diario (cavar, campo, convertir, aspersor, Anti-AFK).", pt = "Inicia farm diário seguro (cavar, campo, converter, aspersor, Anti-AFK).", id = "Memulai farm harian aman (Gali, Farm Ladang, Konversi, Sprinkler, Anti-AFK).", th = "เริ่มฟาร์มประจำวันอย่างปลอดภัย (ขุด ฟาร์มทุ่ง แปลงน้ำผึ้ง สปริงเกอร์ กัน AFK) อัตโนมัติ", zh = "一键开启安全的日常采集套餐（自动挖蜜、采田、回巢、洒水、防挂机 + 走位捡牌）。", tr = "Güvenli günlük farmı (Kazma, Tarla, Dönüşüm, Fıskiye, Anti-AFK) hemen başlatır.", tl = "Agad na sinisimulan ang ligtas na farm (Auto Dig, Field, Convert, Sprinkler, Anti-AFK)." }
	T["Stick Bug Trigger Mode"] = { vi = "Chế độ Kích hoạt Stick Bug", ru = "Режим запуска Stick Bug", es = "Modo de Activar Stick Bug", pt = "Modo de Ativar Stick Bug", id = "Mode Picu Stick Bug", th = "โหมดการเรียก Stick Bug", zh = "竹节虫挑战触发模式", tr = "Stick Bug Başlatma Modu", tl = "Paraan ng Stick Bug Trigger" }
	T["Sticker"] = { vi = "Nhặt Sticker ẩn", ru = "Стикеры", es = "Stickers", pt = "Adesivos", id = "Stiker", th = "สติกเกอร์", zh = "隐藏贴纸", tr = "Çıkartma", tl = "Sticker" }
	T["Sticker Stack Mode"] = { vi = "Chế độ nạp Sticker Stack", ru = "Режим стека стикеров", es = "Modo de Sticker Stack", pt = "Modo do Sticker Stack", id = "Mode Sticker Stack", th = "โหมดเติม Sticker Stack", zh = "贴纸堆叠模式", tr = "Çıkartma Yığını Modu", tl = "Mode ng Sticker Stack" }
	T["Stickers & Server Hop"] = { vi = "Nhãn dán (Stickers) & Đổi Server", ru = "Стикеры и Смена сервера", es = "Stickers y Cambio de Servidor", pt = "Adesivos e Troca de Servidor", id = "Stiker & Pindah Server", th = "สติกเกอร์ & ย้ายเซิร์ฟเวอร์", zh = "贴纸收集与自动换服", tr = "Çıkartmalar ve Sunucu Değiştir", tl = "Stickers at Paglipat ng Server" }
	T["Stinger Reserve Floor"] = { vi = "Giữ tối thiểu Stinger (Không tiêu hết)", ru = "Резерв Жал (Stingers)", es = "Reserva Mínima de Aguijones", pt = "Reserva Mínima de Ferrões", id = "Cadangan Min Stinger", th = "สำรอง Stinger ขั้นต่ำ", zh = "毒刺库存保留下限", tr = "İğne (Stinger) Rezerv Sınırı", tl = "Reserbang Stinger Floor" }
	T["Stockings, Beesmas Feast, Honeyday Candles, Samovar, Onett's Lid Art"] = { vi = "Tất Giáng sinh, Tiệc Beesmas, Nến Honeyday, Ấm Samovar, Tác phẩm Nắp của Onett", ru = "Чулки, Пир Beesmas, Свечи Honeyday, Самовар, Крышка Onett", es = "Calcetines, Banquete Beesmas, Velas Honeyday, Samovar, Tapa de Onett", pt = "Meias, Banquete Beesmas, Velas Honeyday, Samovar, Tampa do Onett", id = "Kaus Kaki, Pesta Beesmas, Lilin Honeyday, Samovar, Seni Tutup Onett", th = "ถุงเท้า, งานเลี้ยง Beesmas, เทียน Honeyday, กาน้ำร้อน Samovar, งานศิลปะ Onett", zh = "圣诞袜、圣诞盛宴、蜂蜜日蜡烛、茶炊及 Onett 的瓶盖艺术品", tr = "Çoraplar, Beesmas Ziyafeti, Honeyday Mumları, Semaver, Onett's Lid Art", tl = "Stockings, Beesmas Feast, Honeyday Candles, Samovar, at Onett's Lid Art" }
	T["Stop / Pause All Automation"] = { vi = "Dừng / Tạm nghỉ Toàn bộ Auto", ru = "Стоп / Пауза всей автоматизации", es = "Detener / Pausar Todo", pt = "Parar / Pausar Tudo", id = "Hentikan / Jeda Semua", th = "หยุด / พักการทำงานทั้งหมด", zh = "总开关：安全暂停并记住所有状态", tr = "Tüm Otomasyonu Durdur / Duraklat", tl = "Ihinto / I-pause Lahat" }
	T["Stop All Automation"] = { vi = "Tạm dừng toàn bộ Auto", ru = "Остановить всю автоматизацию", es = "Detener Automatización", pt = "Parar Toda Automação", id = "Hentikan Semua Otomasi", th = "หยุดระบบอัตโนมัติทั้งหมด", zh = "暂停所有自动化", tr = "Tüm Otomasyonu Durdur", tl = "Itigil Lahat ng Auto" }
	T["Stop Benchmark & Apply Winner"] = { vi = "Dừng & Chọn bãi tốt nhất", ru = "Остановить и выбрать лучшее", es = "Detener y Aplicar Mejor", pt = "Parar e Aplicar Vencedor", id = "Hentikan & Pakai Pemenang", th = "หยุดและใช้ฟิลด์ที่ดีที่สุด", zh = "停止并应用最高收益田", tr = "Durdur ve Kazananı Uygula", tl = "Itigil at Gamitin ang Panalo" }
	T["Stop Boost"] = { vi = "Dừng phiên Boost", ru = "Остановить буст", es = "Detener Boost", pt = "Parar Boost", id = "Hentikan Boost", th = "หยุดบูสต์", zh = "停止协同增益", tr = "Boost Durdur", tl = "Itigil ang Boost" }
	T["Stop Farm Windy At Level"] = { vi = "Dừng đánh Windy ở Cấp độ", ru = "Остановить Windy на уровне", es = "Parar Windy al Nivel", pt = "Parar Windy no Nível", id = "Hentikan Windy di Level", th = "หยุดตี Windy เมื่อถึงเลเวล", zh = "风蜂达到指定等级后停止追击", tr = "Windy'yi Şu Seviyede Bırak", tl = "Ihinto ang Windy sa Level" }
	T["Stop On Any Gifted"] = { vi = "Dừng ngay khi Trúng Bất kỳ Gifted nào", ru = "Стоп на любой Одарённой", es = "Parar con Cualquier Gifted", pt = "Parar em Qualquer Gifted", id = "Berhenti Jika Dapat Gifted", th = "หยุดทันทีเมื่อได้ผึ้ง Gifted ใดๆ", zh = "洗出任意闪光蜂即停止", tr = "Herhangi Bir Gifted Gelince Dur", tl = "Ihinto sa Kahit Anong Gifted" }
	T["Stops benchmarking early (or applies the highest Honey/hr field to Dropdown)."] = { vi = "Dừng đo thử nghiệm sớm (hoặc áp dụng ngay bãi có Mật/giờ cao nhất vào Bãi Farm).", ru = "Останавливает тест досрочно (или применяет поле с лучшим Мёд/час).", es = "Detiene el benchmark antes (o aplica el campo con mayor Miel/hr).", pt = "Para o benchmark antes (ou aplica o campo com maior Mel/hr).", id = "Menghentikan benchmark lebih awal (atau langsung pakai ladang tercepat).", th = "หยุดทดสอบก่อนกำหนด (หรือนำทุ่งที่ทำรายได้ดีที่สุดไปใช้งานทันที)", zh = "提前结束测田（或直接把测出时产最高的田应用为主选花田）。", tr = "Testi erken durdurur (veya en yüksek Bal/saat tarlasını uygular).", tl = "Inihihinto nang maaga ang benchmark (o ginagamit ang pinakamataas na field)." }
	T["Stops the active Coordinated Boost session cleanly."] = { vi = "Dừng phiên Boost Đồng bộ đang chạy một cách an toàn.", ru = "Аккуратно останавливает активную сессию синхронного буста.", es = "Detiene limpiamente la sesión activa de Boost Coordinado.", pt = "Encerra com segurança a sessão ativa de Boost Coordenado.", id = "Menghentikan sesi Boost Terkoordinasi yang aktif dengan rapi.", th = "หยุดการทำงานของระบบบูสต์แบบประสานอย่างเรียบร้อย", zh = "安全结束当前正在进行的协同大爆发状态。", tr = "Aktif Koordineli Boost oturumunu temiz bir şekilde durdurur.", tl = "Malinis na inihihinto ang aktibong Coordinated Boost session." }
	T["Store Above (Hours)"] = { vi = "Cất vào Kho khi Trên (Giờ)", ru = "Сохранять свыше (Часов)", es = "Guardar Arriba de (Horas)", pt = "Guardar Acima de (Horas)", id = "Simpan di Atas (Jam)", th = "เก็บลงคลังเมื่อเกิน (ชั่วโมง)", zh = "花蜜超过该小时数时存入罐中", tr = "Üstünde Depola (Saat)", tl = "Itago Kapag Lampas sa (Oras)" }
	T["Store Nectar Now"] = { vi = "Cất Nectar Vào Kho Ngay", ru = "Сохранить нектар сейчас", es = "Guardar Néctar Ahora", pt = "Guardar Néctar Agora", id = "Simpan Nektar Sekarang", th = "เก็บน้ำหวานลงคลังทันที", zh = "立即将当前花蜜存入罐中", tr = "Nektarı Şimdi Depola", tl = "Itago ang Nectar Ngayon" }
	T["Stump Snail (AFK Boss)"] = { vi = "Ốc Sên (Stump Snail AFK)", ru = "Улитка (АФК Босс)", es = "Caracol (Jefe AFK)", pt = "Lesma (Chefe AFK)", id = "Siput (Bos AFK)", th = "หอยทาก (บอส AFK)", zh = "树桩蜗牛 (挂机首领)", tr = "Salyangoz (AFK Boss)", tl = "Stump Snail (AFK Boss)" }
	T["Super Anti LAG"] = { vi = "Siêu Giảm Lag (Xóa Chi tiết Nặng)", ru = "Супер Анти-Лаг (Ультра)", es = "Súper Anti Lag", pt = "Super Anti Lag", id = "Super Anti Lag", th = "ลดแล็กขั้นสูงสุด (Super)", zh = "极限去特效极简画质模式", tr = "Süper Anti Lag", tl = "Super Anti LAG" }
	T["Supreme"] = { vi = "Tối thượng (Supreme)", ru = "Высший (Supreme)", es = "Supremo", pt = "Supremo", id = "Tertinggi", th = "สูงสุด", zh = "至尊", tr = "Yüce", tl = "Supreme" }
	T["Supreme Star Amulet (SSA)"] = { vi = "Bùa Sao Tối Thượng (SSA)", ru = "Высший Звёздный Амулет (SSA)", es = "Amuleto Estrella Supremo (SSA)", pt = "Amuleto Estelar Supremo (SSA)", id = "Supreme Star Amulet (SSA)", th = "เครื่องรางดาวสูงสุด (SSA)", zh = "终极星芒护身符 (SSA)", tr = "Yüce Yıldız Muskası (SSA)", tl = "Supreme Star Amulet (SSA)" }
	T["Switch display language across tabs, sections, and controls."] = { vi = "Đổi ngôn ngữ hiển thị cho toàn bộ tab, mục và nút điều khiển.", ru = "Переключение языка интерфейса для вкладок, разделов и настроек.", es = "Cambia el idioma en pestañas, secciones y controles.", pt = "Muda o idioma de exibição em abas, seções e controles.", id = "Ubah bahasa tampilan di semua tab dan kontrol.", th = "เปลี่ยนภาษาที่แสดงผลในทุกแท็บและเมนูควบคุม", zh = "切换所有标签页、分区与控件的显示语言。", tr = "Sekmeler ve kontroller için arayüz dilini değiştirir.", tl = "Palitan ang wika ng UI sa lahat ng tab at kontrol." }
	T["Sync Transport Mode"] = { vi = "Kiểu Kết nối Đồng bộ", ru = "Способ синхронизации", es = "Modo de Transporte Sync", pt = "Modo de Transporte Sync", id = "Mode Transportasi Sync", th = "รูปแบบการซิงค์ข้อมูล", zh = "同步传输方式", tr = "Senkron İletişim Modu", tl = "Paraan ng Sync Transport" }
	T["Tab"] = { vi = "Thẻ", ru = "Вкладка", es = "Pestaña", pt = "Aba", id = "Tab", th = "แท็บ", zh = "标签页", tr = "Sekme", tl = "Tab" }
	T["Tadpole Alt"] = { vi = "Alt Nòng nọc (Tadpole)", ru = "Твинк Tadpole", es = "Alt Tadpole", pt = "Alt Tadpole", id = "Alt Tadpole", th = "ไอดีรอง Tadpole", zh = "小号 (蝌蚪造泡)", tr = "Tadpole Alt", tl = "Tadpole Alt" }
	T["Tap to the button to toggle the interface."] = { vi = "Chạm vào nút nổi để ẩn/hiện giao diện.", ru = "Нажмите кнопку для скрытия меню.", es = "Toca el botón para mostrar/ocultar.", pt = "Toque no botão para alternar.", id = "Ketuk tombol untuk buka/tutup UI.", th = "แตะปุ่มลอยเพื่อซ่อน/แสดงเมนู", zh = "点击悬浮按钮显示或隐藏界面。", tr = "Arayüz için düğmeye dokunun.", tl = "I-tap ang button para i-toggle ang UI." }
	T["Target Bee"] = { vi = "Ong Mục tiêu Cần quay", ru = "Целевая пчела", es = "Abeja Objetivo", pt = "Abelha Alvo", id = "Lebah Target", th = "ผึ้งเป้าหมาย", zh = "目标指定蜜蜂", tr = "Hedef Arı", tl = "Target na Bee" }
	T["Target Bee Count"] = { vi = "Số Ong Mục tiêu (Mở Cổng)", ru = "Целевое кол-во пчёл", es = "Cantidad Objetivo de Abejas", pt = "Quantidade Alvo de Abelhas", id = "Target Jumlah Lebah", th = "จำนวนผึ้งเป้าหมาย", zh = "自动扩巢目标蜜蜂总数", tr = "Hedef Arı Sayısı", tl = "Target na Bilang ng Bee" }
	T["Target Hive Level"] = { vi = "Cấp độ Tổ Mục tiêu", ru = "Целевой уровень улья", es = "Nivel Objetivo de Colmena", pt = "Nível Alvo da Colmeia", id = "Target Level Sarang", th = "เลเวลรังเป้าหมาย", zh = "自动升级目标蜂巢等级", tr = "Hedef Kovan Seviyesi", tl = "Target na Hive Level" }
end)(I18N_EXACT) end
do (function(T)
	T["Target Moon Amulet Stats"] = { vi = "Chỉ số Bùa Mặt Trăng Cần tìm", ru = "Статы Луны Амулета", es = "Estadísticas Amuleto Lunar", pt = "Atributos Amuleto Lunar", id = "Target Stat Moon Amulet", th = "สเตตัส Moon Amulet เป้าหมาย", zh = "目标月亮护身符属性", tr = "Hedef Ay Muskası Özellikleri", tl = "Target na Moon Amulet Stats" }
	T["Target Mutation"] = { vi = "Loại Đột biến Mục tiêu", ru = "Целевая мутация", es = "Mutación Objetivo", pt = "Mutação Alvo", id = "Target Mutasi", th = "กลายพันธุ์เป้าหมาย", zh = "目标变异属性", tr = "Hedef Mutasyon", tl = "Target na Mutation" }
	T["Target Player To Follow"] = { vi = "Người chơi Mục tiêu để Đi theo", ru = "Игрок для следования", es = "Jugador a Seguir", pt = "Jogador para Seguir", id = "Target Pemain untuk Diikuti", th = "ผู้เล่นเป้าหมายที่จะเดินตาม", zh = "选择要跟随的目标玩家", tr = "Takip Edilecek Oyuncu", tl = "Susundang Manlalaro" }
	T["Target Rarities"] = { vi = "Độ hiếm Ong Mục tiêu", ru = "Целевая редкость", es = "Rarezas Objetivo", pt = "Raridades Alvo", id = "Target Kelangkaan", th = "ความหายากเป้าหมาย", zh = "洗蜂目标稀有度", tr = "Hedef Nadirlikler", tl = "Target na Rarity" }
	T["Target SSA Passives"] = { vi = "Nội tại Sao SSA Cần tìm", ru = "Целевые пассивки SSA", es = "Pasivas SSA Objetivo", pt = "Passivas SSA Alvo", id = "Target Pasif SSA", th = "พาซซีฟ SSA เป้าหมาย", zh = "目标终极星芒被动技能", tr = "Hedef SSA Pasifleri", tl = "Target na SSA Passives" }
	T["Target SSA Stats"] = { vi = "Chỉ số Sao SSA Cần tìm", ru = "Целевые статы SSA", es = "Estadísticas SSA Objetivo", pt = "Atributos SSA Alvo", id = "Target Stat SSA", th = "สเตตัส SSA เป้าหมาย", zh = "目标终极星芒基础词条", tr = "Hedef SSA Özellikleri", tl = "Target na SSA Stats" }
	T["Task Priority Tier (1 = Highest, 8 = Lowest)"] = { vi = "Tầng Ưu tiên Tác vụ (1 = Cao nhất, 8 = Thấp nhất)", ru = "Уровень задачи (1 = Высш., 8 = Низш.)", es = "Nivel de Prioridad (1 = Máx, 8 = Mín)", pt = "Nível de Tarefa (1 = Alto, 8 = Baixo)", id = "Tingkat Prioritas (1=Tinggi, 8=Rendah)", th = "ระดับงาน (1 = สูงสุด, 8 = ต่ำสุด)", zh = "任务优先级层级 (1=最高, 8=最低)", tr = "Görev Öncelik Seviyesi (1=En Yüksek, 8=En Düşük)", tl = "Antas ng Task (1 = Pinakamataas, 8 = Pinakamababa)" }
	T["Temporarily farms any puffshroom when Puffshroom Blessing is below 100 stacks or expiring."] = { vi = "Tạm thời đi đánh bất kỳ Puffshroom nào nếu buff Puffshroom Blessing dưới 100 cộng dồn hoặc sắp hết giờ.", ru = "Временно фармит любой гриб, если бафф меньше 100 стаков или истекает.", es = "Farmea temporalmente cualquier Puffshroom si la bendición baja de 100 o expira.", pt = "Farma qualquer Puffshroom temporariamente se a bênção estiver abaixo de 100.", id = "Sementara mem-farm Puffshroom apa saja saat blessing di bawah 100 atau hampir habis.", th = "แวะไปตีเห็ดทันทีเมื่อบัฟ Puffshroom Blessing ต่ำกว่า 100 ชั้นหรือใกล้หมด", zh = "当烟雾蘑菇祝福低于 100 层或即将过期时，临时优先顺路打蘑菇续杯。", tr = "Puffshroom Kutsaması 100'ün altındaysa veya bitiyorsa geçici olarak mantar farmlar.", tl = "Pansamantalang nagfa-farm ng Puffshroom kapag wala pang 100 stacks o paubos na." }
	T["Test Webhook"] = { vi = "Gửi Thử Discord Webhook", ru = "Тест Вебхука", es = "Probar Webhook", pt = "Testar Webhook", id = "Uji Webhook", th = "ทดสอบส่ง Webhook", zh = "发送一条测试 Discord 消息", tr = "Webhook Test Et", tl = "Subukan ang Webhook" }
	T["Thai"] = { vi = "Tiếng Thái (ไทย)", ru = "Тайский (ไทย)", es = "Tailandés", pt = "Tailandês", id = "Bahasa Thailand", th = "ภาษาไทย", zh = "泰语 (ไทย)", tr = "Tayca", tl = "Thai" }
	T["The blurred background requires graphic quality 8+"] = { vi = "Nền làm mờ (Acrylic) yêu cầu mức đồ họa từ 8 trở lên", ru = "Размытие фона требует графику от 8+", es = "El fondo difuminado requiere gráficos 8+", pt = "O fundo desfocado requer gráficos 8+", id = "Latar buram butuh grafis 8+", th = "พื้นหลังเบลอต้องปรับกราฟิกระดับ 8 ขึ้นไป", zh = "毛玻璃背景需要游戏画质 8 档以上", tr = "Bulanık arka plan için grafik kalitesi 8+ gerekir", tl = "Ang blurred background ay nangangailangan ng graphics 8+" }
	T["The script has been loaded."] = { vi = "Đã tải xong script.", ru = "Скрипт загружен.", es = "Script cargado.", pt = "Script carregado.", id = "Skrip berhasil dimuat.", th = "โหลดสคริปต์เสร็จสิ้นแล้ว", zh = "脚本已加载完成。", tr = "Script yüklendi.", tl = "Na-load na ang script." }
	T["Theme"] = { vi = "Chủ đề", ru = "Тема", es = "Tema", pt = "Tema", id = "Tema", th = "ธีม", zh = "界面主题", tr = "Tema", tl = "Tema" }
	T["Ticket Reserve Floor"] = { vi = "Giữ tối thiểu Vé (Tickets)", ru = "Резерв билетов (Tickets)", es = "Reserva Mínima de Tickets", pt = "Reserva Mínima de Tickets", id = "Cadangan Min Tiket", th = "สำรองตั๋ว (Tickets) ขั้นต่ำ", zh = "门票库存保留下限", tr = "Bilet Rezerv Sınırı", tl = "Reserbang Ticket Floor" }
	T["Tickets Only (Safe)"] = { vi = "Chỉ dùng Vé (An toàn)", ru = "Только Билеты (Безопасно)", es = "Solo Tickets (Seguro)", pt = "Apenas Tickets (Seguro)", id = "Hanya Tiket (Aman)", th = "ใช้ตั๋วเท่านั้น (ปลอดภัย)", zh = "仅用门票 (绝对安全)", tr = "Yalnızca Bilet (Güvenli)", tl = "Tickets Lang (Ligtas)" }
	T["Tickets Then Whitelist"] = { vi = "Vé trước, hết thì Danh sách", ru = "Билеты, затем список", es = "Tickets luego Lista", pt = "Tickets depois Lista", id = "Tiket lalu Daftar", th = "ตั๋วก่อนแล้วค่อยรายการ", zh = "先用门票再用白名单", tr = "Önce Bilet Sonra Liste", tl = "Tickets Muna Bago List" }
	T["Timed Bosses (Vicious/Windy/Stick/Mondo/Snow)"] = { vi = "Boss Theo giờ (Vicious/Windy/Stick/Mondo/Snow)", ru = "Боссы по времени (Vicious/Windy/Stick/Mondo/Snow)", es = "Jefes de Tiempo (Vicious/Windy/Stick/Mondo/Snow)", pt = "Chefes Temporais (Vicious/Windy/Stick/Mondo/Snow)", id = "Bos Berwaktu (Vicious/Windy/Stick/Mondo/Snow)", th = "บอสตามเวลา (Vicious/Windy/Stick/Mondo/Snow)", zh = "限时世界首领 (毒刺/风蜂/竹节虫/小鸡/雪熊)", tr = "Zamanlı Bosslar (Vicious/Windy/Stick/Mondo/Snow)", tl = "Mga Timed Boss (Vicious/Windy/Stick/Mondo/Snow)" }
	T["Toggle"] = { vi = "Bật/Tắt", ru = "Переключение", es = "Alternar", pt = "Alternar", id = "Sakelar", th = "สลับเปิด/ปิด", zh = "切换开关", tr = "Aç/Kapa", tl = "I-toggle" }
	T["Toggle ON to pause every running task safely (remembers your toggles so turning OFF restores them)."] = { vi = "Bật để tạm dừng an toàn mọi tác vụ (tự nhớ cấu hình để bật lại khi tắt).", ru = "Включите для безопасной паузы всех задач (запоминает ваши переключатели).", es = "Activa para pausar todas las tareas de forma segura (recuerda tus opciones).", pt = "Ative para pausar todas as tarefas com segurança (lembra suas opções).", id = "Aktifkan untuk menjeda semua tugas dengan aman.", th = "เปิดเพื่อหยุดทุกงานชั่วคราวอย่างปลอดภัย (จำค่าเดิมไว้)", zh = "开启以安全暂停所有任务（会记住当前开关，关闭即可恢复）。", tr = "Tüm görevleri güvenle duraklatmak için açın (ayarları hatırlar).", tl = "I-on upang pansamantalang ihinto ang lahat nang ligtas." }
	T["Token"] = { vi = "Nhặt Token", ru = "Подбор токенов", es = "Tokens", pt = "Tokens", id = "Ambil Token", th = "เก็บโทเค็น", zh = "拾取令牌", tr = "Token Topla", tl = "Token" }
	T["Tokens"] = { vi = "Nhặt Token", ru = "Токены", es = "Tokens", pt = "Tokens", id = "Token", th = "เก็บโทเค็น", zh = "拾取令牌", tr = "Tokenler", tl = "Mga Token" }
	T["Top"] = { vi = "Đầu bãi", ru = "Верх", es = "Arriba", pt = "Topo", id = "Atas", th = "ด้านบน", zh = "上方", tr = "Üst", tl = "Itaas" }
	T["Total Honey"] = { vi = "Tổng Mật", ru = "Всего мёда", es = "Miel Total", pt = "Mel Total", id = "Total Madu", th = "น้ำผึ้งรวม", zh = "总蜂蜜", tr = "Toplam Bal", tl = "Kabuuang Honey" }
	T["Toys"] = { vi = "Đồ chơi / Máy", ru = "Игрушки / Автоматы", es = "Juguetes / Máquinas", pt = "Brinquedos / Máquinas", id = "Mainan / Dispenser", th = "ของเล่น / ตู้", zh = "玩具与设施", tr = "Oyuncaklar", tl = "Mga Laruan" }
	T["Transparency"] = { vi = "Độ mờ", ru = "Прозрачность", es = "Transparencia", pt = "Transparência", id = "Transparansi", th = "ความโปร่งใส", zh = "透明度", tr = "Şeffaflık", tl = "Transparency" }
	T["Truncated Numbers Only"] = { vi = "Chỉ hiện Số Rút gọn (K/M/B)", ru = "Только сокращённые числа", es = "Solo Números Abreviados", pt = "Apenas Números Abreviados", id = "Hanya Angka Singkat", th = "แสดงตัวเลขแบบย่อเท่านั้น", zh = "仅显示缩写数值 (K/M/B)", tr = "Yalnızca Kısaltılmış Sayılar", tl = "Maikling Numero Lang" }
	T["Turkish"] = { vi = "Tiếng Thổ Nhĩ Kỳ", ru = "Турецкий (Türkçe)", es = "Turco", pt = "Turco", id = "Bahasa Turki", th = "ตุรกี (Türkçe)", zh = "土耳其语 (Türkçe)", tr = "Türkçe", tl = "Turkish" }
	T["Turn ON to pause all active automation and save active toggles. Turn OFF to restore them."] = { vi = "Bật ON để tạm dừng toàn bộ auto và lưu lại trạng thái. Tắt OFF để khôi phục chạy tiếp.", ru = "Включите, чтобы поставить всё на паузу и сохранить. Выключите для продолжения.", es = "Enciende para pausar todo y guardar toggles. Apaga para restaurarlos.", pt = "Ligue para pausar tudo e salvar opções. Desligue para restaurar.", id = "Nyalakan ON untuk menjeda semua otomasi. Matikan OFF untuk melanjutkan.", th = "เปิดเพื่อหยุดระบบอัตโนมัติทั้งหมดและจำค่าเดิม ปิดเพื่อกลับมาทำงานต่อ", zh = "开启即可安全暂停所有功能并保存开关状态，关闭即恢复此前开启的所有功能。", tr = "Tüm otomasyonu duraklatmak ve kaydetmek için AÇIN. Geri yüklemek için KAPATIN.", tl = "I-ON para i-pause lahat at i-save ang toggles. I-OFF para ibalik." }
	T["Tween Speed (High-Speed Only)"] = { vi = "Tốc độ Bay Tween (Chỉ khi bật High-Speed)", ru = "Скорость Tween (Быстрый режим)", es = "Velocidad Tween (Alta Vel.)", pt = "Velocidade Tween (Alta Vel.)", id = "Kecepatan Tween (Mode Cepat)", th = "ความเร็ว Tween (เฉพาะโหมดเร็วสูง)", zh = "高速移动飞行速度 (仅开启高速模式生效)", tr = "Tween Hızı (Yalnızca Yüksek Hız)", tl = "Bilis ng Tween (High-Speed Lang)" }
	T["UI Scale"] = { vi = "Tỉ lệ kích thước UI", ru = "Масштаб интерфейса", es = "Escala de Interfaz", pt = "Escala da Interface", id = "Skala UI", th = "ขนาดหน้าต่าง (Scale)", zh = "界面缩放比例", tr = "Arayüz Ölçeği", tl = "Laki ng UI" }
	T["Unequip All Beequips"] = { vi = "Tháo toàn bộ Beequip", ru = "Снять все биквипы", es = "Desequipar Todos", pt = "Desequipar Todos", id = "Lepas Semua Beequip", th = "ถอด Beequip ทั้งหมด", zh = "一键卸下全部蜜蜂装备", tr = "Tüm Beequipleri Çıkar", tl = "Alisin Lahat ng Beequip" }
	T["Update History"] = { vi = "Lịch sử cập nhật", ru = "История обновлений", es = "Historial de Cambios", pt = "Histórico de Updates", id = "Riwayat Pembaruan", th = "ประวัติการอัปเดต", zh = "更新历史", tr = "Güncelleme Geçmişi", tl = "Kasaysayan ng Update" }
	T["Update Logs"] = { vi = "Nhật ký cập nhật", ru = "Обновления", es = "Registro de Cambios", pt = "Atualizações", id = "Log Pembaruan", th = "ประวัติอัปเดต", zh = "更新日志", tr = "Güncelleme Notları", tl = "Mga Update" }
	T["Updates the Target Player dropdown with current server players."] = { vi = "Cập nhật danh sách chọn người chơi với các người chơi đang có mặt trong server.", ru = "Обновляет список игроков для следования актуальными игроками сервера.", es = "Actualiza la lista desplegable con los jugadores actuales del servidor.", pt = "Atualiza a lista com os jogadores presentes no servidor atual.", id = "Memperbarui daftar Target Pemain sesuai pemain yang ada di server.", th = "อัปเดตรายชื่อผู้เล่นในเซิร์ฟเวอร์ปัจจุบันลงในตัวเลือกด้านบน", zh = "刷新下拉列表以显示当前服务器内所有在线玩家。", tr = "Hedef Oyuncu listesini sunucudaki mevcut oyuncularla günceller.", tl = "Ina-update ang listahan ng Target Player mula sa kasalukuyang players sa server." }
	T["Updates the live task order summary above."] = { vi = "Cập nhật bảng tóm tắt thứ tự ưu tiên tác vụ trực tiếp ở phía trên.", ru = "Обновляет живую сводку порядка задач выше.", es = "Actualiza el resumen en vivo del orden de tareas arriba.", pt = "Atualiza o resumo ao vivo da ordem de tarefas acima.", id = "Memperbarui ringkasan urutan tugas langsung di atas.", th = "อัปเดตสรุปลำดับงานแบบเรียลไทม์ที่แสดงด้านบน", zh = "手动刷新上方显示的实时任务优先级队列顺序摘要。", tr = "Yukarıdaki canlı görev sırası özetini günceller.", tl = "Ina-update ang live na buod ng ayos ng tasks sa itaas." }
	T["Use Cloud Vial During Robo Party"] = { vi = "Dùng Lọ Mây (Cloud Vial) trong Robo Party", ru = "Cloud Vial на Robo Party", es = "Usar Cloud Vial en Robo Party", pt = "Usar Cloud Vial na Robo Party", id = "Pakai Cloud Vial di Robo Party", th = "ใช้ Cloud Vial ระหว่าง Robo Party", zh = "机甲派对期间自动使用云瓶", tr = "Robo Partide Cloud Vial Kullan", tl = "Gumamit ng Cloud Vial sa Robo Party" }
	T["Use Coconut To Convert"] = { vi = "Dùng Dừa (Coconut) để Xả túi", ru = "Исп. Кокос для конверта", es = "Usar Coco para Convertir", pt = "Usar Coco p/ Converter", id = "Pakai Kelapa untuk Konversi", th = "ใช้มะพร้าวช่วยแปลงน้ำผึ้ง", zh = "允许使用椰子触发快速产蜜", tr = "Dönüştürmek İçin Hindistancevizi Kullan", tl = "Gumamit ng Coconut sa Pag-convert" }
	T["Use Common Sticker Blacklist"] = { vi = "Chặn 13 Sticker Rẻ/Thường khi Nhặt", ru = "Игнорировать частые стикеры", es = "Ignorar Stickers Comunes", pt = "Ignorar Adesivos Comuns", id = "Abaikan Stiker Umum", th = "ข้ามสติกเกอร์ธรรมดาที่ไม่มีค่า", zh = "扫描时自动忽略 13 种低价值常见贴纸", tr = "Yaygın Çıkartma Kara Listesini Kullan", tl = "Gamitin ang Common Sticker Blacklist" }
	T["Use Drives On High Rounds"] = { vi = "Dùng Drive ở Vòng Cao", ru = "Тратить Драйвы на высоких раундах", es = "Usar Drives en Rondas Altas", pt = "Usar Drives em Rounds Altos", id = "Pakai Drive di Ronde Tinggi", th = "ใช้ Drive ในรอบสูงอัตโนมัติ", zh = "高回合数自动使用驱动盘 (Drive)", tr = "Yüksek Turlarda Drive Kullan", tl = "Gumamit ng Drive sa Mataas na Round" }
	T["Use Enzymes For Converting Balloon"] = { vi = "Dùng Enzymes khi Xả Bóng Mật", ru = "Энзимы для конверта шара", es = "Usar Enzimas para Globo", pt = "Usar Enzimas p/ Balão", id = "Pakai Enzim saat Konversi Balon", th = "ใช้เอนไซม์ช่วยแปลงลูกโป่ง", zh = "转换蜂巢气球前自动使用酶加速", tr = "Balon İçin Enzim Kullan", tl = "Gumamit ng Enzymes sa Balloon" }
	T["Use Items"] = { vi = "Dùng Vật phẩm", ru = "Исп. предметы", es = "Usar Objetos", pt = "Usar Itens", id = "Pakai Item", th = "ใช้ไอเทม", zh = "使用道具", tr = "Eşya Kullan", tl = "Gamit ng Item" }
	T["Use Native Server Auto-Jelly (50x Faster)"] = { vi = "Dùng Auto-Jelly gốc của Server (Nhanh x50)", ru = "Нативный серверный Auto-Jelly (в 50x быстрее)", es = "Usar Auto-Jelly Nativo (50x Más Rápido)", pt = "Usar Auto-Jelly Nativo (50x Mais Rápido)", id = "Gunakan Auto-Jelly Asli Server (50x Cepat)", th = "ใช้ Auto-Jelly ของเซิร์ฟเวอร์ (เร็ว 50x)", zh = "启用官方服务端快速洗蜂 (快 50 倍)", tr = "Sunucu Yerel Auto-Jelly Kullan (50x Hızlı)", tl = "Gamitin ang Native Auto-Jelly (50x Mas Mabilis)" }
	T["Use Nectar Vial During Robo Party"] = { vi = "Dùng Nectar Vial trong Robo Party", ru = "Nectar Vial на Robo Party", es = "Usar Vial Néctar en Robo Party", pt = "Usar Frasco Néctar na Robo Party", id = "Pakai Vial Nektar di Robo Party", th = "ใช้ Nectar Vial ระหว่าง Robo Party", zh = "机甲派对期间使用花蜜瓶", tr = "Robo Partide Nektar Şişesi Kullan", tl = "Gumamit ng Nectar Vial sa Robo Party" }
	T["Use Neonberry First"] = { vi = "Ăn Neonberry Trước để Tăng Tỉ lệ Đột biến", ru = "Сначала Neonberry", es = "Usar Neonberry Primero", pt = "Usar Neonberry Primeiro", id = "Pakai Neonberry Dulu", th = "ใช้ Neonberry ก่อนเพื่อเพิ่มโอกาส", zh = "喂食苦莓前先喂霓虹莓提高变异率", tr = "Önce Neonberry Kullan", tl = "Gamitin Muna ang Neonberry" }
	T["Uses GetBondToLevel to feed exact Treats to your highest-priority underleveled bee."] = { vi = "Dùng GetBondToLevel để mua và cho ăn đúng số Treat cần thiết cho ong cấp thấp được ưu tiên nhất.", ru = "Использует GetBondToLevel для точного кормления самой приоритетной отстающей пчелы.", es = "Usa GetBondToLevel para dar la cantidad exacta de Treats a tu abeja prioritaria.", pt = "Usa GetBondToLevel para dar Treats exatos à sua abelha prioritária de menor nível.", id = "Memakai GetBondToLevel untuk memberi jumlah Treat pas pada lebah prioritas.", th = "คำนวณด้วย GetBondToLevel เพื่อป้อน Treat ให้พอดีกับผึ้งที่เลเวลต่ำที่สุด", zh = "读取精准升级所需好感度，用刚好够用的零食把低等级核心蜂升到目标等级。", tr = "Öncelikli düşük seviyeli arıyı beslemek için tam Treat miktarını GetBondToLevel ile verir.", tl = "Ginagamit ang GetBondToLevel para pakainin ng eksaktong Treats ang kulang sa level na bee." }
	T["Uses Micro-Converter / Coconut / Snowflake / Stinger / Instant Converters when bag reaches threshold."] = { vi = "Dùng Micro-Converter / Dừa / Bông tuyết / Stinger / Instant Converter khi túi đạt ngưỡng.", ru = "Тратит Micro-Converter / Кокос / Снежинку / Жало / Конвертер при пороге рюкзака.", es = "Usa Micro-Convertidor / Coco / Copo / Aguijón al alcanzar el límite de mochila.", pt = "Usa Micro-Conversor / Coco / Floco / Ferrão quando a mochila atingir o limite.", id = "Memakai Micro-Converter / Kelapa / Salju / Stinger saat tas mencapai batas.", th = "ใช้ Micro-Converter / มะพร้าว / เกล็ดหิมะ / Stinger อัตโนมัติเมื่อกระเป๋าถึงกำหนด", zh = "背包到达设定比例时自动消耗微转器、椰子、雪花、毒刺或即时转换卡。", tr = "Çanta eşiğe ulaşınca Micro-Converter / Hindistancevizi / Kar Tanesi / İğne kullanır.", tl = "Gumagamit ng Micro-Converter / Coconut / Snowflake / Stinger kapag puno na." }
	T["Uses Red/Blue/Yellow Cannons, Portals, and Glider for 3x-5x faster legit map travel (auto-falls back to walking)."] = { vi = "Dùng Pháo Đỏ/Xanh/Vàng, Cổng dịch chuyển & Dù lượn để bay nhanh 3x-5x hợp lệ (tự đi bộ tiếp khi hạ cánh).", ru = "Использует пушки, порталы и планер для быстрого легитного перелёта в 3-5 раз быстрее.", es = "Usa cañones rojo/azul/amarillo, portales y planeador para viajar 3x-5x más rápido.", pt = "Usa canhões vermelho/azul/amarelo, portais e planador para viajar 3x-5x mais rápido.", id = "Memakai meriam merah/biru/kuning, portal, dan glider untuk perjalanan 3x-5x lebih cepat.", th = "ใช้ปืนใหญ่ พอร์ทัล และร่มร่อนช่วยให้เดินทางเร็วขึ้น 3-5 เท่าอย่างสมจริง", zh = "自动搭配红/蓝/黄大炮、传送门与滑翔伞进行 3-5 倍合法加速跑图，落地自动步行。", tr = "3-5 kat daha hızlı meşru seyahat için Toplar, Portallar ve Planör kullanır.", tl = "Gumagamit ng Cannons, Portals, at Glider para sa 3x-5x mas mabilis na legit travel." }
	T["Uses a Stinger when bag fills past threshold while protecting your Stinger reserve."] = { vi = "Kích hoạt 1 Stinger khi túi vượt ngưỡng % (đồng thời luôn giữ an toàn số Stinger dự trữ).", ru = "Использует Жало при переполнении рюкзака, не тратя неприкосновенный резерв.", es = "Usa un Aguijón si la mochila supera el límite respetando tu reserva.", pt = "Usa um Ferrão quando a mochila passa do limite protegendo sua reserva.", id = "Menggunakan Stinger saat tas melewati batas sambil menjaga cadangan.", th = "ใช้ Stinger เมื่อกระเป๋าเกินเปอร์เซ็นต์ โดยยังคงเหลือจำนวนสำรองไว้ตามที่ตั้ง", zh = "背包超过阈值时自动触发星锯消包，同时严格保护底线毒刺库存。", tr = "Stinger rezervinizi koruyarak çanta dolduğunda bir İğne kullanır.", tl = "Gumagamit ng Stinger kapag puno ang bag habang pinoprotektahan ang reserba." }
	T["Uses the Drop Token Priority in Farming tab."] = { vi = "Sử dụng cấu hình Drop Token Priority tại tab Trang chủ.", ru = "Использует настройки приоритета дропа (Drop Token Priority) с главной вкладки.", es = "Usa la Prioridad de Drops configurada en la pestaña Principal.", pt = "Usa a Prioridade de Drops configurada na aba Principal.", id = "Menggunakan Prioritas Token Jatuh yang diatur di tab Beranda.", th = "ใช้การตั้งค่าลำดับการเก็บของดรอปจาก Drop Token Priority", zh = "沿用首页设置的“掉落物拾取优先级”规则来拾取掉落。", tr = "Drop Token Önceliği listesini kullanır.", tl = "Ginagamit ang Drop Token Priority setting." }
	T["Utility & Safety"] = { vi = "Tiện ích & An toàn", ru = "Утилиты и Защита", es = "Utilidad y Seg.", pt = "Utilidade e Seg.", id = "Utilitas & Aman", th = "เครื่องมือ/ปลอดภัย", zh = "工具与安全", tr = "Araçlar ve Güvenlik", tl = "Gamit at Ligtas" }
	T["Validates and applies the latest AI recommendation cleanly through safety guardrails."] = { vi = "Kiểm tra tính hợp lệ và áp dụng bản cấu hình AI mới nhất một cách an toàn.", ru = "Проверяет и безопасно применяет последнюю рекомендацию ИИ через защитные фильтры.", es = "Valida y aplica la última recomendación de la IA de forma segura.", pt = "Valida e aplica a última recomendação da IA com filtros de segurança.", id = "Memvalidasi dan menerapkan rekomendasi AI terbaru secara aman.", th = "ตรวจสอบความถูกต้องและนำคำแนะนำจาก AI ล่าสุดมาใช้งานอย่างปลอดภัย", zh = "通过安全护栏校验后，安全应用最新一次生成的 AI 优化建议。", tr = "En son AI önerisini güvenlik duvarlarından geçirerek temizce uygular.", tl = "Sinusuri at ligtas na inilalapat ang pinakabagong rekomendasyon ng AI." }
	T["Value"] = { vi = "Giá trị", ru = "Значение", es = "Valor", pt = "Valor", id = "Nilai", th = "ค่า", zh = "数值", tr = "Değer", tl = "Halaga" }
	T["Vicious Max Level"] = { vi = "Cấp Vicious Bee Tối đa", ru = "Макс. уровень Vicious Bee", es = "Nivel Máx. Vicious Bee", pt = "Nível Máx. Vicious Bee", id = "Level Maks Vicious Bee", th = "เลเวล Vicious Bee สูงสุด", zh = "毒刺蜂最高击杀等级", tr = "Vicious Maks. Seviye", tl = "Pinakamataas na Vicious Level" }
	T["Vicious Min Level"] = { vi = "Cấp Vicious Bee Tối thiểu", ru = "Мин. уровень Vicious Bee", es = "Nivel Mín. Vicious Bee", pt = "Nível Mín. Vicious Bee", id = "Level Min Vicious Bee", th = "เลเวล Vicious Bee ต่ำสุด", zh = "毒刺蜂最低击杀等级", tr = "Vicious Min. Seviye", tl = "Pinakamababang Vicious Level" }
	T["Vietnamese"] = { vi = "Tiếng Việt", ru = "Вьетнамский (Tiếng Việt)", es = "Vietnamita", pt = "Vietnamita", id = "Bahasa Vietnam", th = "เวียดนาม (Tiếng Việt)", zh = "越南语 (Tiếng Việt)", tr = "Vietnamca", tl = "Vietnamese" }
	T["Wait N seconds after reaching Convert Rate before converting (unless bag is 100% full)."] = { vi = "Chờ N giây sau khi chạm ngưỡng xả mật trước khi về tổ (trừ khi túi đầy 100%).", ru = "Ждёт N секунд после достижения порога конверта (если рюкзак не полон на 100%).", es = "Espera N segundos tras alcanzar el límite antes de convertir (salvo bolsa al 100%).", pt = "Aguarda N segundos após atingir o limite antes de converter (salvo bolsa 100%).", id = "Menunggu N detik setelah mencapai batas sebelum konversi (kecuali tas 100%).", th = "รอ N วินาทีหลังกระเป๋าถึงเกณฑ์ก่อนกลับรัง (ยกเว้นเต็ม 100%)", zh = "到达回巢阈值后额外等待 N 秒再回巢（除非背包已 100% 满包）。", tr = "Çanta %100 dolmadıkça dönüştürme oranına ulaşınca N saniye bekler.", tl = "Naghihintay ng N segundo bago mag-convert (maliban kung 100% puno na)." }
	T["Walk Around"] = { vi = "Đi loanh quanh", ru = "Ходить вокруг", es = "Caminar", pt = "Andar em Volta", id = "Jalan Berkeliling", th = "เดินวนรอบทุ่ง", zh = "场内巡逻走位", tr = "Etrafta Dolaş", tl = "Maglakad-lakad" }
	T["Walks to an unclaimed hive platform and claims it safely."] = { vi = "Đi bộ tới một bệ tổ ong còn trống gần nhất và nhận tổ an toàn.", ru = "Подходит к ближайшей свободной платформе улья и безопасно занимает её.", es = "Camina hasta una plataforma de colmena libre y la reclama de forma segura.", pt = "Caminha até uma plataforma de colmeia vazia e a reivindica com segurança.", id = "Berjalan ke platform sarang kosong dan mengklaimnya dengan aman.", th = "เดินไปยังฐานรังผึ้งที่ยังว่างอยู่และกดจองอย่างปลอดภัย", zh = "安全步行走到最近无人认领的蜂巢底座并认领蜂巢。", tr = "Boş bir kovan platformuna yürür ve güvenle sahiplenir.", tl = "Lumalakad sa bakanteng hive platform at ligtas na kini-claim ito." }
	T["Warn"] = { vi = "Cảnh báo", ru = "Предупредить", es = "Advertir", pt = "Avisar", id = "Peringatkan", th = "แจ้งเตือน", zh = "仅发出警告", tr = "Uyar", tl = "Magbabala" }
	T["Webhook Color"] = { vi = "Màu Khung Embed Webhook", ru = "Цвет рамки Вебхука", es = "Color de Embed Webhook", pt = "Cor do Embed Webhook", id = "Warna Embed Webhook", th = "สีกรอบข้อความ Webhook", zh = "推送消息边框颜色 (Hex)", tr = "Webhook Rengi", tl = "Kulay ng Webhook" }
	T["Webhook Graph Metric"] = { vi = "Chỉ số Vẽ Biểu đồ Webhook", ru = "Метрика графика Вебхука", es = "Métrica del Gráfico Webhook", pt = "Métrica do Gráfico Webhook", id = "Metrik Grafik Webhook", th = "ค่าที่แสดงบนกราฟ Webhook", zh = "趋势图表统计指标", tr = "Webhook Grafik Ölçütü", tl = "Sukatan ng Webhook Graph" }
	T["Webhook Graph Theme"] = { vi = "Chủ đề Màu Biểu đồ Webhook", ru = "Тема графика Вебхука", es = "Tema del Gráfico Webhook", pt = "Tema do Gráfico Webhook", id = "Tema Grafik Webhook", th = "ธีมสีกราฟ Webhook", zh = "趋势图表配色主题", tr = "Webhook Grafik Teması", tl = "Tema ng Webhook Graph" }
	T["Webhook URL"] = { vi = "Đường dẫn Discord Webhook URL", ru = "URL Discord Вебхука", es = "URL de Webhook Discord", pt = "URL do Webhook Discord", id = "URL Webhook Discord", th = "ลิงก์ Discord Webhook URL", zh = "Discord Webhook 链接地址", tr = "Webhook URL'si", tl = "Webhook URL" }
	T["West"] = { vi = "Tây", ru = "Запад", es = "Oeste", pt = "Oeste", id = "Barat", th = "ตก", zh = "西", tr = "Batı", tl = "Kanluran" }
	T["When OFF, active FieldFarming only yields to whitelisted task groups or full bag conversion."] = { vi = "Khi TẮT, lúc đang farm bãi sẽ chỉ nhường cho các nhóm được chọn trong danh sách hoặc khi đầy túi.", ru = "Когда ВЫКЛ, фарм поля уступает только выбранным категориям или полному рюкзаку.", es = "Al apagarlo, el farmeo solo cede ante la lista blanca o mochila llena.", pt = "Quando OFF, o farm só pausa para grupos da lista ou mochila cheia.", id = "Saat OFF, farming hanya mengalah pada grup whitelist atau saat tas penuh.", th = "เมื่อปิด การฟาร์มจะหยุดแทรกเฉพาะงานในรายการที่อนุญาตหรือเมื่อกระเป๋าเต็มเท่านั้น", zh = "关闭时，田间采集仅让位给白名单内的任务分组或满包回巢产蜜。", tr = "KAPALIYKEN, tarla farmı yalnızca izinli gruplara veya tam çanta dönüşümüne yol verir.", tl = "Kapag naka-OFF, magbibigay-daan lang ang farm sa whitelisted groups o punong bag." }
	T["White"] = { vi = "Trắng", ru = "Белый", es = "Blanco", pt = "Branco", id = "Putih", th = "สีขาว", zh = "白色", tr = "Beyaz", tl = "Puti" }
	T["White Brick Field"] = { vi = "Bãi Gạch Trắng", ru = "Белое кирпичное поле", es = "Campo Ladrillos Blanco", pt = "Campo Tijolos Branco", id = "Ladang Bata Putih", th = "ทุ่งอิฐขาว", zh = "白色砖块田", tr = "Beyaz Tuğla Tarlası", tl = "White Brick Field" }
	T["White Field Mask"] = { vi = "Mặt nạ Bãi Trắng", ru = "Маска для белых полей", es = "Máscara Campo Blanco", pt = "Máscara Campo Branco", id = "Masker Ladang Putih", th = "หน้ากากทุ่งสีขาว", zh = "白色花田专用面具", tr = "Beyaz Tarla Maskesi", tl = "Maskara sa White Field" }
	T["White Hive Gummy"] = { vi = "Tổ Trắng Gummy", ru = "Белый улей Gummy", es = "Colmena Blanca Gummy", pt = "Colmeia Branca Gummy", id = "Hive Putih Gummy", th = "รังขาว Gummy", zh = "白蜂胶星", tr = "Beyaz Gummy", tl = "White Hive Gummy" }
	T["White Screen (3D Rendering Off)"] = { vi = "Màn hình Trắng (Tắt Render 3D Tiết kiệm Pin/CPU)", ru = "Белый экран (Откл. 3D рендер)", es = "Pantalla Blanca (Sin 3D)", pt = "Tela Branca (Sem Render 3D)", id = "Layar Putih (Matikan 3D)", th = "หน้าจอขาว (ปิด 3D ลดสเปค)", zh = "白屏极简挂机 (关闭 3D 渲染极度省资源)", tr = "Beyaz Ekran (3D Render Kapalı)", tl = "White Screen (Walang 3D Render)" }
end)(I18N_EXACT) end
do (function(T)
	T["Whitelist Mob Drops"] = { vi = "Chỉ nhặt Đồ từ Boss/Quái đã chọn", ru = "Белый список дропа боссов", es = "Lista Blanca Botín Mobs/Jefes", pt = "Lista Branca Drops Chefes", id = "Daftar Putih Drop Bos/Mob", th = "เก็บของดรอปเฉพาะจากบอส/มอนที่เลือก", zh = "仅拾取选定首领与怪物的掉落", tr = "İzinli Canavar Ganimetleri", tl = "Whitelist ng Mob Drops" }
	T["Whitelisted Stickers Only"] = { vi = "Chỉ Sticker trong Danh sách", ru = "Только из белого списка", es = "Solo Lista Blanca", pt = "Apenas Lista Branca", id = "Hanya Daftar Putih", th = "เฉพาะสติกเกอร์ที่กำหนด", zh = "仅消耗白名单贴纸", tr = "Yalnızca Beyaz Liste", tl = "Whitelist Lang" }
	T["Wind Shrine"] = { vi = "Đền Thờ Gió (Wind Shrine)", ru = "Святилище ветра (Wind Shrine)", es = "Santuario del Viento", pt = "Santuário do Vento", id = "Kuil Angin (Wind Shrine)", th = "ศาลเจ้าสายลม (Wind Shrine)", zh = "风神祭坛自动捐献", tr = "Rüzgar Tapınağı (Wind Shrine)", tl = "Wind Shrine" }
	T["Window Transparency"] = { vi = "Độ trong suốt cửa sổ", ru = "Прозрачность окна", es = "Transparencia", pt = "Transparência", id = "Transparansi Jendela", th = "ความโปร่งใสหน้าต่าง", zh = "窗口透明度", tr = "Pencere Şeffaflığı", tl = "Transparency ng Window" }
	T["Yes"] = { vi = "Có", ru = "Да", es = "Sí", pt = "Sim", id = "Ya", th = "ใช่", zh = "是", tr = "Evet", tl = "Oo" }
	T["default"] = { vi = "mặc định", ru = "по умолчанию", es = "predeterminado", pt = "padrão", id = "default", th = "ค่าเริ่มต้น", zh = "默认", tr = "varsayılan", tl = "default" }
	T["e.g. Should I save for Diamond Mask or buy hive slots?"] = { vi = "VD: Nên tích mua Diamond Mask hay mở thêm ô tổ?", ru = "Напр.: Копить на Diamond Mask или слоты улья?", es = "Ej: ¿Ahorrar para Diamond Mask o espacios?", pt = "Ex: Economizar para Diamond Mask ou slots?", id = "Misal: Nabung Diamond Mask atau slot sarang?", th = "เช่น ควรเก็บซื้อ Diamond Mask หรือสล็อตผึ้งดี?", zh = "例如：我该先存钻石面具还是买蜂巢格？", tr = "Örn: Diamond Mask mı kovan yuvası mı alayım?", tl = "Hal: Mag-ipon para sa Diamond Mask o hive slot?" }
	T["ex: 0xfcdf03 or #fcdf03"] = { vi = "VD: 0xfcdf03 hoặc #fcdf03", ru = "Напр.: 0xfcdf03 или #fcdf03", es = "Ej: 0xfcdf03 o #fcdf03", pt = "Ex: 0xfcdf03 ou #fcdf03", id = "Misal: 0xfcdf03 atau #fcdf03", th = "เช่น 0xfcdf03 หรือ #fcdf03", zh = "例如: 0xfcdf03 或 #fcdf03", tr = "Örn: 0xfcdf03 veya #fcdf03", tl = "Hal: 0xfcdf03 o #fcdf03" }
	T["ex: 123456"] = { vi = "VD: 123456", ru = "Напр.: 123456", es = "Ej: 123456", pt = "Ex: 123456", id = "Misal: 123456", th = "เช่น 123456", zh = "例如: 123456", tr = "Örn: 123456", tl = "Hal: 123456" }
	T["none"] = { vi = "không có", ru = "нет", es = "ninguno", pt = "nenhum", id = "tidak ada", th = "ไม่มี", zh = "无", tr = "yok", tl = "wala" }
end)(I18N_EXACT) end

local I18N_PREFIXES = {
	{ prefix = "Bee Swarm Simulator Remake | Latest Update: ", map = { vi = "Bee Swarm Simulator Remake | Cập nhật: ", ru = "Bee Swarm Simulator Remake | Обновление: ", es = "Bee Swarm Simulator Remake | Última Act.: ", pt = "Bee Swarm Simulator Remake | Atualização: ", id = "Bee Swarm Simulator Remake | Pembaruan: ", th = "Bee Swarm Simulator Remake | อัปเดตล่าสุด: ", zh = "Bee Swarm Simulator Remake | 最新更新: ", tr = "Bee Swarm Simulator Remake | Son Güncelleme: ", tl = "Bee Swarm Simulator Remake | Huling Update: " } },
	{ prefix = "Latest Update: ", map = { vi = "Cập nhật mới nhất: ", ru = "Последнее обновление: ", es = "Última Act.: ", pt = "Última Atualização: ", id = "Pembaruan Terbaru: ", th = "อัปเดตล่าสุด: ", zh = "最新更新: ", tr = "Son Güncelleme: ", tl = "Pinakabagong Update: " } },
	{ prefix = "Total Updates Logged: ", map = { vi = "Tổng số bản cập nhật: ", ru = "Всего обновлений: ", es = "Total de actualizaciones: ", pt = "Total de atualizações: ", id = "Total pembaruan: ", th = "จำนวนอัปเดตทั้งหมด: ", zh = "已记录更新总数: ", tr = "Toplam güncelleme: ", tl = "Kabuuang update: " } },
	{ prefix = "Current autoload config: ", map = { vi = "Cấu hình tự tải hiện tại: ", ru = "Автозагрузка конфига: ", es = "Perfil auto-cargado: ", pt = "Config. automática: ", id = "Konfig muat otomatis: ", th = "ค่าโหลดอัตโนมัติ: ", zh = "当前自动加载配置: ", tr = "Otomatik yüklenen: ", tl = "Kasalukuyang autoload: " } },
	{ prefix = "Took: ", map = { vi = "Mất: ", ru = "Время: ", es = "Tardó: ", pt = "Tempo: ", id = "Waktu: ", th = "ใช้เวลา: ", zh = "耗时: ", tr = "Süre: ", tl = "Inabot: " } },
	{ prefix = "Search Results (", map = { vi = "Kết quả tìm (", ru = "Результаты (", es = "Resultados (", pt = "Resultados (", id = "Hasil Cari (", th = "ผลลัพธ์ (", zh = "搜索结果 (", tr = "Sonuçlar (", tl = "Resulta (" } },
	{ prefix = "Failed to load autoload config: ", map = { vi = "Lỗi tải cấu hình tự động: ", ru = "Ошибка автозагрузки: ", es = "Error al autocargar: ", pt = "Erro ao autocarregar: ", id = "Gagal muat otomatis: ", th = "โหลดค่าอัตโนมัติไม่สำเร็จ: ", zh = "自动加载配置失败: ", tr = "Otomatik yükleme hatası: ", tl = "Nabigo ang autoload: " } },
	{ prefix = "Failed to save config: ", map = { vi = "Lỗi lưu cấu hình: ", ru = "Ошибка сохранения: ", es = "Error al guardar: ", pt = "Erro ao salvar: ", id = "Gagal simpan konfig: ", th = "บันทึกไม่สำเร็จ: ", zh = "保存配置失败: ", tr = "Kaydetme hatası: ", tl = "Nabigo sa pag-save: " } },
	{ prefix = "Failed to load config: ", map = { vi = "Lỗi tải cấu hình: ", ru = "Ошибка загрузки: ", es = "Error al cargar: ", pt = "Erro ao carregar: ", id = "Gagal muat konfig: ", th = "โหลดไม่สำเร็จ: ", zh = "加载配置失败: ", tr = "Yükleme hatası: ", tl = "Nabigo sa pag-load: " } },
	{ prefix = "Failed to overwrite config: ", map = { vi = "Lỗi ghi đè cấu hình: ", ru = "Ошибка перезаписи: ", es = "Error al sobrescribir: ", pt = "Erro ao sobrescrever: ", id = "Gagal menimpa konfig: ", th = "บันทึกทับไม่สำเร็จ: ", zh = "覆盖配置失败: ", tr = "Üzerine yazma hatası: ", tl = "Nabigo sa pag-overwrite: " } },
}

local I18N_PATTERNS = {
	vi = { " BẬT", " mục", " đã chọn", "Chu kỳ ", " Bãi", " Chậu", "Đã đặt tự tải ", "Đã tự tải cấu hình ", "Đã tạo cấu hình ", "Đã tải cấu hình ", "Đã ghi đè cấu hình ", "Đã áp dụng thành công ", " cài đặt.", "Túi " },
	ru = { " ВКЛ", " эл.", " выбрано", "Цикл ", " Поле", " Плантер", "Автозагрузка: ", "Автозагружен конфиг ", "Создан конфиг ", "Загружен конфиг ", "Перезаписан конфиг ", "Успешно применено ", " настроек.", "Рюкзак " },
	es = { " ACT.", " elem.", " selecc.", "Ciclo ", " Campo", " Maceta", "Auto-carga: ", "Auto-cargado ", "Creado perfil ", "Cargado perfil ", "Sobrescrito ", "Se aplicaron ", " ajustes.", "Bolsa " },
	pt = { " ATIV.", " itens", " selec.", "Ciclo ", " Campo", " Vaso", "Auto-carregar: ", "Auto-carregado ", "Criada config ", "Carregada config ", "Sobrescrita ", "Aplicadas ", " configurações.", "Mochila " },
	id = { " ON", " item", " dipilih", "Siklus ", " Ladang", " Planter", "Muat otomatis: ", "Otomatis dimuat ", "Dibuat konfig ", "Dimuat konfig ", "Ditimpakan ", "Berhasil menerapkan ", " pengaturan.", "Tas " },
	th = { " เปิด", " รายการ", " เลือกแล้ว", "รอบที่ ", " ทุ่ง", " กระถาง", "ตั้งโหลดอัตโนมัติ: ", "โหลดอัตโนมัติ ", "สร้างไฟล์ ", "โหลดไฟล์ ", "บันทึกทับ ", "นำเข้าสำเร็จ ", " รายการ", "กระเป๋า " },
	zh = { " 开", " 项", " 已选", "循环 ", " 花田", " 种植盆", "已设为自动加载 ", "已自动加载配置 ", "已创建配置 ", "已加载配置 ", "已覆盖配置 ", "成功应用 ", " 项设置。", "背包 " },
	tr = { " AÇIK", " öğe", " seçili", "Döngü ", " Tarla", " Saksı", "Otomatik yükleme: ", "Otomatik yüklendi ", "Oluşturuldu ", "Yüklendi ", "Üzerine yazıldı ", "Başarıyla uygulandı: ", " ayar.", "Çanta " },
	tl = { " ON", " item", " napili", "Cycle ", " Field", " Planter", "Naka-autoload: ", "Na-autoload ", "Nagawa ang config ", "Na-load ang config ", "Na-overwrite ", "Matagumpay na nailapat ang ", " settings.", "Bag " },
}

local I18N_TOKENS = {}
do (function(M)
	local list = {
		{ "Balanced - Uptime & conversion look healthy.", "Cân bằng - Thời gian chạy & xả mật đều ổn định." },
		{ "Collecting session samples...", "Đang thu thập dữ liệu phiên..." },
		{ "No active planters planted (0/3).", "Chưa có chậu cây nào đang trồng (0/3)." },
		{ "Next Optimal Upgrades:", "Nâng cấp Tối ưu Tiếp theo:" },
		{ "Guardrail Warnings:", "Cảnh báo An toàn:" },
		{ "Recommended Field:", "Bãi Đề xuất:" },
		{ "Bosses Ready: ", "Boss Sẵn sàng: " },
		{ "Loot Queue: ", "Chờ nhặt: " },
		{ "WindyFavor: ", "Điểm WindyFavor: " },
		{ "HighSpeed: ", "Tốc độ cao: " },
		{ "ShadowBan: ", "ShadowBan: " },
		{ "Spectators: ", "Người xem: " },
		{ "Objective: ", "Mục tiêu: " },
		{ "Planters (", "Chậu cây (" },
		{ "Spawners: ", "Bãi quái/Boss: " },
		{ "Nectars: ", "Nectar: " },
		{ "Insight: ", "Nhận định: " },
		{ "Testing ", "Đang đo " },
		{ "Winner: ", "Tốt nhất: " },
		{ "Completed!", "Hoàn tất!" },
		{ "None planted", "Chưa trồng" },
		{ "Safety: ", "An toàn: " },
		{ "Preset: ", "Mẫu: " },
		{ "Uptime: ", "Thời gian chạy: " },
		{ "Status: ", "Trạng thái: " },
		{ "Active: ", "Đang bật: " },
		{ "Saved: ", "Đã lưu: " },
		{ "State: ", "Trạng thái: " },
		{ "Task: ", "Tác vụ: " },
		{ "Field: ", "Bãi: " },
		{ "Total: ", "Tổng: " },
		{ "Rate: ", "Tốc độ: " },
		{ "Quest: ", "Nhiệm vụ: " },
		{ "Buffs: ", "Buff: " },
		{ "Time: ", "Thời gian: " },
		{ "Mode: ", "Chế độ: " },
		{ "Role: ", "Vai trò: " },
		{ "Stage: ", "Giai đoạn: " },
		{ "Bees: ", "Số ong: " },
		{ "Honey: ", "Mật: " },
		{ "Gear: ", "Trang bị: " },
		{ "Mob: ", "Quái: " },
		{ "Bag: ", "Túi: " },
		{ "Admin: ", "Admin: " },
		{ "Stealth: ", "Ẩn danh: " },
		{ "RUNNING", "ĐANG CHẠY" },
		{ "PAUSED", "TẠM DỪNG" },
		{ "CLEAN", "SẠCH (AN TOÀN)" },
		{ "READY!", "SẴN SÀNG!" },
		{ "ALIVE", "ĐANG SỐNG" },
		{ ": Ready", ": Sẵn sàng" },
		{ ": LIVE", ": ĐANG SỐNG" },
		{ " ready:", " sẵn sàng:" },
		{ "Main Carry", "Acc Chính (Carry)" },
		{ "File IPC (Same PC)", "File IPC (Chung 1 máy)" },
		{ "In-Game Passive (Cross-Device)", "Trong Game (Khác máy)" },
		{ "pending", "đang chờ" },
		{ " session)", " phiên)" },
		{ "/hr | ", "/giờ | " },
		{ "/day", "/ngày" },
		{ " active]", " đang nhận]" },
		{ " active:", " đang nhận:" },
		{ "Safe (", "An toàn (" },
		{ "HighSpeed (", "Tốc độ cao (" },
		{ "FLAGGED (", "CẢNH BÁO (" },
		{ "Farm ", "Farm " },
		{ "Conv ", "Xả túi " },
		{ "Combat ", "Đánh " },
		{ "Quest ", "NV " },
		{ "- Added: ", "- Đã thêm: " },
		{ "- Fixed: ", "- Đã sửa: " },
		{ "- Improved: ", "- Cải thiện: " },
		{ "- Changed: ", "- Thay đổi: " },
		{ "- Updated: ", "- Cập nhật: " },
		{ ": Idle", ": Nghỉ" },
		{ "| Idle", "| Nghỉ" },
		{ ": None", ": Không" },
		{ "| None", "| Không" },
	}
	M["vi"] = list
end)(I18N_TOKENS) end
do (function(M)
	local list = {
		{ "Balanced - Uptime & conversion look healthy.", "Баланс — время работы и конверт в норме." },
		{ "Collecting session samples...", "Сбор данных сессии..." },
		{ "No active planters planted (0/3).", "Нет посаженных плантеров (0/3)." },
		{ "Next Optimal Upgrades:", "Следующие улучшения:" },
		{ "Guardrail Warnings:", "Предупреждения:" },
		{ "Recommended Field:", "Рекомендуемое поле:" },
		{ "Bosses Ready: ", "Боссы готовы: " },
		{ "Loot Queue: ", "Очередь лута: " },
		{ "HighSpeed: ", "Быстрый реж.: " },
		{ "Spectators: ", "Наблюдатели: " },
		{ "Objective: ", "Цель: " },
		{ "Planters (", "Плантеры (" },
		{ "Spawners: ", "Спавнеры: " },
		{ "Nectars: ", "Нектары: " },
		{ "Insight: ", "Анализ: " },
		{ "Testing ", "Тест " },
		{ "Winner: ", "Лучшее: " },
		{ "Completed!", "Завершено!" },
		{ "None planted", "Не посажены" },
		{ "Safety: ", "Защита: " },
		{ "Preset: ", "Профиль: " },
		{ "Uptime: ", "Время: " },
		{ "Status: ", "Статус: " },
		{ "Active: ", "Активен: " },
		{ "Saved: ", "Сохран.: " },
		{ "State: ", "Состояние: " },
		{ "Task: ", "Задача: " },
		{ "Field: ", "Поле: " },
		{ "Total: ", "Всего: " },
		{ "Rate: ", "Скорость: " },
		{ "Quest: ", "Квест: " },
		{ "Buffs: ", "Баффы: " },
		{ "Time: ", "Время: " },
		{ "Mode: ", "Режим: " },
		{ "Role: ", "Роль: " },
		{ "Stage: ", "Этап: " },
		{ "Bees: ", "Пчёлы: " },
		{ "Honey: ", "Мёд: " },
		{ "Gear: ", "Снаряж.: " },
		{ "Mob: ", "Моб: " },
		{ "Bag: ", "Рюкзак: " },
		{ "RUNNING", "РАБОТАЕТ" },
		{ "PAUSED", "ПАУЗА" },
		{ "CLEAN", "ЧИСТО" },
		{ "READY!", "ГОТОВО!" },
		{ "ALIVE", "ЖИВ" },
		{ ": Ready", ": Готов" },
		{ ": LIVE", ": В СЕТИ" },
		{ " ready:", " готово:" },
		{ "Main Carry", "Основа (Main Carry)" },
		{ "File IPC (Same PC)", "Файл IPC (Один ПК)" },
		{ "In-Game Passive (Cross-Device)", "В игре (Другой ПК)" },
		{ "pending", "в очереди" },
		{ " session)", " сессия)" },
		{ "/hr | ", "/ч | " },
		{ "/day", "/день" },
		{ " active]", " актив.]" },
		{ " active:", " актив.:" },
		{ "Safe (", "Безопасно (" },
		{ "HighSpeed (", "Быстро (" },
		{ "FLAGGED (", "ФЛАГ (" },
		{ "Farm ", "Фарм " },
		{ "Conv ", "Сбыт " },
		{ "Combat ", "Бой " },
		{ "Quest ", "Квест " },
		{ "- Added: ", "- Добавлено: " },
		{ "- Fixed: ", "- Исправлено: " },
		{ "- Improved: ", "- Улучшено: " },
		{ "- Updated: ", "- Обновлено: " },
		{ ": Idle", ": Ожидание" },
		{ "| Idle", "| Ожидание" },
		{ ": None", ": Нет" },
		{ "| None", "| Нет" },
	}
	M["ru"] = list
end)(I18N_TOKENS) end
do (function(M)
	local list = {
		{ "Balanced - Uptime & conversion look healthy.", "Equilibrado: actividad y conversión saludables." },
		{ "Collecting session samples...", "Recopilando datos de sesión..." },
		{ "No active planters planted (0/3).", "Sin macetas plantadas (0/3)." },
		{ "Next Optimal Upgrades:", "Siguientes Mejoras:" },
		{ "Guardrail Warnings:", "Avisos de Seguridad:" },
		{ "Recommended Field:", "Campo Recomendado:" },
		{ "Bosses Ready: ", "Jefes Listos: " },
		{ "Loot Queue: ", "Cola Botín: " },
		{ "Objective: ", "Objetivo: " },
		{ "Planters (", "Macetas (" },
		{ "Spawners: ", "Spawns: " },
		{ "Nectars: ", "Néctares: " },
		{ "Insight: ", "Análisis: " },
		{ "Testing ", "Probando " },
		{ "Winner: ", "Ganador: " },
		{ "Completed!", "¡Completado!" },
		{ "None planted", "Ninguna" },
		{ "Safety: ", "Seguridad: " },
		{ "Preset: ", "Perfil: " },
		{ "Uptime: ", "Tiempo: " },
		{ "Status: ", "Estado: " },
		{ "Active: ", "Activo: " },
		{ "Saved: ", "Guardado: " },
		{ "State: ", "Estado: " },
		{ "Task: ", "Tarea: " },
		{ "Field: ", "Campo: " },
		{ "Total: ", "Total: " },
		{ "Rate: ", "Ritmo: " },
		{ "Quest: ", "Misión: " },
		{ "Buffs: ", "Buffs: " },
		{ "Time: ", "Tiempo: " },
		{ "Mode: ", "Modo: " },
		{ "Role: ", "Rol: " },
		{ "Bees: ", "Abejas: " },
		{ "Honey: ", "Miel: " },
		{ "Gear: ", "Equipo: " },
		{ "Mob: ", "Mob: " },
		{ "Bag: ", "Mochila: " },
		{ "RUNNING", "EJECUTANDO" },
		{ "PAUSED", "PAUSADO" },
		{ "CLEAN", "LIMPIO" },
		{ "READY!", "¡LISTO!" },
		{ "ALIVE", "VIVO" },
		{ ": Ready", ": Listo" },
		{ ": LIVE", ": ACTIVO" },
		{ " ready:", " listos:" },
		{ "Main Carry", "Cuenta Principal" },
		{ "File IPC (Same PC)", "Archivo IPC (Mismo PC)" },
		{ "In-Game Passive (Cross-Device)", "En Juego (Otro disp.)" },
		{ "pending", "pendientes" },
		{ " session)", " sesión)" },
		{ "/hr | ", "/hr | " },
		{ "/day", "/día" },
		{ " active]", " activas]" },
		{ "Safe (", "Seguro (" },
		{ "HighSpeed (", "Alta Vel. (" },
		{ "FLAGGED (", "ALERTA (" },
		{ "- Added: ", "- Añadido: " },
		{ "- Fixed: ", "- Corregido: " },
		{ "- Improved: ", "- Mejorado: " },
		{ ": Idle", ": Inactivo" },
		{ "| Idle", "| Inactivo" },
		{ ": None", ": Ninguno" },
		{ "| None", "| Ninguno" },
	}
	M["es"] = list
end)(I18N_TOKENS) end
do (function(M)
	local list = {
		{ "Balanced - Uptime & conversion look healthy.", "Equilibrado - Tempo e conversão saudáveis." },
		{ "Collecting session samples...", "Coletando dados da sessão..." },
		{ "No active planters planted (0/3).", "Nenhum vaso plantado (0/3)." },
		{ "Next Optimal Upgrades:", "Próximos Upgrades:" },
		{ "Guardrail Warnings:", "Alertas de Segurança:" },
		{ "Recommended Field:", "Campo Recomendado:" },
		{ "Bosses Ready: ", "Chefes Prontos: " },
		{ "Loot Queue: ", "Fila de Loot: " },
		{ "Objective: ", "Objetivo: " },
		{ "Planters (", "Vasos (" },
		{ "Spawners: ", "Spawns: " },
		{ "Nectars: ", "Néctares: " },
		{ "Insight: ", "Análise: " },
		{ "Testing ", "Testando " },
		{ "Winner: ", "Vencedor: " },
		{ "Completed!", "Concluído!" },
		{ "None planted", "Nenhum" },
		{ "Safety: ", "Segurança: " },
		{ "Preset: ", "Perfil: " },
		{ "Uptime: ", "Tempo: " },
		{ "Status: ", "Status: " },
		{ "Active: ", "Ativo: " },
		{ "Saved: ", "Salvo: " },
		{ "State: ", "Estado: " },
		{ "Task: ", "Tarefa: " },
		{ "Field: ", "Campo: " },
		{ "Total: ", "Total: " },
		{ "Rate: ", "Taxa: " },
		{ "Quest: ", "Missão: " },
		{ "Buffs: ", "Buffs: " },
		{ "Time: ", "Tempo: " },
		{ "Mode: ", "Modo: " },
		{ "Role: ", "Função: " },
		{ "Bees: ", "Abelhas: " },
		{ "Honey: ", "Mel: " },
		{ "Gear: ", "Equip.: " },
		{ "Bag: ", "Mochila: " },
		{ "RUNNING", "RODANDO" },
		{ "PAUSED", "PAUSADO" },
		{ "CLEAN", "LIMPO" },
		{ "READY!", "PRONTO!" },
		{ "ALIVE", "VIVO" },
		{ ": Ready", ": Pronto" },
		{ ": LIVE", ": VIVO" },
		{ " ready:", " prontos:" },
		{ "Main Carry", "Conta Principal" },
		{ "File IPC (Same PC)", "Arquivo IPC (Mesmo PC)" },
		{ "In-Game Passive (Cross-Device)", "No Jogo (Outro PC)" },
		{ "pending", "pendentes" },
		{ " session)", " sessão)" },
		{ "/day", "/dia" },
		{ " active]", " ativas]" },
		{ "Safe (", "Seguro (" },
		{ "- Added: ", "- Adicionado: " },
		{ "- Fixed: ", "- Corrigido: " },
		{ "- Improved: ", "- Melhorado: " },
		{ ": Idle", ": Ocioso" },
		{ "| Idle", "| Ocioso" },
		{ ": None", ": Nenhum" },
		{ "| None", "| Nenhum" },
	}
	M["pt"] = list
end)(I18N_TOKENS) end
do (function(M)
	local list = {
		{ "Balanced - Uptime & conversion look healthy.", "Seimbang - Durasi & konversi terlihat sehat." },
		{ "Collecting session samples...", "Mengumpulkan sampel sesi..." },
		{ "No active planters planted (0/3).", "Belum ada planter ditanam (0/3)." },
		{ "Next Optimal Upgrades:", "Upgrade Optimal Berikutnya:" },
		{ "Guardrail Warnings:", "Peringatan Keamanan:" },
		{ "Recommended Field:", "Ladang Disarankan:" },
		{ "Bosses Ready: ", "Bos Siap: " },
		{ "Loot Queue: ", "Antrean Loot: " },
		{ "Objective: ", "Target: " },
		{ "Planters (", "Planter (" },
		{ "Nectars: ", "Nektar: " },
		{ "Insight: ", "Analisis: " },
		{ "Testing ", "Menguji " },
		{ "Winner: ", "Pemenang: " },
		{ "Completed!", "Selesai!" },
		{ "None planted", "Kosong" },
		{ "Safety: ", "Keamanan: " },
		{ "Preset: ", "Preset: " },
		{ "Uptime: ", "Aktif: " },
		{ "Status: ", "Status: " },
		{ "Active: ", "Aktif: " },
		{ "Saved: ", "Tersimpan: " },
		{ "State: ", "Status: " },
		{ "Task: ", "Tugas: " },
		{ "Field: ", "Ladang: " },
		{ "Total: ", "Total: " },
		{ "Rate: ", "Laju: " },
		{ "Quest: ", "Misi: " },
		{ "Time: ", "Waktu: " },
		{ "Mode: ", "Mode: " },
		{ "Role: ", "Peran: " },
		{ "Bees: ", "Lebah: " },
		{ "Honey: ", "Madu: " },
		{ "Bag: ", "Tas: " },
		{ "RUNNING", "BERJALAN" },
		{ "PAUSED", "DIJEDA" },
		{ "CLEAN", "BERSIH" },
		{ "READY!", "SIAP!" },
		{ "ALIVE", "HIDUP" },
		{ ": Ready", ": Siap" },
		{ ": LIVE", ": AKTIF" },
		{ " ready:", " siap:" },
		{ "Main Carry", "Akun Utama (Carry)" },
		{ "File IPC (Same PC)", "File IPC (1 PC)" },
		{ "In-Game Passive (Cross-Device)", "Pasif In-Game" },
		{ "pending", "menunggu" },
		{ " session)", " sesi)" },
		{ "/hr | ", "/jam | " },
		{ "/day", "/hari" },
		{ " active]", " aktif]" },
		{ "Safe (", "Aman (" },
		{ "- Added: ", "- Ditambah: " },
		{ "- Fixed: ", "- Diperbaiki: " },
		{ "- Improved: ", "- Ditingkatkan: " },
		{ ": Idle", ": Diam" },
		{ "| Idle", "| Diam" },
		{ ": None", ": Tidak ada" },
		{ "| None", "| Tidak ada" },
	}
	M["id"] = list
end)(I18N_TOKENS) end
do (function(M)
	local list = {
		{ "Balanced - Uptime & conversion look healthy.", "สมดุล — เวลาทำงานและแปลงน้ำผึ้งปกติ" },
		{ "Collecting session samples...", "กำลังเก็บข้อมูลเซสชัน..." },
		{ "No active planters planted (0/3).", "ยังไม่มีกระถางที่ปลูกอยู่ (0/3)" },
		{ "Next Optimal Upgrades:", "การอัปเกรดที่แนะนำถัดไป:" },
		{ "Guardrail Warnings:", "คำเตือนความปลอดภัย:" },
		{ "Recommended Field:", "ทุ่งที่แนะนำ:" },
		{ "Bosses Ready: ", "บอสที่พร้อม: " },
		{ "Loot Queue: ", "คิวเก็บของ: " },
		{ "Objective: ", "เป้าหมาย: " },
		{ "Planters (", "กระถาง (" },
		{ "Spawners: ", "จุดเกิด: " },
		{ "Nectars: ", "น้ำหวาน: " },
		{ "Insight: ", "สรุปผล: " },
		{ "Testing ", "กำลังทดสอบ " },
		{ "Winner: ", "ทุ่งที่ดีที่สุด: " },
		{ "Completed!", "เสร็จสิ้น!" },
		{ "None planted", "ยังไม่ปลูก" },
		{ "Safety: ", "ความปลอดภัย: " },
		{ "Preset: ", "พรีเซ็ต: " },
		{ "Uptime: ", "เวลาเปิด: " },
		{ "Status: ", "สถานะ: " },
		{ "Active: ", "ใช้งาน: " },
		{ "Saved: ", "บันทึกแล้ว: " },
		{ "State: ", "สถานะ: " },
		{ "Task: ", "งาน: " },
		{ "Field: ", "ทุ่ง: " },
		{ "Total: ", "ทั้งหมด: " },
		{ "Rate: ", "อัตรา: " },
		{ "Quest: ", "เควสต์: " },
		{ "Buffs: ", "บัฟ: " },
		{ "Time: ", "เวลา: " },
		{ "Mode: ", "โหมด: " },
		{ "Role: ", "บทบาท: " },
		{ "Bees: ", "ผึ้ง: " },
		{ "Honey: ", "น้ำผึ้ง: " },
		{ "Gear: ", "อุปกรณ์: " },
		{ "Mob: ", "มอน: " },
		{ "Bag: ", "กระเป๋า: " },
		{ "RUNNING", "กำลังทำงาน" },
		{ "PAUSED", "หยุดชั่วคราว" },
		{ "CLEAN", "ปลอดภัย" },
		{ "READY!", "พร้อมเก็บ!" },
		{ "ALIVE", "มีชีวิตอยู่" },
		{ ": Ready", ": พร้อม" },
		{ ": LIVE", ": เกิดแล้ว" },
		{ " ready:", " พร้อม:" },
		{ "Main Carry", "ไอดีหลัก (ตัวแบก)" },
		{ "File IPC (Same PC)", "ไฟล์ IPC (เครื่องเดียว)" },
		{ "In-Game Passive (Cross-Device)", "ในเกม (ต่างเครื่อง)" },
		{ "pending", "รอเก็บ" },
		{ " session)", " รอบนี้)" },
		{ "/hr | ", "/ชม. | " },
		{ "/day", "/วัน" },
		{ " active]", " ที่รับอยู่]" },
		{ "Safe (", "ปลอดภัย (" },
		{ "HighSpeed (", "ความเร็วสูง (" },
		{ "- Added: ", "- เพิ่ม: " },
		{ "- Fixed: ", "- แก้ไข: " },
		{ "- Improved: ", "- ปรับปรุง: " },
		{ ": Idle", ": ว่าง" },
		{ "| Idle", "| ว่าง" },
		{ ": None", ": ไม่มี" },
		{ "| None", "| ไม่มี" },
	}
	M["th"] = list
end)(I18N_TOKENS) end
do (function(M)
	local list = {
		{ "Balanced - Uptime & conversion look healthy.", "状态均衡 — 运行时间与回巢产蜜效率健康。" },
		{ "Collecting session samples...", "正在采集当前会话性能样本..." },
		{ "No active planters planted (0/3).", "当前没有正在生长的种植盆 (0/3)。" },
		{ "Next Optimal Upgrades:", "下一步推荐升级:" },
		{ "Guardrail Warnings:", "护栏风险提示:" },
		{ "Recommended Field:", "推荐主力花田:" },
		{ "Bosses Ready: ", "已刷新首领: " },
		{ "Loot Queue: ", "待拾取队列: " },
		{ "WindyFavor: ", "风神好感: " },
		{ "HighSpeed: ", "高速模式: " },
		{ "Spectators: ", "旁观者: " },
		{ "Objective: ", "当前进度: " },
		{ "Planters (", "种植盆 (" },
		{ "Spawners: ", "怪物/刷怪点: " },
		{ "Nectars: ", "花蜜: " },
		{ "Insight: ", "诊断: " },
		{ "Testing ", "正在测田 " },
		{ "Winner: ", "最优花田: " },
		{ "Completed!", "已完成!" },
		{ "None planted", "未放置" },
		{ "Safety: ", "安全: " },
		{ "Preset: ", "预设: " },
		{ "Uptime: ", "运行: " },
		{ "Status: ", "状态: " },
		{ "Active: ", "当前启用: " },
		{ "Saved: ", "已存配置: " },
		{ "State: ", "状态: " },
		{ "Task: ", "当前任务: " },
		{ "Field: ", "花田: " },
		{ "Total: ", "总计: " },
		{ "Rate: ", "效率: " },
		{ "Quest: ", "任务: " },
		{ "Buffs: ", "增益: " },
		{ "Time: ", "耗时分布: " },
		{ "Mode: ", "传输方式: " },
		{ "Role: ", "角色: " },
		{ "Stage: ", "阶段: " },
		{ "Bees: ", "蜜蜂数: " },
		{ "Honey: ", "蜂蜜: " },
		{ "Gear: ", "装备: " },
		{ "Mob: ", "目标怪: " },
		{ "Bag: ", "背包: " },
		{ "RUNNING", "运行中" },
		{ "PAUSED", "已暂停" },
		{ "CLEAN", "安全正常" },
		{ "READY!", "已成熟!" },
		{ "ALIVE", "存活" },
		{ ": Ready", ": 已就绪" },
		{ ": LIVE", ": 存活中" },
		{ " ready:", " 个就绪:" },
		{ "Main Carry", "主号 (主力输出)" },
		{ "File IPC (Same PC)", "本地文件通信 (同机多开)" },
		{ "In-Game Passive (Cross-Device)", "游戏内被动同步 (跨设备)" },
		{ "pending", "待拾取" },
		{ " session)", " 本轮)" },
		{ "/hr | ", "/时 | " },
		{ "/day", "/天" },
		{ " active]", " 个进行中]" },
		{ " active:", " 个进行中:" },
		{ "Safe (", "安全 (" },
		{ "HighSpeed (", "高速 (" },
		{ "FLAGGED (", "警告 (" },
		{ "Farm ", "采田 " },
		{ "Conv ", "产蜜 " },
		{ "Combat ", "打怪 " },
		{ "Quest ", "任务 " },
		{ "- Added: ", "- 新增: " },
		{ "- Fixed: ", "- 修复: " },
		{ "- Improved: ", "- 优化: " },
		{ "- Updated: ", "- 更新: " },
		{ ": Idle", ": 空闲" },
		{ "| Idle", "| 空闲" },
		{ ": None", ": 无" },
		{ "| None", "| 无" },
	}
	M["zh"] = list
end)(I18N_TOKENS) end
do (function(M)
	local list = {
		{ "Balanced - Uptime & conversion look healthy.", "Dengeli - Süre ve dönüşüm sağlıklı görünüyor." },
		{ "Collecting session samples...", "Oturum verileri toplanıyor..." },
		{ "No active planters planted (0/3).", "Ekili aktif saksı yok (0/3)." },
		{ "Next Optimal Upgrades:", "Sonraki En İyi Yükseltmeler:" },
		{ "Guardrail Warnings:", "Güvenlik Uyarıları:" },
		{ "Recommended Field:", "Önerilen Tarla:" },
		{ "Bosses Ready: ", "Hazır Bosslar: " },
		{ "Loot Queue: ", "Ganimet Sırası: " },
		{ "Objective: ", "Hedef: " },
		{ "Planters (", "Saksılar (" },
		{ "Nectars: ", "Nektarlar: " },
		{ "Insight: ", "Özet: " },
		{ "Testing ", "Test ediliyor " },
		{ "Winner: ", "Kazanan: " },
		{ "Completed!", "Tamamlandı!" },
		{ "None planted", "Ekili yok" },
		{ "Safety: ", "Güvenlik: " },
		{ "Preset: ", "Set: " },
		{ "Uptime: ", "Süre: " },
		{ "Status: ", "Durum: " },
		{ "Active: ", "Aktif: " },
		{ "Saved: ", "Kayıtlı: " },
		{ "State: ", "Durum: " },
		{ "Task: ", "Görev: " },
		{ "Field: ", "Tarla: " },
		{ "Total: ", "Toplam: " },
		{ "Rate: ", "Hız: " },
		{ "Quest: ", "Görev: " },
		{ "Buffs: ", "Güçlendirmeler: " },
		{ "Time: ", "Zaman: " },
		{ "Mode: ", "Mod: " },
		{ "Role: ", "Rol: " },
		{ "Bees: ", "Arılar: " },
		{ "Honey: ", "Bal: " },
		{ "Bag: ", "Çanta: " },
		{ "RUNNING", "ÇALIŞIYOR" },
		{ "PAUSED", "DURAKLATILDI" },
		{ "CLEAN", "TEMİZ" },
		{ "READY!", "HAZIR!" },
		{ "ALIVE", "CANLI" },
		{ ": Ready", ": Hazır" },
		{ ": LIVE", ": CANLI" },
		{ " ready:", " hazır:" },
		{ "Main Carry", "Ana Taşıyıcı" },
		{ "File IPC (Same PC)", "Dosya IPC (Aynı PC)" },
		{ "In-Game Passive (Cross-Device)", "Oyun İçi Pasif" },
		{ "pending", "bekliyor" },
		{ " session)", " oturum)" },
		{ "/hr | ", "/saat | " },
		{ "/day", "/gün" },
		{ " active]", " aktif]" },
		{ "Safe (", "Güvenli (" },
		{ "- Added: ", "- Eklendi: " },
		{ "- Fixed: ", "- Düzeltildi: " },
		{ "- Improved: ", "- İyileştirildi: " },
		{ ": Idle", ": Boşta" },
		{ "| Idle", "| Boşta" },
		{ ": None", ": Yok" },
		{ "| None", "| Yok" },
	}
	M["tr"] = list
end)(I18N_TOKENS) end
do (function(M)
	local list = {
		{ "Balanced - Uptime & conversion look healthy.", "Balanse - Maayos ang takbo at pag-convert." },
		{ "Collecting session samples...", "Kinokolekta ang datos ng sesyon..." },
		{ "No active planters planted (0/3).", "Walang aktibong planter na nakatanim (0/3)." },
		{ "Next Optimal Upgrades:", "Susunod na Pinakamahusay na Upgrades:" },
		{ "Guardrail Warnings:", "Mga Babala sa Kaligtasan:" },
		{ "Recommended Field:", "Inirekomendang Field:" },
		{ "Bosses Ready: ", "Handang Boss: " },
		{ "Loot Queue: ", "Nakapilang Loot: " },
		{ "Objective: ", "Layunin: " },
		{ "Planters (", "Mga Planter (" },
		{ "Nectars: ", "Mga Nectar: " },
		{ "Insight: ", "Pagsusuri: " },
		{ "Testing ", "Sinusuri " },
		{ "Winner: ", "Panalo: " },
		{ "Completed!", "Tapos na!" },
		{ "None planted", "Walang nakatanim" },
		{ "Safety: ", "Kaligtasan: " },
		{ "Preset: ", "Preset: " },
		{ "Uptime: ", "Oras: " },
		{ "Status: ", "Katayuan: " },
		{ "Active: ", "Aktibo: " },
		{ "Saved: ", "Naka-save: " },
		{ "State: ", "Estado: " },
		{ "Task: ", "Gawain: " },
		{ "Field: ", "Field: " },
		{ "Total: ", "Kabuuan: " },
		{ "Rate: ", "Bilis: " },
		{ "Quest: ", "Misyon: " },
		{ "Buffs: ", "Mga Buff: " },
		{ "Time: ", "Oras: " },
		{ "Mode: ", "Paraan: " },
		{ "Role: ", "Papel: " },
		{ "Bees: ", "Mga Bee: " },
		{ "Honey: ", "Honey: " },
		{ "Bag: ", "Bag: " },
		{ "RUNNING", "TUMATAKBO" },
		{ "PAUSED", "NAKA-PAUSE" },
		{ "CLEAN", "MALINIS" },
		{ "READY!", "HANDA NA!" },
		{ "ALIVE", "BUHAY" },
		{ ": Ready", ": Handa" },
		{ ": LIVE", ": BUHAY" },
		{ " ready:", " handa:" },
		{ "Main Carry", "Main Carry" },
		{ "File IPC (Same PC)", "File IPC (Isang PC)" },
		{ "In-Game Passive (Cross-Device)", "In-Game Passive" },
		{ "pending", "nakapila" },
		{ " session)", " sesyon)" },
		{ "/day", "/araw" },
		{ " active]", " aktibo]" },
		{ "Safe (", "Ligtas (" },
		{ "- Added: ", "- Idinagdag: " },
		{ "- Fixed: ", "- Inayos: " },
		{ "- Improved: ", "- Pinahusay: " },
		{ ": Idle", ": Naka-idle" },
		{ "| Idle", "| Naka-idle" },
		{ ": None", ": Wala" },
		{ "| None", "| Wala" },
	}
	M["tl"] = list
end)(I18N_TOKENS) end
-- END I18N_DICTIONARY
local function replacePlain(str, needle, repl)
	local i = 1
	local out = nil
	while true do
		local sPos, ePos = string.find(str, needle, i, true)
		if not sPos then
			if not out then return str end
			table.insert(out, string.sub(str, i))
			return table.concat(out)
		end
		out = out or {}
		if sPos > i then
			table.insert(out, string.sub(str, i, sPos - 1))
		end
		table.insert(out, repl)
		i = ePos + 1
	end
end

local function translateByRules(s, code)
	local exactEntry = I18N_EXACT[s]
	if exactEntry and exactEntry[code] then
		return exactEntry[code]
	end
	for _, rule in ipairs(I18N_PREFIXES) do
		local p = rule.prefix
		if s:sub(1, #p) == p then
			local trP = rule.map[code]
			if trP then
				local rest = s:sub(#p + 1)
				local restExact = I18N_EXACT[rest]
				if restExact and restExact[code] then
					rest = restExact[code]
				end
				return trP .. rest
			end
		end
	end

	local pat = I18N_PATTERNS[code]
	if pat then
		local nOn = s:match("^(%d+) ON$")
		if nOn then return nOn .. pat[1] end
		local nItems = s:match("^(%d+) items$")
		if nItems then return nItems .. pat[2] end
		local nSel = s:match("^(%d+) selected$")
		if nSel then return nSel .. pat[3] end
		local cField = s:match("^Cycle (%d+) Field$")
		if cField then return pat[4] .. cField .. pat[5] end
		local cPlanter = s:match("^Cycle (%d+) Planter$")
		if cPlanter then return pat[4] .. cPlanter .. pat[6] end
		local autoCfg = s:match('^Set "(.-)" to auto load$')
		if autoCfg then return pat[7] .. '"' .. autoCfg .. '"' end
		local autoLoaded = s:match('^Auto loaded config "(.-)"$')
		if autoLoaded then return pat[8] .. '"' .. autoLoaded .. '"' end
		local createdCfg = s:match('^Created config "(.-)"$')
		if createdCfg then return pat[9] .. '"' .. createdCfg .. '"' end
		local loadedCfg = s:match('^Loaded config "(.-)"$')
		if loadedCfg then return pat[10] .. '"' .. loadedCfg .. '"' end
		local overwroteCfg = s:match('^Overwrote config "(.-)"$')
		if overwroteCfg then return pat[11] .. '"' .. overwroteCfg .. '"' end
		local appCount = s:match("^Applied (%d+) settings successfully%.$")
		if appCount then return pat[12] .. appCount .. pat[13] end
		local cStamp, cTitle = s:match("^(%d%d/%d%d/%d%d%d%d %d%d:%d%d:%d%d %- )(.+)$")
		if cStamp and cTitle and I18N_EXACT[cTitle] and I18N_EXACT[cTitle][code] then
			return cStamp .. I18N_EXACT[cTitle][code]
		end
		local hudTask, hudPct = s:match("^Beecon | ([^\n]+) | Bag (%d+)%%$")
		if hudTask and hudPct then
			local trTask = (I18N_EXACT[hudTask] and I18N_EXACT[hudTask][code]) or hudTask
			return "Beecon | " .. trTask .. " | " .. pat[14] .. hudPct .. "%"
		end
		local hudRate, hudField = s:match("^([^\n]+)/hr | ([^\n]+)$")
		if hudRate and hudField then
			local trField = (I18N_EXACT[hudField] and I18N_EXACT[hudField][code]) or hudField
			local tokList = I18N_TOKENS[code]
			local hrLbl = "/hr | "
			if tokList then
				for _, pair in ipairs(tokList) do
					if pair[1] == "/hr | " then
						hrLbl = pair[2]
						break
					end
				end
			end
			return hudRate .. hrLbl .. trField
		end
	end

	if s:find("\n", 1, true) or s:find(" | ", 1, true) or s:find(": ", 1, true) or s:sub(1, 2) == "- " or s:find(" > ", 1, true) then
		local tokList = I18N_TOKENS[code]
		if tokList then
			local out = s
			for _, pair in ipairs(tokList) do
				if out:find(pair[1], 1, true) then
					out = replacePlain(out, pair[1], pair[2])
				end
			end
			return out
		end
	end
	return s
end

local function refreshAllTranslatables()
	for i = #Library._translatables, 1, -1 do
		local rec = Library._translatables[i]
		local tgt = rec.target
		local alive = true
		if typeof(tgt) == "Instance" then
			local okP, par = pcall(function() return tgt.Parent end)
			if not okP or par == nil then
				alive = false
			end
		end
		if not alive then
			table.remove(Library._translatables, i)
		else
			pcall(rec.apply)
		end
	end
	if Library._refreshSearchLanguage then
		pcall(Library._refreshSearchLanguage)
	end
end

local function isCallableFn(f)
	local t = type(f)
	return t == "function" or t == "userdata"
end

local function getJsonService()
	local hs = httpService
	if hs == nil and (type(game) == "userdata" or type(game) == "table") then
		pcall(function() hs = game:GetService("HttpService") end)
	end
	if hs == nil and type(_G) == "table" and _G.HttpService then
		hs = _G.HttpService
	end
	return hs
end

local function urlEncodeStr(str)
	local hs = getJsonService()
	if hs and isCallableFn(hs.UrlEncode) then
		local okE, enc = pcall(hs.UrlEncode, hs, str)
		if okE and type(enc) == "string" then
			return enc
		end
	end
	local s = tostring(str or "")
	s = s:gsub("\r\n", "\n")
	s = s:gsub("([^%w%-%_%.%~])", function(c)
		return string.format("%%%02X", string.byte(c))
	end)
	return s
end

local function splitLinesExact(str)
	local lines = {}
	local s = tostring(str or ""):gsub("\r", "")
	if s == "" then return lines end
	if s:sub(-1) == "\n" then
		s = s:sub(1, -2)
	end
	local i = 1
	while true do
		local pos = string.find(s, "\n", i, true)
		if not pos then
			table.insert(lines, string.sub(s, i))
			break
		end
		table.insert(lines, string.sub(s, i, pos - 1))
		i = pos + 1
	end
	return lines
end

local function shouldAutoTranslate(s)
	if type(s) ~= "string" or #s < 2 or #s > 360 then
		return false
	end
	if s:find("[\128-\255]") ~= nil then
		return false
	end
	if not s:find("[A-Za-z]") then
		return false
	end
	if s:find("https?://") or s:find("rbxassetid://") or s:find("rbxasset://") then
		return false
	end
	if s:sub(1, 7) == "BSSCFG1" or s:match("^0x[%x]+$") or s:match("^#[%x]+$") then
		return false
	end
	if s:find("%d%d:%d%d") or s:find("%d,%d%d%d") then
		return false
	end
	if (s:find("%d+/%d+") and s:find(" | ", 1, true)) or (s:find("%d+%.?%d*%%") and s:find(" | ", 1, true)) then
		return false
	end
	if s:match("^P%d+:") or s:match("^v%d+%.%d+") or s:match("^@[%w_]+$") then
		return false
	end
	if s:find("%(%+%d+%)$") then
		return false
	end
	if s:match("^[^%s]+$") then
		if #s <= 2 or s:match("^[A-Z][a-z]+[A-Z]") or s:match("^[a-z]+[A-Z]") or s:find("_", 1, true) then
			return false
		end
	end
	return true
end

local function getAutoCachePath(code)
	return "BeeconHub/i18n_cache_" .. tostring(code) .. ".json"
end

local function loadAutoCache(code)
	if not code or code == "en" then return end
	if Library._autoCacheLoaded[code] then return end
	Library._autoCacheLoaded[code] = true
	Library._autoCache[code] = Library._autoCache[code] or {}
	if not isCallableFn(isfile) or not isCallableFn(readfile) then
		return
	end
	local hs = getJsonService()
	if not hs or not isCallableFn(hs.JSONDecode) then
		return
	end
	pcall(function()
		local p = getAutoCachePath(code)
		if isfile(p) then
			local raw = readfile(p)
			if type(raw) == "string" and #raw > 2 then
				local decoded = hs:JSONDecode(raw)
				if type(decoded) == "table" then
					local cnt = 0
					for k, v in pairs(decoded) do
						if type(k) == "string" and type(v) == "string" and v ~= "" then
							Library._autoCache[code][k] = v
							cnt = cnt + 1
							if cnt >= 2500 then break end
						end
					end
				end
			end
		end
	end)
end

local function saveAutoCache(code)
	if not code or code == "en" then return end
	if not isCallableFn(writefile) then return end
	local tbl = Library._autoCache[code]
	if type(tbl) ~= "table" then return end
	local hs = getJsonService()
	if not hs or not isCallableFn(hs.JSONEncode) then
		return
	end
	pcall(function()
		if isCallableFn(isfolder) and isCallableFn(makefolder) then
			if not isfolder("BeeconHub") then
				makefolder("BeeconHub")
			end
		end
		writefile(getAutoCachePath(code), hs:JSONEncode(tbl))
	end)
end

local function httpGetRaw(url)
	if type(game) == "userdata" or type(game) == "table" then
		local okG, resG = pcall(function() return game:HttpGet(url) end)
		if okG and type(resG) == "string" and resG ~= "" then
			return true, resG
		end
	end
	local reqFn = request or http_request or (syn and syn.request)
	if type(reqFn) == "function" then
		local okR, resp = pcall(reqFn, { Url = url, Method = "GET" })
		if okR and type(resp) == "table" and type(resp.Body) == "string" and resp.Body ~= "" then
			return true, resp.Body
		end
	end
	return false, nil
end

local function fetchGoogleBatch(code, batch, depth)
	if #batch == 0 then return {} end
	depth = depth or 0
	local tl = GOOGLE_LANG_CODES[code] or code
	local joined = table.concat(batch, "\n")
	local url = "https://translate.googleapis.com/translate_a/single?client=gtx&sl=en&tl=" .. urlEncodeStr(tl) .. "&dt=t&q=" .. urlEncodeStr(joined)
	local okH, body = httpGetRaw(url)
	if not okH or type(body) ~= "string" then
		return nil
	end
	local hs = getJsonService()
	if not hs or not isCallableFn(hs.JSONDecode) then
		return nil
	end
	local okJ, j = pcall(hs.JSONDecode, hs, body)
	if not okJ or type(j) ~= "table" or type(j[1]) ~= "table" then
		return nil
	end
	local parts = {}
	for _, seg in ipairs(j[1]) do
		if type(seg) == "table" and type(seg[1]) == "string" then
			table.insert(parts, seg[1])
		end
	end
	local fullOut = table.concat(parts)
	if fullOut == "" then
		return nil
	end
	local lines = splitLinesExact(fullOut)
	if #lines == #batch then
		local out = {}
		for i = 1, #batch do
			local tr = tostring(lines[i] or "")
			if batch[i]:sub(1, 1) ~= " " and batch[i]:sub(-1) ~= " " then
				tr = tr:gsub("^%s+", ""):gsub("%s+$", "")
			end
			out[i] = (tr ~= "" and tr) or batch[i]
		end
		return out
	elseif #batch == 1 then
		local clean = fullOut:gsub("[%r\n]+", " "):gsub("^%s+", ""):gsub("%s+$", "")
		return { (clean ~= "" and clean) or batch[1] }
	elseif depth < 4 then
		local mid = math.floor(#batch / 2)
		local leftBatch, rightBatch = {}, {}
		for i = 1, mid do table.insert(leftBatch, batch[i]) end
		for i = mid + 1, #batch do table.insert(rightBatch, batch[i]) end
		local leftRes = fetchGoogleBatch(code, leftBatch, depth + 1)
		local rightRes = fetchGoogleBatch(code, rightBatch, depth + 1)
		if not leftRes or not rightRes then
			return nil
		end
		local merged = {}
		for _, v in ipairs(leftRes) do table.insert(merged, v) end
		for _, v in ipairs(rightRes) do table.insert(merged, v) end
		return merged
	end
	return nil
end

local function drainAutoQueueStep()
	local activeCode = Library.LanguageCode or "en"
	if activeCode == "en" or Library.AutoTranslate == false then
		Library._autoQueue = {}
		return false, false
	end
	local batch = {}
	local charBudget = 0
	local remaining = {}
	for _, item in ipairs(Library._autoQueue) do
		if item.code == activeCode and #batch < 25 and (charBudget + #item.text) <= 1200 then
			local cTbl = Library._autoCache[activeCode]
			if not (cTbl and cTbl[item.text] ~= nil) then
				table.insert(batch, item.text)
				charBudget = charBudget + #item.text + 1
			end
		elseif item.code == activeCode then
			table.insert(remaining, item)
		end
	end
	Library._autoQueue = remaining
	if #batch == 0 then
		return false, false
	end
	loadAutoCache(activeCode)
	local cTbl = Library._autoCache[activeCode]
	local pend = Library._autoPending[activeCode]
	local fail = Library._autoFailed[activeCode]
	local translated = fetchGoogleBatch(activeCode, batch, 0)
	if translated then
		for i, src in ipairs(batch) do
			if pend then pend[src] = nil end
			cTbl[src] = translated[i] or src
		end
		return true, true
	else
		for _, src in ipairs(batch) do
			if pend then pend[src] = nil end
			if not fail then
				Library._autoFailed[activeCode] = {}
				fail = Library._autoFailed[activeCode]
			end
			fail[src] = (fail[src] or 0) + 1
		end
		return true, false
	end
end

local function spawnAutoWorker()
	if Library._autoWorkerRunning then
		return
	end
	if type(task) ~= "table" and type(task) ~= "userdata" then
		return
	end
	if type(task.spawn) ~= "function" then
		return
	end
	if os.clock and os.clock() < (Library._autoBackoffUntil or 0) then
		return
	end
	Library._autoWorkerRunning = true
	task.spawn(function()
		pcall(function()
			if task.wait then task.wait(0.08) end
			local consecutiveFails = 0
			local dirtyCode = nil
			local appliedAny = false
			while #Library._autoQueue > 0 do
				if Library.AutoTranslate == false or (Library.LanguageCode or "en") == "en" then
					Library._autoQueue = {}
					break
				end
				local curCode = Library.LanguageCode
				local processed, okBatch = drainAutoQueueStep()
				if not processed then
					break
				end
				if okBatch then
					consecutiveFails = 0
					dirtyCode = curCode
					appliedAny = true
					Library._translateCache = {}
					Library._translateCacheCount = 0
					refreshAllTranslatables()
				else
					consecutiveFails = consecutiveFails + 1
					if consecutiveFails >= 3 then
						Library._autoBackoffUntil = (os.clock and os.clock() or 0) + 60
						Library._autoQueue = {}
						break
					end
				end
				if #Library._autoQueue > 0 and task.wait then
					task.wait(0.15)
				end
			end
			if appliedAny and dirtyCode then
				saveAutoCache(dirtyCode)
			end
		end)
		Library._autoWorkerRunning = false
	end)
end

function Library._flushAutoTranslateSync()
	local dirtyCode = nil
	local appliedAny = false
	while #Library._autoQueue > 0 do
		local curCode = Library.LanguageCode or "en"
		local processed, okBatch = drainAutoQueueStep()
		if not processed then break end
		if okBatch then
			dirtyCode = curCode
			appliedAny = true
		else
			break
		end
	end
	if appliedAny and dirtyCode then
		Library._translateCache = {}
		Library._translateCacheCount = 0
		refreshAllTranslatables()
		saveAutoCache(dirtyCode)
	end
	return appliedAny
end

local function queueAutoTranslate(code, s)
	if not code or code == "en" or Library.AutoTranslate == false then
		return false
	end
	if not shouldAutoTranslate(s) then
		return false
	end
	if os.clock and os.clock() < (Library._autoBackoffUntil or 0) then
		return false
	end
	loadAutoCache(code)
	local cTbl = Library._autoCache[code]
	if cTbl and cTbl[s] ~= nil then
		return false
	end
	Library._autoPending[code] = Library._autoPending[code] or {}
	if Library._autoPending[code][s] then
		return true
	end
	local fail = Library._autoFailed[code]
	if fail and (fail[s] or 0) >= 2 then
		return false
	end
	Library._autoPending[code][s] = true
	table.insert(Library._autoQueue, { code = code, text = s })
	spawnAutoWorker()
	return true
end

function Library:RegisterTranslations(dict)
	if type(dict) ~= "table" then return end
	for k, v in pairs(dict) do
		if type(k) == "string" and type(v) == "table" then
			I18N_EXACT[k] = v
		end
	end
	Library._translateCache = {}
	Library._translateCacheCount = 0
	if (Library.LanguageCode or "en") ~= "en" then
		refreshAllTranslatables()
	end
end

function Library:RegisterTokens(code, list)
	if type(code) ~= "string" or type(list) ~= "table" then return end
	I18N_TOKENS[code] = I18N_TOKENS[code] or {}
	for _, pair in ipairs(list) do
		if type(pair) == "table" and pair[1] and pair[2] then
			table.insert(I18N_TOKENS[code], pair)
		end
	end
	Library._translateCache = {}
	Library._translateCacheCount = 0
end

function Library:NormalizeLanguage(lang)
	if type(lang) ~= "string" then
		return "en", "English", "English"
	end
	local trimmed = lang:gsub("^%s+", ""):gsub("%s+$", "")
	local hit = LANGUAGE_ALIASES[trimmed] or LANGUAGE_ALIASES[string.lower(trimmed)]
	if hit then
		return hit[1], hit[2], hit[3]
	end
	return "en", "English", "English"
end

function Library:Translate(text, noOnline)
	if text == nil then
		return ""
	end
	local s = tostring(text)
	local code = Library.LanguageCode or "en"
	if code == "en" or s == "" then
		return s
	end
	loadAutoCache(code)
	local cache = Library._translateCache
	if cache then
		local hit = cache[s]
		if hit ~= nil then
			return hit
		end
	end
	local res = translateByRules(s, code)
	local queued = false
	if res == s then
		local autoTbl = Library._autoCache[code]
		if autoTbl and autoTbl[s] ~= nil then
			res = autoTbl[s]
		elseif Library.AutoTranslate ~= false and not noOnline then
			if s:find("\n", 1, true) then
				local parts = splitLinesExact(s)
				if #parts > 1 and #parts <= 8 then
					local outParts = {}
					for idx, part in ipairs(parts) do
						if part ~= "" then
							outParts[idx] = Library:Translate(part, noOnline)
						else
							outParts[idx] = ""
						end
					end
					res = table.concat(outParts, "\n")
				end
			else
				queued = queueAutoTranslate(code, s)
			end
		end
	end
	if cache and not queued then
		if (Library._translateCacheCount or 0) >= 2048 then
			Library._translateCache = {}
			Library._translateCacheCount = 0
		end
		Library._translateCache[s] = res
		Library._translateCacheCount = (Library._translateCacheCount or 0) + 1
	end
	return res
end

function Library:RegisterTranslatable(target, applyFn)
	if type(applyFn) ~= "function" then
		return
	end
	table.insert(Library._translatables, {
		target = target,
		apply = applyFn,
	})
end

function Library:OnLanguageChanged(cb)
	if type(cb) == "function" then
		table.insert(Library._onLanguageChanged, cb)
	end
end

function Library:SetLanguage(lang)
	local code, displayName, asciiName = Library:NormalizeLanguage(lang)
	local changed = (Library.LanguageCode ~= code) or (Library.Language ~= displayName)
	Library.LanguageCode = code
	Library.Language = displayName
	Library.LanguageAscii = asciiName
	Library._translateCache = {}
	Library._translateCacheCount = 0
	Library._autoQueue = {}
	if code ~= "en" then
		loadAutoCache(code)
	end
	refreshAllTranslatables()
	if changed and not Library._settingLanguage then
		Library._settingLanguage = true
		for _, cb in ipairs(Library._onLanguageChanged) do
			pcall(cb, code, asciiName, displayName)
		end
		Library._settingLanguage = false
	end
	return code, displayName, asciiName
end

Library.ScaleMode = "Auto"

function Library.GetUIScale()
	local w = Library.Window
	if w and w.UIScale and typeof(w.UIScale.Scale) == "number" and w.UIScale.Scale > 0.05 then
		return w.UIScale.Scale
	end
	return 1
end

function Library:SetUIScale(modeOrScale)
	if modeOrScale == nil then
		Library.ScaleMode = "Auto"
	else
		Library.ScaleMode = modeOrScale
	end
	if Library.Window and Library.Window.ApplyResponsiveScale then
		Library.Window.ApplyResponsiveScale(true)
	end
end

function Library:SafeCallback(Function, ...)
	if not Function then
		return
	end

	local Success, Event = pcall(Function, ...)
	if not Success then
		local _, i = Event:find(":%d+: ")

		if not i then
			return Library:Notify({
				Title = "Interface",
				Content = "Callback error",
				SubContent = Event,
				Duration = 5,
			})
		end

		return Library:Notify({
			Title = "Interface",
			Content = "Callback error",
			SubContent = Event:sub(i + 1),
			Duration = 5,
		})
	end
end--?
function Library:Round(Number, Factor)
	if Factor == 0 then
		return math.floor(Number)
	end
	Number = tostring(Number)
	return Number:find("%.") and tonumber(Number:sub(1, Number:find("%.") + Factor)) or Number
end

local function map(value, inMin, inMax, outMin, outMax)
	return (value - inMin) * (outMax - outMin) / (inMax - inMin) + outMin
end

local function viewportPointToWorld(location, distance)
	local unitRay = game:GetService("Workspace").CurrentCamera:ScreenPointToRay(location.X, location.Y)
	return unitRay.Origin + unitRay.Direction * distance
end

local function getOffset()
	local viewportSizeY = game:GetService("Workspace").CurrentCamera.ViewportSize.Y
	return map(viewportSizeY, 0, 2560, 8, 56)
end

local viewportPointToWorld, getOffset = unpack({ viewportPointToWorld, getOffset })

local BlurFolder = Instance.new("Folder")
BlurFolder.Name = "FluentBlur"
do
	local ws = game:GetService("Workspace")
	local function attachToCurrentCamera()
		local cam = ws.CurrentCamera
		if cam and BlurFolder.Parent ~= cam then
			BlurFolder.Parent = cam
		end
	end
	attachToCurrentCamera()
	ws:GetPropertyChangedSignal("CurrentCamera"):Connect(attachToCurrentCamera)
end

local function createAcrylic()
	local Part = Creator.New("Part", {
		Name = "Body",
		Color = Color3.new(0, 0, 0),
		Material = Enum.Material.Glass,
		Size = Vector3.new(1, 1, 0),
		Anchored = true,
		CanCollide = false,
		Locked = true,
		CastShadow = false,
		Transparency = 0.98,
	}, {
		Creator.New("SpecialMesh", {
			Name = "Mesh",
			MeshType = Enum.MeshType.Brick,
			Offset = Vector3.new(0, 0, -0.000001),
		}),
	})

	return Part
end

function AcrylicBlur()
	local function createAcrylicBlur(distance)
		local cleanups = {}

		distance = distance or 0.001
		local positions = {
			topLeft = Vector2.new(),
			topRight = Vector2.new(),
			bottomRight = Vector2.new(),
		}
		local model = createAcrylic()
		model.Parent = BlurFolder

		local function updatePositions(size, position)
			positions.topLeft = position
			positions.topRight = position + Vector2.new(size.X, 0)
			positions.bottomRight = position + size
		end

		local function render()
			local res = game:GetService("Workspace").CurrentCamera
			if res then
				res = res.CFrame
			end
			local cond = res
			if not cond then
				cond = CFrame.new()
			end

			local camera = cond
			local topLeft = positions.topLeft
			local topRight = positions.topRight
			local bottomRight = positions.bottomRight

			local topLeft3D = viewportPointToWorld(topLeft, distance)
			local topRight3D = viewportPointToWorld(topRight, distance)
			local bottomRight3D = viewportPointToWorld(bottomRight, distance)

			local width = (topRight3D - topLeft3D).Magnitude
			local height = (topRight3D - bottomRight3D).Magnitude

			model.CFrame = CFrame.fromMatrix((topLeft3D + bottomRight3D) / 2, camera.XVector, camera.YVector, camera.ZVector)
			model.Mesh.Scale = Vector3.new(width, height, 0)
		end

		local function onChange(rbx)
			local offset = getOffset()
			local size = rbx.AbsoluteSize - Vector2.new(offset, offset)
			local position = rbx.AbsolutePosition + Vector2.new(offset / 2, offset / 2)

			updatePositions(size, position)
			task.spawn(render)
		end

		local function renderOnChange()
			local camera = game:GetService("Workspace").CurrentCamera
			if not camera then
				return
			end
			table.insert(cleanups, camera:GetPropertyChangedSignal("CFrame"):Connect(render))
			table.insert(cleanups, camera:GetPropertyChangedSignal("ViewportSize"):Connect(render))
			table.insert(cleanups, camera:GetPropertyChangedSignal("FieldOfView"):Connect(render))
			task.spawn(render)
		end

		model.Destroying:Connect(function()
			for _, item in cleanups do
				pcall(function()
					item:Disconnect()
				end)
			end
		end)

		renderOnChange()

		return onChange, model
	end

	return function(distance)
		local Blur = {}
		local onChange, model = createAcrylicBlur(distance)

		local comp = Creator.New("Frame", {
			BackgroundTransparency = 1,
			Size = UDim2.fromScale(1, 1),
		})

		Creator.AddSignal(comp:GetPropertyChangedSignal("AbsolutePosition"), function()
			onChange(comp)
		end)

		Creator.AddSignal(comp:GetPropertyChangedSignal("AbsoluteSize"), function()
			onChange(comp)
		end)

		Blur.AddParent = function(Parent)
			Creator.AddSignal(Parent:GetPropertyChangedSignal("Visible"), function()
				Blur.SetVisibility(Parent.Visible)
			end)
		end

		Blur.SetVisibility = function(Value)
			model.Transparency = Value and 0.98 or 1
		end

		Blur.Frame = comp
		Blur.Model = model

		return Blur
	end
end

function AcrylicPaint()
	local New = Creator.New
	local AcrylicBlur = AcrylicBlur()

	return function(props)
		local AcrylicPaint = {}

		AcrylicPaint.Frame = New("Frame", {
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 0.9,
			BackgroundColor3 = Color3.fromRGB(255, 255, 255),
			BorderSizePixel = 0,
		}, {
			New("ImageLabel", {
				Image = "rbxassetid://8992230677",
				ScaleType = "Slice",
				SliceCenter = Rect.new(Vector2.new(99, 99), Vector2.new(99, 99)),
				AnchorPoint = Vector2.new(0.5, 0.5),
				Size = UDim2.new(1, 120, 1, 116),
				Position = UDim2.new(0.5, 0, 0.5, 0),
				BackgroundTransparency = 1,
				ImageColor3 = Color3.fromRGB(0, 0, 0),
				ImageTransparency = 0.7,
			}),

			New("UICorner", {
				CornerRadius = UDim.new(0, 8),
			}),

			New("Frame", {
				BackgroundTransparency = 0.04,
				Size = UDim2.fromScale(1, 1),
				Name = "Background",
				ThemeTag = {
					BackgroundColor3 = "AcrylicMain",
				},
			}, {
				New("UICorner", {
					CornerRadius = UDim.new(0, 8),
				}),
			}),

			New("Frame", {
				BackgroundColor3 = Color3.fromRGB(255, 255, 255),
				BackgroundTransparency = 0.1,
				Size = UDim2.fromScale(1, 1),
			}, {
				New("UICorner", {
					CornerRadius = UDim.new(0, 8),
				}),

				New("UIGradient", {
					Rotation = 90,
					ThemeTag = {
						Color = "AcrylicGradient",
					},
				}),
			}),

			New("ImageLabel", {
				Image = "rbxassetid://9968344105",
				ImageTransparency = 0.98,
				ScaleType = Enum.ScaleType.Tile,
				TileSize = UDim2.new(0, 128, 0, 128),
				Size = UDim2.fromScale(1, 1),
				BackgroundTransparency = 1,
			}, {
				New("UICorner", {
					CornerRadius = UDim.new(0, 8),
				}),
			}),

			New("ImageLabel", {
				Image = "rbxassetid://9968344227",
				ImageTransparency = 0.9,
				ScaleType = Enum.ScaleType.Tile,
				TileSize = UDim2.new(0, 128, 0, 128),
				Size = UDim2.fromScale(1, 1),
				BackgroundTransparency = 1,
				ThemeTag = {
					ImageTransparency = "AcrylicNoise",
				},
			}, {
				New("UICorner", {
					CornerRadius = UDim.new(0, 8),
				}),
			}),

			New("Frame", {
				BackgroundTransparency = 1,
				Size = UDim2.fromScale(1, 1),
				ZIndex = 2,
			}, {
				New("UICorner", {
					CornerRadius = UDim.new(0, 10),
				}),
				New("UIStroke", {
					Transparency = 0.25,
					Thickness = 1.4,
					Color = Color3.fromRGB(255, 255, 255),
				}, {
					New("UIGradient", {
						Rotation = 35,
						Color = ColorSequence.new({
							ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 224, 122)),
							ColorSequenceKeypoint.new(0.45, Color3.fromRGB(245, 158, 11)),
							ColorSequenceKeypoint.new(0.75, Color3.fromRGB(110, 76, 26)),
							ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 224, 122)),
						}),
					}),
				}),
			}),
		})

		local Blur

		if Library.UseAcrylic then
			Blur = AcrylicBlur()
			Blur.Frame.Parent = AcrylicPaint.Frame
			AcrylicPaint.Model = Blur.Model
			AcrylicPaint.AddParent = Blur.AddParent
			AcrylicPaint.SetVisibility = Blur.SetVisibility
		end

		return AcrylicPaint
	end
end

local Acrylic = {
	AcrylicBlur = AcrylicBlur(),
	CreateAcrylic = createAcrylic,
	AcrylicPaint = AcrylicPaint(),
}

function Acrylic.init()
	local baseEffect = Instance.new("DepthOfFieldEffect")
	baseEffect.FarIntensity = 0
	baseEffect.InFocusRadius = 0.1
	baseEffect.NearIntensity = 1

	local depthOfFieldDefaults = {}

	function Acrylic.Enable()
		for _, effect in pairs(depthOfFieldDefaults) do
			effect.Enabled = false
		end
		baseEffect.Parent = game:GetService("Lighting")
	end

	function Acrylic.Disable()
		for _, effect in pairs(depthOfFieldDefaults) do
			effect.Enabled = effect.enabled
		end
		baseEffect.Parent = nil
	end

	local function registerDefaults()
		local function register(object)
			if object:IsA("DepthOfFieldEffect") then
				depthOfFieldDefaults[object] = { enabled = object.Enabled }
			end
		end

		for _, child in pairs(game:GetService("Lighting"):GetChildren()) do
			register(child)
		end

		if game:GetService("Workspace").CurrentCamera then
			for _, child in pairs(game:GetService("Workspace").CurrentCamera:GetChildren()) do
				register(child)
			end
		end
	end

	registerDefaults()
	Acrylic.Enable()
end

local Components = {
	Assets = {
		Close = "rbxassetid://9886659671",
		Min = "rbxassetid://9886659276",
		Max = "rbxassetid://9886659406",
		Restore = "rbxassetid://9886659001",
	},
}

Components.Element = (function()
	local New = Creator.New

	local Spring = Flipper.Spring.new

	return function(Title, Desc, Parent, Hover, Options)
		local Element = {}
		local Options = Options or {}

		Element.TitleLabel = New("TextLabel", {
			FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Medium, Enum.FontStyle.Normal),
			Text = Title,
			TextColor3 = Color3.fromRGB(240, 240, 240),
			TextSize = 13,
			TextXAlignment = Enum.TextXAlignment.Left,
			Size = UDim2.new(1, 0, 0, 14),
			BackgroundColor3 = Color3.fromRGB(255, 255, 255),
			BackgroundTransparency = 1,
			LayoutOrder = 2,
			ThemeTag = {
				TextColor3 = "Text",
			},
		})

		Element.Header = New("Frame", {
			AutomaticSize = Enum.AutomaticSize.Y,
			BackgroundTransparency = 1,
			Size = UDim2.new(1, 0, 0, 14),
		}, {
			New("UIListLayout", {
				Padding = UDim.new(0, 5),
				FillDirection = Enum.FillDirection.Horizontal,
				SortOrder = Enum.SortOrder.LayoutOrder,
				VerticalAlignment = Enum.VerticalAlignment.Center,
			}),
		})

		if Options and Options.Icon then
			local iconImage = Options.Icon
			pcall(function()
				if Library and Library.GetIcon then
					local resolved = Library:GetIcon(Options.Icon)
					if resolved then iconImage = resolved end
				end
			end)
			Element.IconImage = New("ImageLabel", {
				Image = iconImage,
				Size = UDim2.fromOffset(16, 16),
				BackgroundTransparency = 1,
				LayoutOrder = 1,
				ThemeTag = {
					ImageColor3 = "Text",
				},
			})
			Element.IconImage.Parent = Element.Header
		end

		Element.TitleLabel.Parent = Element.Header

		Element.DescLabel = New("TextLabel", {
			FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json"),
			Text = Desc,
			TextColor3 = Color3.fromRGB(200, 200, 200),
			TextSize = 12,
			TextWrapped = true,
			TextXAlignment = Enum.TextXAlignment.Left,
			BackgroundColor3 = Color3.fromRGB(255, 255, 255),
			AutomaticSize = Enum.AutomaticSize.Y,
			BackgroundTransparency = 1,
			Size = UDim2.new(1, 0, 0, 14),
			ThemeTag = {
				TextColor3 = "SubText",
			},
		})

		Element.LabelHolder = New("Frame", {
			AutomaticSize = Enum.AutomaticSize.Y,
			BackgroundColor3 = Color3.fromRGB(255, 255, 255),
			BackgroundTransparency = 1,
			Position = UDim2.fromOffset(10, 0),
			Size = UDim2.new(1, -28, 0, 0),
		}, {
			New("UIListLayout", {
				SortOrder = Enum.SortOrder.LayoutOrder,
				VerticalAlignment = Enum.VerticalAlignment.Center,
			}),
			New("UIPadding", {
				PaddingBottom = UDim.new(0, 10),
				PaddingTop = UDim.new(0, 10),
			}),
			Element.Header,
			Element.DescLabel,
		})

		Element.Border = New("UIStroke", {
			Transparency = 0.5,
			ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
			Color = Color3.fromRGB(0, 0, 0),
			ThemeTag = {
				Color = "ElementBorder",
			},
		})

		Element.Frame = New("TextButton", {
			Visible = (Options.Visible ~= false),
			Size = UDim2.new(1, 0, 0, 0),
			BackgroundTransparency = 0.14,
			BackgroundColor3 = Color3.fromRGB(25, 28, 39),
			Parent = Parent,
			AutomaticSize = Enum.AutomaticSize.Y,
			Text = "",
			LayoutOrder = Options.LayoutOrder or 7,
			ThemeTag = {
				BackgroundColor3 = "Element",
				BackgroundTransparency = "ElementTransparency",
			},
		}, {
			New("UICorner", {
				CornerRadius = UDim.new(0, 6),
			}),
			Element.Border,
			Element.LabelHolder,
		})

		Element._rawTitle = Title or ""
		Element._rawDesc = Desc or ""

		function Element:SetTitle(Set)
			Element._rawTitle = Set
			local translated = (Library.Translate and Library:Translate(Set)) or Set
			Element.TitleLabel.Text = translated
			local hasTitle = (Set ~= nil and Set ~= "")
			Element.Header.Visible = hasTitle

			local curOff = (Element.DescLabel and Element.DescLabel.Size and Element.DescLabel.Size.X.Offset) or 0
			if curOff < 0 and curOff ~= -24 then
				Element._descXOffset = curOff
			end
			local keepOff = Element._descXOffset or 0

			if not hasTitle then
				if Element.IconImage then
					if not Element.DescRow then
						Element.DescRow = New("Frame", {
							AutomaticSize = Enum.AutomaticSize.Y,
							BackgroundTransparency = 1,
							Size = UDim2.new(1, 0, 0, 14),
							LayoutOrder = 2,
						}, {
							New("UIListLayout", {
								Padding = UDim.new(0, 5),
								FillDirection = Enum.FillDirection.Horizontal,
								SortOrder = Enum.SortOrder.LayoutOrder,
								VerticalAlignment = Enum.VerticalAlignment.Center,
							}),
						})
						Element.DescRow.Parent = Element.LabelHolder
					end

					if not Element.DescIconImage then
						Element.DescIconImage = New("ImageLabel", {
							Image = Element.IconImage.Image,
							Size = UDim2.fromOffset(16, 16),
							BackgroundTransparency = 1,
							LayoutOrder = 1,
							ThemeTag = {
								ImageColor3 = "Text",
							},
						})
						Element.DescIconImage.Parent = Element.DescRow
					else
						Element.DescIconImage.Image = Element.IconImage.Image
						Element.DescIconImage.Parent = Element.DescRow
					end

					Element.DescLabel.Parent = Element.DescRow
					Element.DescLabel.LayoutOrder = 2
					Element.DescLabel.Size = UDim2.new(1, keepOff - 24, 0, 14)
				else
					if Element.DescRow then
						Element.DescRow:Destroy()
						Element.DescRow = nil
						Element.DescIconImage = nil
					end
					Element.DescLabel.Parent = Element.LabelHolder
					Element.DescLabel.LayoutOrder = 2
					Element.DescLabel.Size = UDim2.new(1, keepOff, 0, 14)
				end
			else
				if Element.DescRow then
					Element.DescRow:Destroy()
					Element.DescRow = nil
					Element.DescIconImage = nil
				end
				Element.DescLabel.Parent = Element.LabelHolder
				Element.DescLabel.LayoutOrder = 2
				Element.DescLabel.Size = UDim2.new(1, keepOff, 0, 14)
			end
			if Library.Window and Library.Window.AllElements and Library.Window.AllElements[Element.Frame] then
				Library.Window.AllElements[Element.Frame].title = Set
				Library.Window.AllElements[Element.Frame].translatedTitle = translated
			elseif Library.Windows and #Library.Windows > 0 then
				local currentWindow = Library.Windows[#Library.Windows]
				if currentWindow and currentWindow.AllElements and currentWindow.AllElements[Element.Frame] then
					currentWindow.AllElements[Element.Frame].title = Set
					currentWindow.AllElements[Element.Frame].translatedTitle = translated
				end
			end
		end

		function Element:Visible(Bool)
			Element.Frame.Visible = Bool
		end

		function Element:SetDesc(Set)
			if Set == nil then
				Set = ""
			end
			Element._rawDesc = Set
			local translated = (Library.Translate and Library:Translate(Set)) or Set
			if Set == "" then
				Element.DescLabel.Visible = false
			else
				Element.DescLabel.Visible = true
			end
			Element.DescLabel.Text = translated
			if Library.Window and Library.Window.AllElements and Library.Window.AllElements[Element.Frame] then
				Library.Window.AllElements[Element.Frame].description = Set
				Library.Window.AllElements[Element.Frame].translatedDescription = translated
			elseif Library.Windows and #Library.Windows > 0 then
				local currentWindow = Library.Windows[#Library.Windows]
				if currentWindow and currentWindow.AllElements and currentWindow.AllElements[Element.Frame] then
					currentWindow.AllElements[Element.Frame].description = Set
					currentWindow.AllElements[Element.Frame].translatedDescription = translated
				end
			end
		end

		function Element:GetTitle()
			return Element.TitleLabel.Text
		end

		function Element:GetDesc()
			return Element.DescLabel.Text
		end

		function Element:Destroy()
			Element.Frame:Destroy()
		end

		Element.Header.Visible = not (Title == nil or Title == "")

		Element:SetTitle(Title or "")
		Element:SetDesc(Desc)

		if Library.RegisterTranslatable then
			Library:RegisterTranslatable(Element.Frame, function()
				Element:SetTitle(Element._rawTitle or "")
				Element:SetDesc(Element._rawDesc or "")
			end)
		end


		if Library.Window and Library.Window.RegisterElement then
			Library.Window.RegisterElement(Element.Frame, Title, "Element", Desc, Options._context)
		elseif Library.Windows and #Library.Windows > 0 then
			local currentWindow = Library.Windows[#Library.Windows]
			if currentWindow and currentWindow.RegisterElement then
				currentWindow.RegisterElement(Element.Frame, Title, "Element", Desc, Options._context)
			end
		end

		if Hover then
			local Motor, SetTransparency = Creator.SpringMotor(
				Creator.GetThemeProperty("ElementTransparency"),
				Element.Frame,
				"BackgroundTransparency",
				false,
				true
			)

			Creator.AddSignal(Element.Frame.MouseEnter, function()
				local baseT = Creator.GetThemeProperty("ElementTransparency") or 0.14
				local dT = Creator.GetThemeProperty("HoverChange") or 0.06
				SetTransparency(math.max(0, baseT - dT))
				Creator.OverrideTag(Element.Border, { Color = "Accent" })
				Element.Border.Transparency = 0.68
			end)
			Creator.AddSignal(Element.Frame.MouseLeave, function()
				local baseT = Creator.GetThemeProperty("ElementTransparency") or 0.14
				SetTransparency(baseT)
				Creator.OverrideTag(Element.Border, { Color = "ElementBorder" })
				Element.Border.Transparency = 0.45
			end)
			Creator.AddSignal(Element.Frame.MouseButton1Down, function()
				local baseT = Creator.GetThemeProperty("ElementTransparency") or 0.14
				local dT = Creator.GetThemeProperty("HoverChange") or 0.06
				SetTransparency(math.min(0.95, baseT + dT))
			end)
			Creator.AddSignal(Element.Frame.MouseButton1Up, function()
				local baseT = Creator.GetThemeProperty("ElementTransparency") or 0.14
				local dT = Creator.GetThemeProperty("HoverChange") or 0.06
				SetTransparency(math.max(0, baseT - dT))
			end)
		end

		return Element
	end
end)()
Components.Section = (function()
	local New = Creator.New

	return function(TitleOrConfig, Parent, OptsOrIcon)
		local Title = TitleOrConfig
		local Opts = {}
		if type(TitleOrConfig) == "table" then
			Opts = TitleOrConfig
			Title = Opts.Title or "Section"
		end
		if type(OptsOrIcon) == "table" then
			for k, v in pairs(OptsOrIcon) do
				if Opts[k] == nil then
					Opts[k] = v
				end
			end
		elseif type(OptsOrIcon) == "string" and OptsOrIcon ~= "" then
			Opts.Icon = OptsOrIcon
		end

		local Icon = Opts.Icon
		if Icon and not fischbypass then
			if Library:GetIcon(Icon) then
				Icon = Library:GetIcon(Icon)
			elseif Icon == "" then
				Icon = nil
			end
		end

		local isCollapsed = (Opts.Collapsed == true) or (Opts.DefaultOpen == false)
		local Section = {
			Title = tostring(Title or "Section"),
			Collapsed = isCollapsed,
			_itemCount = 0,
			_activeToggleMap = {},
			_activeCount = 0,
			_nextOrder = 0,
		}

		Section.Layout = New("UIListLayout", {
			Padding = UDim.new(0, 5),
			SortOrder = Enum.SortOrder.LayoutOrder,
		})

		Section.Container = New("Frame", {
			Name = "Container",
			Size = UDim2.new(1, -12, 0, 0),
			Position = UDim2.fromOffset(6, 36),
			BackgroundTransparency = 1,
			Visible = not isCollapsed,
		}, {
			Section.Layout,
		})

		local AccentBar = New("Frame", {
			Size = UDim2.fromOffset(3, 14),
			Position = UDim2.new(0, 10, 0.5, 0),
			AnchorPoint = Vector2.new(0, 0.5),
			BorderSizePixel = 0,
			ThemeTag = { BackgroundColor3 = "Accent" },
		}, {
			New("UICorner", { CornerRadius = UDim.new(1, 0) }),
		})

		local HeaderIcon = Icon and New("ImageLabel", {
			Image = Icon,
			Size = UDim2.fromOffset(14, 14),
			Position = UDim2.new(0, 20, 0.5, 0),
			AnchorPoint = Vector2.new(0, 0.5),
			BackgroundTransparency = 1,
			ThemeTag = { ImageColor3 = "Accent" },
		}) or nil

		local titleLeft = Icon and 40 or 20
		Section._rawTitle = Section.Title
		local TitleLabel = New("TextLabel", {
			RichText = true,
			Text = (Library.Translate and Library:Translate(Section._rawTitle)) or Section.Title,
			TextTransparency = 0,
			FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal),
			TextSize = 14,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextYAlignment = Enum.TextYAlignment.Center,
			TextTruncate = Enum.TextTruncate.AtEnd,
			Size = UDim2.new(1, -(titleLeft + 94), 1, 0),
			Position = UDim2.fromOffset(titleLeft, 0),
			BackgroundTransparency = 1,
			ThemeTag = { TextColor3 = "Text" },
		})
		if Library.RegisterTranslatable then
			Library:RegisterTranslatable(TitleLabel, function()
				TitleLabel.Text = Library:Translate(Section._rawTitle or "")
				if Section.UpdateStatusPill then
					Section.UpdateStatusPill()
				end
			end)
		end

		local StatusPill = New("TextLabel", {
			Name = "StatusPill",
			AutomaticSize = Enum.AutomaticSize.X,
			Size = UDim2.fromOffset(0, 18),
			Position = UDim2.new(1, -30, 0.5, 0),
			AnchorPoint = Vector2.new(1, 0.5),
			BackgroundColor3 = Color3.fromRGB(36, 40, 54),
			BackgroundTransparency = 0.15,
			FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal),
			TextSize = 10,
			Text = "",
			Visible = false,
			ThemeTag = { TextColor3 = "SubText" },
		}, {
			New("UICorner", { CornerRadius = UDim.new(1, 0) }),
			New("UIPadding", { PaddingLeft = UDim.new(0, 6), PaddingRight = UDim.new(0, 6) }),
		})

		local Chevron = New("ImageLabel", {
			Image = "rbxassetid://10709790948",
			Size = UDim2.fromOffset(14, 14),
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, -10, 0.5, 0),
			BackgroundTransparency = 1,
			Rotation = isCollapsed and -90 or 0,
			ThemeTag = { ImageColor3 = "SubText" },
		})

		local SectionHeader = New("TextButton", {
			Name = "Header",
			Size = UDim2.new(1, 0, 0, 34),
			Position = UDim2.fromOffset(0, 0),
			BackgroundTransparency = 1,
			Text = "",
			AutoButtonColor = false,
		}, {
			AccentBar,
			HeaderIcon,
			TitleLabel,
			StatusPill,
			Chevron,
		})

		local CardStroke = New("UIStroke", {
			Transparency = 0.45,
			Thickness = 1,
			ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
			ThemeTag = { Color = "ElementBorder" },
		})

		Section.Root = New("Frame", {
			BackgroundTransparency = 0.35,
			BackgroundColor3 = Color3.fromRGB(20, 23, 33),
			Size = UDim2.new(1, 0, 0, 34),
			LayoutOrder = Opts.LayoutOrder or 7,
			Parent = Parent,
			ClipsDescendants = true,
			ThemeTag = { BackgroundColor3 = "SectionHeaderBg" },
		}, {
			New("UICorner", { CornerRadius = UDim.new(0, 8) }),
			CardStroke,
			SectionHeader,
			Section.Container,
		})

		local function updateSize()
			local scale = Library.GetUIScale and Library.GetUIScale() or 1
			local contentY = math.ceil(Section.Layout.AbsoluteContentSize.Y / scale)
			Section.Container.Size = UDim2.new(1, -12, 0, contentY)
			if Section.Collapsed then
				Section.Container.Visible = false
				Section.Root.Size = UDim2.new(1, 0, 0, 34)
			else
				Section.Container.Visible = true
				local extra = (contentY > 0) and (contentY + 44) or 34
				Section.Root.Size = UDim2.new(1, 0, 0, extra)
			end
		end
		Section.UpdateSize = updateSize

		local function updatePill()
			if Section._activeCount > 0 then
				StatusPill.Visible = true
				local activeTxt = tostring(Section._activeCount) .. " ON"
				StatusPill.Text = (Library.Translate and Library:Translate(activeTxt)) or activeTxt
				StatusPill.BackgroundColor3 = Creator.GetThemeProperty("Accent") or Color3.fromRGB(250, 196, 36)
				StatusPill.BackgroundTransparency = 0.1
				Creator.OverrideTag(StatusPill, { TextColor3 = "ToggleToggled" })
			elseif Section.Collapsed and Section._itemCount > 0 then
				StatusPill.Visible = true
				local itemsTxt = tostring(Section._itemCount) .. " items"
				StatusPill.Text = (Library.Translate and Library:Translate(itemsTxt)) or itemsTxt
				StatusPill.BackgroundColor3 = Color3.fromRGB(36, 40, 54)
				StatusPill.BackgroundTransparency = 0.2
				Creator.OverrideTag(StatusPill, { TextColor3 = "SubText" })
			else
				StatusPill.Visible = false
			end
		end
		Section.UpdateStatusPill = updatePill

		function Section:SetCollapsed(collapsed)
			Section.Collapsed = (collapsed == true)
			TweenService:Create(
				Chevron,
				TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
				{ Rotation = Section.Collapsed and -90 or 0 }
			):Play()
			updateSize()
			updatePill()
		end

		function Section:Toggle()
			Section:SetCollapsed(not Section.Collapsed)
		end

		function Section:NotifyToggleChanged(toggleObj, state)
			Section._activeToggleMap[toggleObj] = state and true or nil
			local cnt = 0
			for _ in pairs(Section._activeToggleMap) do
				cnt = cnt + 1
			end
			Section._activeCount = cnt
			updatePill()
		end

		Creator.AddSignal(SectionHeader.MouseButton1Click, function()
			Section:Toggle()
		end)

		Creator.AddSignal(SectionHeader.MouseEnter, function()
			CardStroke.Transparency = 0.25
			Creator.OverrideTag(CardStroke, { Color = "Accent" })
		end)

		Creator.AddSignal(SectionHeader.MouseLeave, function()
			CardStroke.Transparency = 0.45
			Creator.OverrideTag(CardStroke, { Color = "ElementBorder" })
		end)

		Creator.AddSignal(Section.Layout:GetPropertyChangedSignal("AbsoluteContentSize"), function()
			updateSize()
		end)
		Creator.AddSignal(Section.Container.ChildAdded, function(ch)
			if ch and not ch:IsA("UIListLayout") and not ch:IsA("UIPadding") then
				Section._itemCount = Section._itemCount + 1
				updatePill()
			end
		end)

		if Library.Window and Library.Window.RegisterElement then
			Library.Window.RegisterElement(Section.Root, Section.Title, "Section")
		elseif Library.Windows and #Library.Windows > 0 then
			local currentWindow = Library.Windows[#Library.Windows]
			if currentWindow and currentWindow.RegisterElement then
				currentWindow.RegisterElement(Section.Root, Section.Title, "Section")
			end
		end

		updateSize()
		updatePill()
		return Section
	end
end)()
Components.Tab = (function()
	local New = Creator.New
	local Spring = Flipper.Spring.new
	local Instant = Flipper.Instant.new
	local Components = Components

	local TabModule = {
		Window = nil,
		Tabs = {},
		Containers = {},
		SelectedTab = 0,
		TabCount = 0,
		AnimationTask = nil,
		CurrentAnimationTab = 0,
	}

	function TabModule:Init(Window)
		TabModule.Window = Window
		return TabModule
	end

	function TabModule:GetCurrentTabPos()
		local scale = Library.GetUIScale and Library.GetUIScale() or 1
		local TabHolderPos = TabModule.Window.TabHolder.AbsolutePosition.Y
		local TabPos = TabModule.Tabs[TabModule.SelectedTab].Frame.AbsolutePosition.Y

		return (TabPos - TabHolderPos) / scale
	end

	function TabModule:New(Title, Icon, Parent)
		local Window = TabModule.Window
		local Elements = Library.Elements

		TabModule.TabCount = TabModule.TabCount + 1
		local TabIndex = TabModule.TabCount

		local Tab = {
			Selected = false,
			Name = Title,
			Type = "Tab",
		}

		if not fischbypass then 
			if Library:GetIcon(Icon) then
				Icon = Library:GetIcon(Icon)
			end

			if Icon == "" or nil then
				Icon = nil
			end
		end

		Tab._tabIndex = TabIndex
		Tab._nextOrder = 0
		Tab._activeSection = nil
		Tab._activeToggleMap = {}
		Tab._activeCount = 0

		Tab._rawTitle = Title
		local TabTitleLabel = New("TextLabel", {
			Name = "TabLabel",
			AnchorPoint = Vector2.new(0, 0.5),
			Position = not fischbypass and Icon and UDim2.new(0, 30, 0.5, 0) or UDim2.new(0, 12, 0.5, 0),
			Text = (Library.Translate and Library:Translate(Title)) or Title,
			RichText = true,
			TextColor3 = Color3.fromRGB(255, 255, 255),
			TextTransparency = 0,
			FontFace = Font.new(
				"rbxasset://fonts/families/GothamSSm.json",
				Enum.FontWeight.Medium,
				Enum.FontStyle.Normal
			),
			TextSize = 12,
			TextXAlignment = "Left",
			TextYAlignment = "Center",
			TextTruncate = Enum.TextTruncate.AtEnd,
			Size = UDim2.new(1, Icon and -56 or -38, 1, 0),
			BackgroundTransparency = 1,
			ZIndex = 11,
			ThemeTag = {
				TextColor3 = "SubText",
			},
		})

		local TabIconLabel = New("ImageLabel", {
			Name = "TabIcon",
			AnchorPoint = Vector2.new(0, 0.5),
			Size = UDim2.fromOffset(15, 15),
			Position = UDim2.new(0, 9, 0.5, 0),
			BackgroundTransparency = 1,
			Image = Icon and Icon or nil,
			ZIndex = 11,
			ThemeTag = {
				ImageColor3 = "SubText",
			},
		})

		local TabBadge = New("TextLabel", {
			Name = "ActiveBadge",
			Size = UDim2.fromOffset(18, 15),
			Position = UDim2.new(1, -6, 0.5, 0),
			AnchorPoint = Vector2.new(1, 0.5),
			BackgroundColor3 = Color3.fromRGB(250, 196, 36),
			BackgroundTransparency = 0.08,
			Text = "0",
			TextColor3 = Color3.fromRGB(15, 17, 24),
			FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal),
			TextSize = 10,
			Visible = false,
			ZIndex = 12,
		}, {
			New("UICorner", { CornerRadius = UDim.new(1, 0) }),
		})

		Tab.Frame = New("TextButton", {
			Size = UDim2.new(1, 0, 0, 32),
			BackgroundTransparency = 0.96,
			LayoutOrder = TabIndex,
			Parent = Parent,
			ZIndex = 10,
			ThemeTag = {
				BackgroundColor3 = "Tab",
			},
		}, {
			New("UICorner", {
				CornerRadius = UDim.new(0, 6),
			}),
			TabTitleLabel,
			TabIconLabel,
			TabBadge,
		})

		Tab.TitleLabel = TabTitleLabel
		Tab.IconLabel = TabIconLabel
		Tab.Badge = TabBadge
		if Library.RegisterTranslatable then
			Library:RegisterTranslatable(TabTitleLabel, function()
				TabTitleLabel.Text = Library:Translate(Tab._rawTitle or "")
			end)
		end

		function Tab:UpdateBadge(customText, customBg)
			if customText ~= nil then
				TabBadge.Text = tostring(customText)
				TabBadge.BackgroundColor3 = customBg or Color3.fromRGB(249, 115, 22)
				TabBadge.Visible = true
				return
			end
			if Tab._activeCount > 0 then
				TabBadge.Text = tostring(Tab._activeCount)
				TabBadge.BackgroundColor3 = Creator.GetThemeProperty("Accent") or Color3.fromRGB(250, 196, 36)
				TabBadge.Visible = true
			else
				TabBadge.Visible = false
			end
		end

		function Tab:NotifyToggleChanged(toggleObj, state)
			Tab._activeToggleMap[toggleObj] = state and true or nil
			local cnt = 0
			for _ in pairs(Tab._activeToggleMap) do
				cnt = cnt + 1
			end
			Tab._activeCount = cnt
			Tab:UpdateBadge()
		end

		local ContainerLayout = New("UIListLayout", {
			Padding = UDim.new(0, 5),
			SortOrder = Enum.SortOrder.LayoutOrder,
		})

		Tab.ContainerAnim = New("CanvasGroup", {
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			GroupTransparency = 0,
			Parent = Window.ContainerHolder,
			Visible = false,
			Position = UDim2.fromOffset(0, 0),
		})

		Tab.ContainerFrame = New("ScrollingFrame", {
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			Parent = Tab.ContainerAnim,
			Visible = true,
			BottomImage = "rbxassetid://6889812791",
			MidImage = "rbxassetid://6889812721",
			TopImage = "rbxassetid://6276641225",
			ScrollBarImageColor3 = Color3.fromRGB(255, 255, 255),
			ScrollBarImageTransparency = 0.95,
			ScrollBarThickness = 3,
			BorderSizePixel = 0,
			CanvasSize = UDim2.fromScale(0, 0),
			ScrollingDirection = Enum.ScrollingDirection.Y,
			ScrollingEnabled = true,
		}, {
			ContainerLayout,
			New("UIPadding", {
				PaddingRight = UDim.new(0, 10),
				PaddingLeft = UDim.new(0, 1),
				PaddingTop = UDim.new(0, 1),
				PaddingBottom = UDim.new(0, 1),
			}),
		})

		Tab.ContainerXMotor = Flipper.SingleMotor.new(0)
		Tab.ContainerTransparencyMotor = Flipper.SingleMotor.new(0)

		Tab.ContainerXMotor:onStep(function(Value)
			if Tab.ContainerAnim and Tab.ContainerAnim.Parent then
				Tab.ContainerAnim.Position = UDim2.fromOffset(Value, 0)
			end
		end)

		Tab.ContainerTransparencyMotor:onStep(function(Value)
			if Tab.ContainerAnim and Tab.ContainerAnim.Parent then
				Tab.ContainerAnim.GroupTransparency = Value
			end
		end)

		Creator.AddSignal(ContainerLayout:GetPropertyChangedSignal("AbsoluteContentSize"), function()
			local scale = Library.GetUIScale and Library.GetUIScale() or 1
			Tab.ContainerFrame.CanvasSize = UDim2.new(0, 0, 0, math.ceil(ContainerLayout.AbsoluteContentSize.Y / scale) + 2)
		end)

		Tab.Motor, Tab.SetTransparency = Creator.SpringMotor(0.96, Tab.Frame, "BackgroundTransparency")

		Creator.AddSignal(Tab.Frame.MouseEnter, function()
			Tab.SetTransparency(Tab.Selected and 0.84 or 0.90)
		end)
		Creator.AddSignal(Tab.Frame.MouseLeave, function()
			Tab.SetTransparency(Tab.Selected and 0.86 or 0.96)
		end)
		Creator.AddSignal(Tab.Frame.MouseButton1Down, function()
			Tab.SetTransparency(0.92)
		end)
		Creator.AddSignal(Tab.Frame.MouseButton1Up, function()
			Tab.SetTransparency(Tab.Selected and 0.84 or 0.90)
		end)
		Creator.AddSignal(Tab.Frame.MouseButton1Click, function()
			TabModule:SelectTab(TabIndex)
		end)

		TabModule.Containers[TabIndex] = Tab.ContainerAnim
		TabModule.Tabs[TabIndex] = Tab

		Tab.Container = Tab.ContainerFrame
		Tab.ScrollFrame = Tab.Container

		Tab.SubTabs = {}
		Tab.SubTabContainers = {}
		Tab.SelectedSubTab = 0
		Tab.SubTabCount = 0
		Tab.SubTabHolder = nil

		function Tab:AddSubTab(Title, Icon)
			self.SubTabCount = self.SubTabCount + 1
			local SubTabIndex = self.SubTabCount

			if not self.SubTabHolder then
				local SubTabListLayout = New("UIListLayout", {
					Padding = UDim.new(0, 6),
					FillDirection = Enum.FillDirection.Horizontal,
					SortOrder = Enum.SortOrder.LayoutOrder,
					VerticalAlignment = Enum.VerticalAlignment.Center,
				})

				self.SubTabHolder = New("ScrollingFrame", {
					Size = UDim2.new(1, -20, 0, 40),
					Position = UDim2.fromOffset(1, 8),
					BackgroundTransparency = 1,
					Parent = self.ContainerFrame,
					ScrollingDirection = Enum.ScrollingDirection.X,
					ScrollBarThickness = 0,
					ScrollBarImageTransparency = 1,
					ScrollBarImageColor3 = Color3.fromRGB(255, 255, 255),
					CanvasSize = UDim2.fromScale(0, 1),
					BorderSizePixel = 0,
				}, {
					SubTabListLayout,
					New("UIPadding", {
						PaddingLeft = UDim.new(0, 0),
						PaddingRight = UDim.new(0, 0),
						PaddingTop = UDim.new(0, 0),
						PaddingBottom = UDim.new(0, 0),
					}),
				})

				Creator.AddSignal(SubTabListLayout:GetPropertyChangedSignal("AbsoluteContentSize"), function()
					local scale = Library.GetUIScale and Library.GetUIScale() or 1
					self.SubTabHolder.CanvasSize = UDim2.new(0, math.ceil(SubTabListLayout.AbsoluteContentSize.X / scale), 0, 40)
				end)

				local SubTabContainerHolder = New("Frame", {
					Size = UDim2.new(1, -11, 1, -56),
					Position = UDim2.fromOffset(1, 48),
					BackgroundTransparency = 1,
					ClipsDescendants = true,
					Parent = self.ContainerFrame,
				})

				self.SubTabContainerHolder = SubTabContainerHolder
			end

			local SubTabIcon = Icon
			if not fischbypass then 
				if Library:GetIcon(Icon) then
					SubTabIcon = Library:GetIcon(Icon)
				end

				if SubTabIcon == "" or nil then
					SubTabIcon = nil
				end
			end

			local SubTabButton = New("TextButton", {
				Size = UDim2.new(0, 0, 0, 32),
				AutomaticSize = Enum.AutomaticSize.X,
				BackgroundTransparency = 0.92,
				Parent = self.SubTabHolder,
				Text = "",
				ThemeTag = {
					BackgroundColor3 = "Tab",
				},
			}, {
				New("UICorner", {
					CornerRadius = UDim.new(0, 6),
				}),
				New("UIStroke", {
					Transparency = 1,
					Thickness = 1,
					ThemeTag = {
						Color = "Accent",
					},
				}),
				New("UIListLayout", {
					Padding = UDim.new(0, 6),
					FillDirection = Enum.FillDirection.Horizontal,
					SortOrder = Enum.SortOrder.LayoutOrder,
					VerticalAlignment = Enum.VerticalAlignment.Center,
					HorizontalAlignment = Enum.HorizontalAlignment.Center,
				}),
				New("UIPadding", {
					PaddingLeft = UDim.new(0, 12),
					PaddingRight = UDim.new(0, 12),
					PaddingTop = UDim.new(0, 6),
					PaddingBottom = UDim.new(0, 6),
				}),
				SubTabIcon and New("ImageLabel", {
					Size = UDim2.fromOffset(16, 16),
					BackgroundTransparency = 1,
					Image = SubTabIcon,
					LayoutOrder = 1,
					ThemeTag = {
						ImageColor3 = "Text",
					},
				}) or nil,
				New("TextLabel", {
					Text = Title,
					RichText = true,
					TextColor3 = Color3.fromRGB(255, 255, 255),
					TextTransparency = 0,
					FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal),
					TextSize = 12,
					TextXAlignment = "Left",
					TextYAlignment = "Center",
					Size = UDim2.new(0, 0, 1, 0),
					AutomaticSize = Enum.AutomaticSize.X,
					BackgroundTransparency = 1,
					LayoutOrder = 2,
					ThemeTag = {
						TextColor3 = "Text",
					},
				}),
			})

			local SubTabContainerAnim = New("CanvasGroup", {
				Size = UDim2.fromScale(1, 1),
				BackgroundTransparency = 1,
				GroupTransparency = 0,
				Parent = self.SubTabContainerHolder,
				Visible = false,
				Position = UDim2.fromOffset(0, 0),
			})

			local SubTabContainer = New("ScrollingFrame", {
				Size = UDim2.fromScale(1, 1),
				BackgroundTransparency = 1,
				Parent = SubTabContainerAnim,
				Visible = true,
				BottomImage = "rbxassetid://6889812791",
				MidImage = "rbxassetid://6889812721",
				TopImage = "rbxassetid://6276641225",
				ScrollBarImageColor3 = Color3.fromRGB(255, 255, 255),
				ScrollBarImageTransparency = 0.95,
				ScrollBarThickness = 3,
				BorderSizePixel = 0,
				CanvasSize = UDim2.fromScale(0, 0),
				ScrollingDirection = Enum.ScrollingDirection.Y,
				ScrollingEnabled = true,
			}, {
				New("UIListLayout", {
					Padding = UDim.new(0, 5),
					SortOrder = Enum.SortOrder.LayoutOrder,
				}),
				New("UIPadding", {
					PaddingRight = UDim.new(0, 10),
					PaddingLeft = UDim.new(0, 1),
					PaddingTop = UDim.new(0, 1),
					PaddingBottom = UDim.new(0, 1),
				}),
			})

			local SubTabLayout = SubTabContainer:FindFirstChild("UIListLayout")
			Creator.AddSignal(SubTabLayout:GetPropertyChangedSignal("AbsoluteContentSize"), function()
				local scale = Library.GetUIScale and Library.GetUIScale() or 1
				SubTabContainer.CanvasSize = UDim2.new(0, 0, 0, math.ceil(SubTabLayout.AbsoluteContentSize.Y / scale) + 2)
			end)

			local SubTabXMotor = Flipper.SingleMotor.new(0)
			local SubTabTransparencyMotor = Flipper.SingleMotor.new(0)

			SubTabXMotor:onStep(function(Value)
				if SubTabContainerAnim and SubTabContainerAnim.Parent then
					SubTabContainerAnim.Position = UDim2.fromOffset(Value, 0)
				end
			end)

			SubTabTransparencyMotor:onStep(function(Value)
				if SubTabContainerAnim and SubTabContainerAnim.Parent then
					SubTabContainerAnim.GroupTransparency = Value
				end
			end)

			local SubTabMotor, SubTabSetTransparency = Creator.SpringMotor(0.92, SubTabButton, "BackgroundTransparency")
			local SubTabStroke = SubTabButton:FindFirstChild("UIStroke")

			local function UpdateSubTabAppearance()
				if self.SelectedSubTab == SubTabIndex then
					SubTabSetTransparency(0.75)
					if SubTabStroke then
						SubTabStroke.Transparency = 0
					end
				else
					SubTabSetTransparency(0.92)
					if SubTabStroke then
						SubTabStroke.Transparency = 1
					end
				end
			end

			Creator.AddSignal(SubTabButton.MouseEnter, function()
				if self.SelectedSubTab ~= SubTabIndex then
					SubTabSetTransparency(0.87)
				end
			end)

			Creator.AddSignal(SubTabButton.MouseLeave, function()
				UpdateSubTabAppearance()
			end)

			Creator.AddSignal(SubTabButton.MouseButton1Down, function()
				SubTabSetTransparency(0.92)
			end)

			Creator.AddSignal(SubTabButton.MouseButton1Up, function()
				UpdateSubTabAppearance()
			end)

			UpdateSubTabAppearance()

			Creator.AddSignal(SubTabButton.MouseButton1Click, function()
				self:SelectSubTab(SubTabIndex)
			end)

			local SubTab = {
				Type = "SubTab",
				Name = Title,
				Button = SubTabButton,
				Container = SubTabContainer,
				ContainerAnim = SubTabContainerAnim,
				XMotor = SubTabXMotor,
				TransparencyMotor = SubTabTransparencyMotor,
				SetTransparency = SubTabSetTransparency,
				Selected = false,
			}

			self.SubTabs[SubTabIndex] = SubTab
			self.SubTabContainers[SubTabIndex] = SubTabContainerAnim

			if self.SubTabCount == 1 then
				self:SelectSubTab(SubTabIndex)
			end

			function SubTab:AddSection(SectionTitle, SectionIcon)
				local Section = { Type = "Section" }

				local Icon = SectionIcon
				if not fischbypass then 
					if Library:GetIcon(Icon) then
						Icon = Library:GetIcon(Icon)
					end

					if Icon == "" or nil then
						Icon = nil
					end
				end

				local SectionFrame = Components.Section(SectionTitle, SubTab.Container, Icon)
				Section.Container = SectionFrame.Container
				Section.ScrollFrame = SubTab.Container

				setmetatable(Section, Elements)
				return Section
			end

			setmetatable(SubTab, Elements)
			return SubTab
		end

		function Tab:SelectSubTab(SubTabIndex)
			if self.SelectedSubTab == SubTabIndex then
				return
			end

			local PreviousSubTab = self.SelectedSubTab
			local Direction = (PreviousSubTab > 0 and SubTabIndex > PreviousSubTab) and 1 or -1
			if PreviousSubTab == 0 then
				Direction = 0
			end

			local scale = Library.GetUIScale and Library.GetUIScale() or 1
			local ContainerSize = (self.SubTabContainerHolder and self.SubTabContainerHolder.AbsoluteSize.X / scale) or 500
			local SlideDistance = math.min(ContainerSize * 0.15, 60)

			self.SelectedSubTab = SubTabIndex

			for idx, SubTabObj in next, self.SubTabs do
				SubTabObj.Selected = (idx == SubTabIndex)
				local SubTabStroke = SubTabObj.Button:FindFirstChild("UIStroke")
				if idx == SubTabIndex then
					SubTabObj.SetTransparency(0.75)
					if SubTabStroke then
						SubTabStroke.Transparency = 0
					end
				else
					SubTabObj.SetTransparency(0.92)
					if SubTabStroke then
						SubTabStroke.Transparency = 1
					end
				end
			end

			if PreviousSubTab > 0 and PreviousSubTab ~= SubTabIndex and self.SubTabs[PreviousSubTab] and self.SubTabs[SubTabIndex] then
				local OldContainer = self.SubTabs[PreviousSubTab].ContainerAnim
				local NewContainer = self.SubTabs[SubTabIndex].ContainerAnim
				local OldSubTab = self.SubTabs[PreviousSubTab]
				local NewSubTab = self.SubTabs[SubTabIndex]

				for idx, Container in next, self.SubTabContainers do
					if Container and idx ~= PreviousSubTab and idx ~= SubTabIndex then
						Container.Visible = false
						Container.Position = UDim2.fromOffset(0, 0)
						Container.GroupTransparency = 0
						if self.SubTabs[idx] then
							pcall(function()
								self.SubTabs[idx].XMotor:setGoal(Instant(0))
								self.SubTabs[idx].TransparencyMotor:setGoal(Instant(0))
							end)
						end
					end
				end

				OldContainer.Visible = true
				OldContainer.Position = UDim2.fromOffset(0, 0)
				OldContainer.GroupTransparency = 0
				pcall(function()
					OldSubTab.XMotor:setGoal(Instant(0))
					OldSubTab.TransparencyMotor:setGoal(Instant(0))
				end)

				NewContainer.Visible = true
				NewContainer.Position = UDim2.fromOffset(Direction * SlideDistance, 0)
				NewContainer.GroupTransparency = 1
				pcall(function()
					NewSubTab.XMotor:setGoal(Instant(Direction * SlideDistance))
					NewSubTab.TransparencyMotor:setGoal(Instant(1))
				end)

				task.wait()

				pcall(function()
					OldSubTab.XMotor:setGoal(Spring(-Direction * SlideDistance, { frequency = 4, dampingRatio = 0.7 }))
					OldSubTab.TransparencyMotor:setGoal(Spring(1, { frequency = 4, dampingRatio = 0.7 }))
				end)

				pcall(function()
					NewSubTab.XMotor:setGoal(Spring(0, { frequency = 4, dampingRatio = 0.7 }))
					NewSubTab.TransparencyMotor:setGoal(Spring(0, { frequency = 4, dampingRatio = 0.7 }))
				end)

				task.spawn(function()
					task.wait(0.5)
					if self.SelectedSubTab == SubTabIndex and self.SubTabs[PreviousSubTab] then
						local OldContainer = self.SubTabs[PreviousSubTab].ContainerAnim
						local OldSubTab = self.SubTabs[PreviousSubTab]
						if OldContainer and OldContainer.Parent then
							OldContainer.Visible = false
							OldContainer.Position = UDim2.fromOffset(0, 0)
							OldContainer.GroupTransparency = 0
						end
						if OldSubTab and OldSubTab.XMotor and OldSubTab.TransparencyMotor then
							pcall(function()
								OldSubTab.XMotor:setGoal(Instant(0))
								OldSubTab.TransparencyMotor:setGoal(Instant(0))
							end)
						end
					end
				end)
			else
				for idx, Container in next, self.SubTabContainers do
					if Container then
						Container.Visible = (idx == SubTabIndex)
						Container.Position = UDim2.fromOffset(0, 0)
						Container.GroupTransparency = 0
						if self.SubTabs[idx] then
							pcall(function()
								self.SubTabs[idx].XMotor:setGoal(Instant(0))
								self.SubTabs[idx].TransparencyMotor:setGoal(Instant(0))
							end)
						end
					end
				end
			end
		end

		function Tab:AddSection(SectionTitle, SectionOptsOrIcon)
			if self.SelectedSubTab > 0 and self.SubTabs[self.SelectedSubTab] then
				return self.SubTabs[self.SelectedSubTab]:AddSection(SectionTitle, SectionOptsOrIcon)
			end

			Tab._nextOrder = (Tab._nextOrder or 0) + 1
			local secOpts = {}
			local titleArg = SectionTitle
			if type(SectionTitle) == "table" then
				for k, v in pairs(SectionTitle) do secOpts[k] = v end
				titleArg = secOpts.Title or "Section"
			end
			if type(SectionOptsOrIcon) == "table" then
				for k, v in pairs(SectionOptsOrIcon) do
					if secOpts[k] == nil then secOpts[k] = v end
				end
			elseif type(SectionOptsOrIcon) == "string" and SectionOptsOrIcon ~= "" then
				secOpts.Icon = SectionOptsOrIcon
			end
			secOpts.LayoutOrder = secOpts.LayoutOrder or Tab._nextOrder

			local SectionFrame = Components.Section(titleArg, Tab.Container, secOpts)
			local Section = {
				Type = "Section",
				Title = SectionFrame.Title,
				Root = SectionFrame.Root,
				Container = SectionFrame.Container,
				ScrollFrame = Tab.Container,
				_tab = Tab,
				_tabIndex = Tab._tabIndex,
				_tabName = Tab.Name,
				_nextOrder = 0,
				_sectionObj = SectionFrame,
				SetCollapsed = function(_, b) SectionFrame:SetCollapsed(b) end,
				Toggle = function() SectionFrame:Toggle() end,
				NotifyToggleChanged = function(_, tog, st)
					SectionFrame:NotifyToggleChanged(tog, st)
					Tab:NotifyToggleChanged(tog, st)
				end,
			}

			Tab._activeSection = Section
			setmetatable(Section, Elements)
			return Section
		end

		setmetatable(Tab, Elements)
		return Tab
	end

	function TabModule:SelectTab(Tab)
		if TabModule.SelectedTab == Tab then
			return
		end
		
		if TabModule.AnimationTask then
			task.cancel(TabModule.AnimationTask)
			TabModule.AnimationTask = nil
		end

		local Window = TabModule.Window
		local PreviousTab = TabModule.SelectedTab
		
		local Direction = (PreviousTab > 0 and Tab > PreviousTab) and 1 or -1
		if PreviousTab == 0 then
			Direction = 0
		end
		
		local scale = Library.GetUIScale and Library.GetUIScale() or 1
		local ContainerSize = (Window.ContainerHolder and Window.ContainerHolder.AbsoluteSize.X / scale) or (Window.ContainerCanvas and Window.ContainerCanvas.AbsoluteSize.X / scale) or 500
		local SlideDistance = math.min(ContainerSize * 0.15, 60)

		TabModule.SelectedTab = Tab
		TabModule.CurrentAnimationTab = Tab

		for _, TabObject in next, TabModule.Tabs do
			TabObject.SetTransparency(0.96)
			TabObject.Selected = false
			if TabObject.TitleLabel then
				Creator.OverrideTag(TabObject.TitleLabel, { TextColor3 = "SubText" })
			end
			if TabObject.IconLabel then
				Creator.OverrideTag(TabObject.IconLabel, { ImageColor3 = "SubText" })
			end
		end
		TabModule.Tabs[Tab].SetTransparency(0.86)
		TabModule.Tabs[Tab].Selected = true
		if TabModule.Tabs[Tab].TitleLabel then
			Creator.OverrideTag(TabModule.Tabs[Tab].TitleLabel, { TextColor3 = "Text" })
		end
		if TabModule.Tabs[Tab].IconLabel then
			Creator.OverrideTag(TabModule.Tabs[Tab].IconLabel, { ImageColor3 = "Accent" })
		end

		Window._currentTabName = TabModule.Tabs[Tab].Name
		Window.TabDisplay.Text = (Library.Translate and Library:Translate(Window._currentTabName)) or Window._currentTabName
		Window.SelectorPosMotor:setGoal(Spring(TabModule:GetCurrentTabPos(), { frequency = 6 }))

		if PreviousTab > 0 and PreviousTab ~= Tab and TabModule.Tabs[PreviousTab] and TabModule.Tabs[Tab] then
			local OldContainer = TabModule.Tabs[PreviousTab].ContainerAnim
			local NewContainer = TabModule.Tabs[Tab].ContainerAnim
			local OldTab = TabModule.Tabs[PreviousTab]
			local NewTab = TabModule.Tabs[Tab]

			if not OldContainer or not NewContainer or not OldTab.ContainerXMotor or not OldTab.ContainerTransparencyMotor or not NewTab.ContainerXMotor or not NewTab.ContainerTransparencyMotor then
				for idx, Container in next, TabModule.Containers do
					if Container then
						Container.Visible = (idx == Tab)
						Container.Position = UDim2.fromOffset(0, 0)
						Container.GroupTransparency = 0
					end
				end
				return
			end

			for idx, Container in next, TabModule.Containers do
				if Container and idx ~= PreviousTab and idx ~= Tab then
					Container.Visible = false
					Container.Position = UDim2.fromOffset(0, 0)
					Container.GroupTransparency = 0
					if TabModule.Tabs[idx] and TabModule.Tabs[idx].ContainerXMotor and TabModule.Tabs[idx].ContainerTransparencyMotor then
						pcall(function()
							TabModule.Tabs[idx].ContainerXMotor:setGoal(Instant(0))
							TabModule.Tabs[idx].ContainerTransparencyMotor:setGoal(Instant(0))
						end)
					end
				end
			end

			OldContainer.Visible = true
			OldContainer.Position = UDim2.fromOffset(0, 0)
			OldContainer.GroupTransparency = 0
			pcall(function()
				OldTab.ContainerXMotor:setGoal(Instant(0))
				OldTab.ContainerTransparencyMotor:setGoal(Instant(0))
			end)

			NewContainer.Visible = true
			NewContainer.Position = UDim2.fromOffset(Direction * SlideDistance, 0)
			NewContainer.GroupTransparency = 1
			pcall(function()
				NewTab.ContainerXMotor:setGoal(Instant(Direction * SlideDistance))
				NewTab.ContainerTransparencyMotor:setGoal(Instant(1))
			end)

			task.wait()

			pcall(function()
				OldTab.ContainerXMotor:setGoal(Spring(-Direction * SlideDistance, { frequency = 4, dampingRatio = 0.7 }))
				OldTab.ContainerTransparencyMotor:setGoal(Spring(1, { frequency = 4, dampingRatio = 0.7 }))
			end)

			pcall(function()
				NewTab.ContainerXMotor:setGoal(Spring(0, { frequency = 4, dampingRatio = 0.7 }))
				NewTab.ContainerTransparencyMotor:setGoal(Spring(0, { frequency = 4, dampingRatio = 0.7 }))
			end)

			TabModule.AnimationTask = task.spawn(function()
				task.wait(0.5)
				if TabModule.CurrentAnimationTab == Tab and TabModule.Tabs[PreviousTab] then
					local OldContainer = TabModule.Tabs[PreviousTab].ContainerAnim
					local OldTab = TabModule.Tabs[PreviousTab]
					if OldContainer and OldContainer.Parent then
						OldContainer.Visible = false
						OldContainer.Position = UDim2.fromOffset(0, 0)
						OldContainer.GroupTransparency = 0
					end
					if OldTab and OldTab.ContainerXMotor and OldTab.ContainerTransparencyMotor then
						pcall(function()
							OldTab.ContainerXMotor:setGoal(Instant(0))
							OldTab.ContainerTransparencyMotor:setGoal(Instant(0))
						end)
					end
					TabModule.AnimationTask = nil
				end
			end)
		else
			for idx, Container in next, TabModule.Containers do
				if Container then
					Container.Visible = (idx == Tab)
					Container.Position = UDim2.fromOffset(0, 0)
					Container.GroupTransparency = 0
					if TabModule.Tabs[idx] and TabModule.Tabs[idx].ContainerXMotor and TabModule.Tabs[idx].ContainerTransparencyMotor then
						pcall(function()
							TabModule.Tabs[idx].ContainerXMotor:setGoal(Instant(0))
							TabModule.Tabs[idx].ContainerTransparencyMotor:setGoal(Instant(0))
						end)
					end
				end
			end
		end
	end

	return TabModule
end)()
Components.Button = (function()
	local New = Creator.New

	local Spring = Flipper.Spring.new

	return function(Theme, Parent, DialogCheck)
		DialogCheck = DialogCheck or false
		local Button = {}

		Button.Title = New("TextLabel", {
			FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json"),
			TextColor3 = Color3.fromRGB(200, 200, 200),
			TextSize = 14,
			TextWrapped = true,
			TextXAlignment = Enum.TextXAlignment.Center,
			TextYAlignment = Enum.TextYAlignment.Center,
			BackgroundColor3 = Color3.fromRGB(255, 255, 255),
			AutomaticSize = Enum.AutomaticSize.Y,
			BackgroundTransparency = 1,
			Size = UDim2.fromScale(1, 1),
			ThemeTag = {
				TextColor3 = "Text",
			},
		})

		Button.HoverFrame = New("Frame", {
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			ThemeTag = {
				BackgroundColor3 = "Hover",
			},
		}, {
			New("UICorner", {
				CornerRadius = UDim.new(0, 4),
			}),
		})

		Button.Frame = New("TextButton", {
			Size = UDim2.new(0, 0, 0, 32),
			Parent = Parent,
			ThemeTag = {
				BackgroundColor3 = "DialogButton",
			},
		}, {
			New("UICorner", {
				CornerRadius = UDim.new(0, 4),
			}),
			New("UIStroke", {
				ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
				Transparency = 0.65,
				ThemeTag = {
					Color = "DialogButtonBorder",
				},
			}),
			Button.HoverFrame,
			Button.Title,
		})
		local Motor, SetTransparency = Creator.SpringMotor(1, Button.HoverFrame, "BackgroundTransparency", DialogCheck)
		Creator.AddSignal(Button.Frame.MouseEnter, function()
			SetTransparency(0.97)
		end)
		Creator.AddSignal(Button.Frame.MouseLeave, function()
			SetTransparency(1)
		end)
		Creator.AddSignal(Button.Frame.MouseButton1Down, function()
			SetTransparency(1)
		end)
		Creator.AddSignal(Button.Frame.MouseButton1Up, function()
			SetTransparency(0.97)
		end)

		return Button
	end
end)()
Components.Dialog = (function()
	local Spring = Flipper.Spring.new
	local Instant = Flipper.Instant.new
	local New = Creator.New

	local Dialog = {
		Window = nil,
	}

	function Dialog:Init(Window)
		Dialog.Window = Window
		return Dialog
	end

	function Dialog:Create()
		local NewDialog = {
			Buttons = 0,
		}

		NewDialog.TintFrame = New("TextButton", {
			Text = "",
			Size = UDim2.fromScale(1, 1),
			BackgroundColor3 = Color3.fromRGB(0, 0, 0),
			BackgroundTransparency = 1,
			Parent = Dialog.Window.Root,
		}, {
			New("UICorner", {
				CornerRadius = UDim.new(0, 8),
			}),
		})

		local TintMotor, TintTransparency = Creator.SpringMotor(1, NewDialog.TintFrame, "BackgroundTransparency", true)

		NewDialog.ButtonHolder = New("Frame", {
			Size = UDim2.new(1, -40, 1, -40),
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5),
			BackgroundTransparency = 1,
		}, {
			New("UIListLayout", {
				Padding = UDim.new(0, 10),
				FillDirection = Enum.FillDirection.Horizontal,
				HorizontalAlignment = Enum.HorizontalAlignment.Center,
				SortOrder = Enum.SortOrder.LayoutOrder,
			}),
		})

		NewDialog.ButtonHolderFrame = New("Frame", {
			Size = UDim2.new(1, 0, 0, 70),
			Position = UDim2.new(0, 0, 1, -70),
			ThemeTag = {
				BackgroundColor3 = "DialogHolder",
			},
		}, {
			New("Frame", {
				Size = UDim2.new(1, 0, 0, 1),
				ThemeTag = {
					BackgroundColor3 = "DialogHolderLine",
				},
			}),
			NewDialog.ButtonHolder,
		})

		NewDialog.Title = New("TextLabel", {
			FontFace = Font.new(
				"rbxasset://fonts/families/GothamSSm.json",
				Enum.FontWeight.SemiBold,
				Enum.FontStyle.Normal
			),
			Text = "Dialog",
			TextColor3 = Color3.fromRGB(240, 240, 240),
			TextSize = 22,
			TextXAlignment = Enum.TextXAlignment.Left,
			Size = UDim2.new(1, 0, 0, 22),
			Position = UDim2.fromOffset(20, 25),
			BackgroundColor3 = Color3.fromRGB(255, 255, 255),
			BackgroundTransparency = 1,
			ThemeTag = {
				TextColor3 = "Text",
			},
		})

		NewDialog.Scale = New("UIScale", {
			Scale = 1,
		})

		local ScaleMotor, Scale = Creator.SpringMotor(1.1, NewDialog.Scale, "Scale")

		NewDialog.Root = New("CanvasGroup", {
			Size = UDim2.fromOffset(300, 165),
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5),
			GroupTransparency = 1,
			Parent = NewDialog.TintFrame,
			ThemeTag = {
				BackgroundColor3 = "Dialog",
			},
		}, {
			New("UICorner", {
				CornerRadius = UDim.new(0, 8),
			}),
			New("UIStroke", {
				Transparency = 0.5,
				ThemeTag = {
					Color = "DialogBorder",
				},
			}),
			NewDialog.Scale,
			NewDialog.Title,
			NewDialog.ButtonHolderFrame,
		})

		local RootMotor, RootTransparency = Creator.SpringMotor(1, NewDialog.Root, "GroupTransparency")

		function NewDialog:Open()
			Library.DialogOpen = true
			NewDialog.Scale.Scale = 1.1
			TintTransparency(0.75)
			RootTransparency(0)
			Scale(1)
		end

		function NewDialog:Close()
			Library.DialogOpen = false
			TintTransparency(1)
			RootTransparency(1)
			Scale(1.1)
			NewDialog.Root.UIStroke:Destroy()
			task.wait(0.15)
			NewDialog.TintFrame:Destroy()
		end

		function NewDialog:Button(Title, Callback)
			NewDialog.Buttons = NewDialog.Buttons + 1
			Title = Title or "Button"
			local trTitle = (Library.Translate and Library:Translate(Title)) or Title
			Callback = Callback or function() end

			local Button = Components.Button("", NewDialog.ButtonHolder, true)
			Button.Title.Text = trTitle

			for _, Btn in next, NewDialog.ButtonHolder:GetChildren() do
				if Btn:IsA("TextButton") then
					Btn.Size =
						UDim2.new(1 / NewDialog.Buttons, -(((NewDialog.Buttons - 1) * 10) / NewDialog.Buttons), 0, 32)
				end
			end

			Creator.AddSignal(Button.Frame.MouseButton1Click, function()
				Library:SafeCallback(Callback)
				pcall(function()
					NewDialog:Close()
				end)
			end)

			return Button
		end

		return NewDialog
	end

	return Dialog
end)()
Components.Notification = (function()
	local Spring = Flipper.Spring.new
	local Instant = Flipper.Instant.new
	local New = Creator.New

	local Notification = {}

	function Notification:Init(GUI)
		Library.ActiveNotifications = Library.ActiveNotifications or {}

		Notification.UIScale = New("UIScale", {
			Scale = 1,
		})
		Library.NotificationUIScale = Notification.UIScale

		Notification.Holder = New("Frame", {
			Position = UDim2.new(1, -30, 1, -30),
			Size = UDim2.new(0, 310, 1, -30),
			AnchorPoint = Vector2.new(1, 1),
			BackgroundTransparency = 1,
			Parent = GUI,
		}, {
			Notification.UIScale,
			New("UIListLayout", {
				HorizontalAlignment = Enum.HorizontalAlignment.Center,
				SortOrder = Enum.SortOrder.LayoutOrder,
				VerticalAlignment = Enum.VerticalAlignment.Bottom,
				Padding = UDim.new(0, 20),
			}),
		})

		Library._syncNotificationScale = function(winScale, isCompact)
			if not Notification.Holder or not Notification.UIScale then return end
			local ns = math.clamp(winScale or 1, 0.72, 1)
			Notification.UIScale.Scale = ns
			local pad = isCompact and -12 or -30
			Notification.Holder.Position = UDim2.new(1, pad, 1, pad)
			Notification.Holder.Size = UDim2.new(0, 310, 1 / ns, pad)
		end
	end

	function Notification:New(Config)
		Config.Title = Config.Title or "Title"
		Config.Content = Config.Content or "Content"
		Config.SubContent = Config.SubContent or ""
		Config.Duration = Config.Duration or nil
		local NewNotification = {
			Closed = false,
		}

		NewNotification.AcrylicPaint = Acrylic.AcrylicPaint()

		NewNotification.Title = New("TextLabel", {
			Position = UDim2.new(0, 14, 0, 17),
			Text = Config.Title,
			RichText = true,
			TextColor3 = Color3.fromRGB(255, 255, 255),
			TextTransparency = 0,
			FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json"),
			TextSize = 13,
			TextXAlignment = "Left",
			TextYAlignment = "Center",
			Size = UDim2.new(1, -12, 0, 12),
			TextWrapped = true,
			BackgroundTransparency = 1,
			ThemeTag = {
				TextColor3 = "Text",
			},
		})

		NewNotification.ContentLabel = New("TextLabel", {
			FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json"),
			Text = Config.Content,
			TextColor3 = Color3.fromRGB(240, 240, 240),
			TextSize = 14,
			TextXAlignment = Enum.TextXAlignment.Left,
			AutomaticSize = Enum.AutomaticSize.Y,
			Size = UDim2.new(1, 0, 0, 14),
			BackgroundColor3 = Color3.fromRGB(255, 255, 255),
			BackgroundTransparency = 1,
			TextWrapped = true,
			ThemeTag = {
				TextColor3 = "Text",
			},
		})

		NewNotification.SubContentLabel = New("TextLabel", {
			FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json"),
			Text = Config.SubContent,
			TextColor3 = Color3.fromRGB(240, 240, 240),
			TextSize = 14,
			TextXAlignment = Enum.TextXAlignment.Left,
			AutomaticSize = Enum.AutomaticSize.Y,
			Size = UDim2.new(1, 0, 0, 14),
			BackgroundColor3 = Color3.fromRGB(255, 255, 255),
			BackgroundTransparency = 1,
			TextWrapped = true,
			ThemeTag = {
				TextColor3 = "SubText",
			},
		})

		NewNotification.LabelHolder = New("Frame", {
			AutomaticSize = Enum.AutomaticSize.Y,
			BackgroundColor3 = Color3.fromRGB(255, 255, 255),
			BackgroundTransparency = 1,
			Position = UDim2.fromOffset(14, 40),
			Size = UDim2.new(1, -28, 0, 0),
		}, {
			New("UIListLayout", {
				SortOrder = Enum.SortOrder.LayoutOrder,
				VerticalAlignment = Enum.VerticalAlignment.Center,
				Padding = UDim.new(0, 3),
			}),
			NewNotification.ContentLabel,
			NewNotification.SubContentLabel,
		})

		NewNotification.CloseButton = New("TextButton", {
			Text = "",
			Position = UDim2.new(1, -14, 0, 13),
			Size = UDim2.fromOffset(20, 20),
			AnchorPoint = Vector2.new(1, 0),
			BackgroundTransparency = 1,
		}, {
			New("ImageLabel", {
				Image = Components.Close,
				Size = UDim2.fromOffset(16, 16),
				Position = UDim2.fromScale(0.5, 0.5),
				AnchorPoint = Vector2.new(0.5, 0.5),
				BackgroundTransparency = 1,
				ThemeTag = {
					ImageColor3 = "Text",
				},
			}),
		})

		NewNotification.Root = New("Frame", {
			BackgroundTransparency = 1,
			Size = UDim2.new(1, 0, 1, 0),
			Position = UDim2.fromScale(1, 0),
		}, {
			NewNotification.AcrylicPaint.Frame,
			NewNotification.Title,
			NewNotification.CloseButton,
			NewNotification.LabelHolder,
		})

		if Config.Content == "" then
			NewNotification.ContentLabel.Visible = false
		end

		if Config.SubContent == "" then
			NewNotification.SubContentLabel.Visible = false
		end

		NewNotification.Holder = New("Frame", {
			BackgroundTransparency = 1,
			Size = UDim2.new(1, 0, 0, 200),
			Parent = Notification.Holder,
		}, {
			NewNotification.Root,
		})

		local RootMotor = Flipper.GroupMotor.new({
			Scale = 1,
			Offset = 60,
		})

		RootMotor:onStep(function(Values)
			NewNotification.Root.Position = UDim2.new(Values.Scale, Values.Offset, 0, 0)
		end)

		Creator.AddSignal(NewNotification.CloseButton.MouseButton1Click, function()
			NewNotification:Close()
		end)
		function NewNotification:ApplyTransparency()
			if Library.Theme == "Glass" and Library.UseAcrylic then
				local Value = Library.NotificationTransparency or 1

				local notifTransparency = 0.85 + (Value * 0.08)
				if Value > 1 then
					notifTransparency = 0.93 + ((Value - 1) * 0.04)
				end

				local notifBackgroundTransparency = 0.8 + (Value * 0.1)
				if Value > 1 then
					notifBackgroundTransparency = 0.9 + ((Value - 1) * 0.05)
				end

				if NewNotification.AcrylicPaint and NewNotification.AcrylicPaint.Model then
					NewNotification.AcrylicPaint.Model.Transparency = math.min(notifTransparency, 0.97)
				end
				if NewNotification.AcrylicPaint and NewNotification.AcrylicPaint.Frame and NewNotification.AcrylicPaint.Frame.Background then
					NewNotification.AcrylicPaint.Frame.Background.BackgroundTransparency = math.min(notifBackgroundTransparency, 0.95)
				end
			end
		end

		function NewNotification:Open()
			local ns = (Notification.UIScale and Notification.UIScale.Scale > 0.05) and Notification.UIScale.Scale or 1
			local ContentSize = math.ceil(NewNotification.LabelHolder.AbsoluteSize.Y / ns)
			NewNotification.Holder.Size = UDim2.new(1, 0, 0, 58 + ContentSize)

			RootMotor:setGoal({
				Scale = Spring(0, { frequency = 5 }),
				Offset = Spring(0, { frequency = 5 }),
			})

			task.defer(function()
				task.wait(0.1)
				NewNotification:ApplyTransparency()
			end)
		end

		function NewNotification:Close()
			if not NewNotification.Closed then
				NewNotification.Closed = true

				for i, notif in pairs(Library.ActiveNotifications or {}) do
					if notif == NewNotification then
						table.remove(Library.ActiveNotifications, i)
						break
					end
				end

				task.spawn(function()
					RootMotor:setGoal({
						Scale = Spring(1, { frequency = 5 }),
						Offset = Spring(60, { frequency = 5 }),
					})
					task.wait(0.4)
					if Library.UseAcrylic then
						NewNotification.AcrylicPaint.Model:Destroy()
					end
					NewNotification.Holder:Destroy()
				end)
			end
		end

		table.insert(Library.ActiveNotifications, NewNotification)

		NewNotification:Open()
		if Config.Duration then
			task.delay(Config.Duration, function()
				NewNotification:Close()
			end)
		end
		return NewNotification
	end

	return Notification
end)()
Components.Textbox = (function()
	local New = Creator.New

	return function(Parent, Acrylic)
		Acrylic = Acrylic or false
		local Textbox = {}

		Textbox.Input = New("TextBox", {
			FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json"),
			TextColor3 = Color3.fromRGB(200, 200, 200),
			TextSize = 14,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextYAlignment = Enum.TextYAlignment.Center,
			BackgroundColor3 = Color3.fromRGB(255, 255, 255),
			AutomaticSize = Enum.AutomaticSize.Y,
			BackgroundTransparency = 1,
			Size = UDim2.fromScale(1, 1),
			Position = UDim2.fromOffset(10, 0),
			ThemeTag = {
				TextColor3 = "Text",
				PlaceholderColor3 = "SubText",
			},
		})

		Textbox.Container = New("Frame", {
			BackgroundTransparency = 1,
			ClipsDescendants = true,
			Position = UDim2.new(0, 6, 0, 0),
			Size = UDim2.new(1, -12, 1, 0),
		}, {
			Textbox.Input,
		})

		Textbox.Indicator = New("Frame", {
			Size = UDim2.new(1, -4, 0, 1),
			Position = UDim2.new(0, 2, 1, 0),
			AnchorPoint = Vector2.new(0, 1),
			BackgroundTransparency = Acrylic and 0.5 or 0,
			ThemeTag = {
				BackgroundColor3 = Acrylic and "InputIndicator" or "DialogInputLine",
			},
		})

		Textbox.Frame = New("Frame", {
			Size = UDim2.new(0, 0, 0, 30),
			BackgroundTransparency = 0.08,
			Parent = Parent,
			ThemeTag = {
				BackgroundColor3 = Acrylic and "Input" or "DialogInput",
			},
		}, {
			New("UICorner", {
				CornerRadius = UDim.new(0, 5),
			}),
			New("UIStroke", {
				ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
				Transparency = Acrylic and 0.45 or 0.65,
				ThemeTag = {
					Color = Acrylic and "InElementBorder" or "DialogButtonBorder",
				},
			}),
			Textbox.Indicator,
			Textbox.Container,
		})

		local function Update()
			local PADDING = 2
			local scale = Library.GetUIScale and Library.GetUIScale() or 1
			local Reveal = Textbox.Container.AbsoluteSize.X / scale

			if not Textbox.Input:IsFocused() or Textbox.Input.TextBounds.X <= Reveal - 2 * PADDING then
				Textbox.Input.Position = UDim2.new(0, PADDING, 0, 0)
			else
				local Cursor = Textbox.Input.CursorPosition
				if Cursor ~= -1 then
					local subtext = string.sub(Textbox.Input.Text, 1, Cursor - 1)
					local width = TextService:GetTextSize(
						subtext,
						Textbox.Input.TextSize,
						Textbox.Input.Font,
						Vector2.new(math.huge, math.huge)
					).X

					local CurrentCursorPos = Textbox.Input.Position.X.Offset + width
					if CurrentCursorPos < PADDING then
						Textbox.Input.Position = UDim2.fromOffset(PADDING - width, 0)
					elseif CurrentCursorPos > Reveal - PADDING - 1 then
						Textbox.Input.Position = UDim2.fromOffset(Reveal - width - PADDING - 1, 0)
					end
				end
			end
		end

		task.spawn(Update)

		Creator.AddSignal(Textbox.Input:GetPropertyChangedSignal("Text"), Update)
		Creator.AddSignal(Textbox.Input:GetPropertyChangedSignal("CursorPosition"), Update)

		Creator.AddSignal(Textbox.Input.Focused, function()
			Update()
			Textbox.Indicator.Size = UDim2.new(1, -2, 0, 2)
			Textbox.Indicator.Position = UDim2.new(0, 1, 1, 0)
			Textbox.Indicator.BackgroundTransparency = 0
			Creator.OverrideTag(Textbox.Frame, { BackgroundColor3 = Acrylic and "InputFocused" or "DialogHolder" })
			Creator.OverrideTag(Textbox.Indicator, { BackgroundColor3 = "InputIndicatorFocus" })
		end)

		Creator.AddSignal(Textbox.Input.FocusLost, function()
			Update()
			Textbox.Indicator.Size = UDim2.new(1, -4, 0, 1)
			Textbox.Indicator.Position = UDim2.new(0, 2, 1, 0)
			Textbox.Indicator.BackgroundTransparency = 0.5
			Creator.OverrideTag(Textbox.Frame, { BackgroundColor3 = Acrylic and "Input" or "DialogInput" })
			Creator.OverrideTag(Textbox.Indicator, { BackgroundColor3 = Acrylic and "InputIndicator" or "DialogInputLine" })
		end)

		return Textbox
	end
end)()
Components.TitleBar = (function()
	local New = Creator.New
	local AddSignal = Creator.AddSignal

	local function parseColor(value)
		if typeof(value) == "Color3" then return value end
		if typeof(value) == "string" then
			local hex = value:gsub("#","")
			if #hex == 6 then
				local r = tonumber(hex:sub(1,2), 16) or 255
				local g = tonumber(hex:sub(3,4), 16) or 255
				local b = tonumber(hex:sub(5,6), 16) or 255
				return Color3.fromRGB(r,g,b)
			end
		end
		return Themes[Library.Theme].SubText or Color3.fromRGB(170,170,170)
	end

	return function(Config)
		local TitleBar = {}

		local function BarButton(Icon, Pos, Parent, Callback)
			local Button = {
				Callback = Callback or function() end,
			}

			Button.Frame = New("TextButton", {
				Size = UDim2.new(0, 34, 1, -8),
				AnchorPoint = Vector2.new(1, 0),
				BackgroundTransparency = 1,
				Parent = Parent,
				Position = Pos,
				Text = "",
				ThemeTag = {
					BackgroundColor3 = "Text",
				},
			}, {
				New("UICorner", {
					CornerRadius = UDim.new(0, 7),
				}),
				New("ImageLabel", {
					Image = Icon,
					Size = UDim2.fromOffset(16, 16),
					Position = UDim2.fromScale(0.5, 0.5),
					AnchorPoint = Vector2.new(0.5, 0.5),
					BackgroundTransparency = 1,
					Name = "Icon",
					ThemeTag = {
						ImageColor3 = "Text",
					},
				}),
			})

			local Motor, SetTransparency = Creator.SpringMotor(1, Button.Frame, "BackgroundTransparency")

			AddSignal(Button.Frame.MouseEnter, function()
				SetTransparency(0.94)
			end)
			AddSignal(Button.Frame.MouseLeave, function()
				SetTransparency(1, true)
			end)
			AddSignal(Button.Frame.MouseButton1Down, function()
				SetTransparency(0.96)
			end)
			AddSignal(Button.Frame.MouseButton1Up, function()
				SetTransparency(0.94)
			end)
			AddSignal(Button.Frame.MouseButton1Click, Button.Callback)

			Button.SetCallback = function(Func)
				Button.Callback = Func
			end

			return Button
		end

		TitleBar.Frame = New("Frame", {
			Size = UDim2.new(1, 0, 0, 42),
			BackgroundTransparency = 1,
			Parent = Config.Parent,
		}, {
			New("Frame", {
				Size = UDim2.new(1, -16, 1, 0),
				Position = UDim2.new(0, 12, 0, 0),
				BackgroundTransparency = 1,
			}, {
				New("UIListLayout", {
					Padding = UDim.new(0, 5),
					FillDirection = Enum.FillDirection.Horizontal,
					SortOrder = Enum.SortOrder.LayoutOrder,
					VerticalAlignment = Enum.VerticalAlignment.Center,
				}),

				Config.Icon and New("Frame", {
					Size = UDim2.fromOffset(24, 24),
					BackgroundColor3 = Color3.fromRGB(14, 16, 22),
					BackgroundTransparency = 0.08,
					LayoutOrder = 1,
				}, {
					New("UICorner", { CornerRadius = UDim.new(0, 6) }),
					New("UIStroke", {
						Thickness = 1,
						Transparency = 0.25,
						ThemeTag = { Color = "Accent" },
					}),
					New("ImageLabel", {
						Image = Config.Icon,
						Size = UDim2.fromOffset(20, 20),
						Position = UDim2.fromScale(0.5, 0.5),
						AnchorPoint = Vector2.new(0.5, 0.5),
						BackgroundTransparency = 1,
						ScaleType = Enum.ScaleType.Fit,
						ImageColor3 = Color3.fromRGB(255, 255, 255),
					}),
				}) or nil,

				New("TextLabel", {
					RichText = true,
					Text = Config.Title,
					FontFace = Font.new(
						"rbxasset://fonts/families/GothamSSm.json",
						Enum.FontWeight.SemiBold,
						Enum.FontStyle.Normal
					),
					TextSize = 13,
					TextXAlignment = "Left",
					TextYAlignment = "Center",
					Size = UDim2.fromScale(0, 1),
					AutomaticSize = Enum.AutomaticSize.X,
					BackgroundTransparency = 1,
					LayoutOrder = Config.Icon and 2 or 1,
					ThemeTag = {
						TextColor3 = "Text",
					},
				}),
				Config.SubTitle and (function()
					local rawSub = Config.SubTitle
					local subLbl = New("TextLabel", {
						RichText = true,
						Text = (Library.Translate and Library:Translate(rawSub)) or rawSub,
						TextTransparency = 0.05,
						FontFace = Font.new(
							"rbxasset://fonts/families/GothamSSm.json",
							Enum.FontWeight.Regular,
							Enum.FontStyle.Normal
						),
						TextSize = 11,
						TextXAlignment = "Left",
						TextYAlignment = "Center",
						Size = UDim2.fromScale(0, 1),
						AutomaticSize = Enum.AutomaticSize.X,
						BackgroundTransparency = 1,
						LayoutOrder = Config.Icon and 3 or 2,
						ThemeTag = {
							TextColor3 = "SubText",
						},
					})
					if Library.RegisterTranslatable then
						Library:RegisterTranslatable(subLbl, function()
							subLbl.Text = Library:Translate(rawSub)
						end)
					end
					return subLbl
				end)() or nil,

			}),
			New("Frame", {
				BackgroundTransparency = 0.5,
				Size = UDim2.new(1, 0, 0, 1),
				Position = UDim2.new(0, 0, 1, 0),
				ThemeTag = {
					BackgroundColor3 = "TitleBarLine",
				},
			}),
		})
		TitleBar.CloseButton = BarButton(Components.Assets.Close, UDim2.new(1, -4, 0, 4), TitleBar.Frame, function()
			Library.Window:Dialog({
				Title = (Library.Translate and Library:Translate("Close")) or "Close",
				Content = (Library.Translate and Library:Translate("Are you sure you want to unload the interface?")) or "Are you sure you want to unload the interface?",
				Buttons = {
					{
						Title = (Library.Translate and Library:Translate("Yes")) or "Yes",
						Callback = function()
							Library:Destroy()
						end,
					},
					{
						Title = (Library.Translate and Library:Translate("No")) or "No",
					},
				},
			})
		end)
		TitleBar.MaxButton = BarButton(Components.Assets.Max, UDim2.new(1, -40, 0, 4), TitleBar.Frame, function()
			Config.Window.Maximize(not Config.Window.Maximized)
		end)
		TitleBar.MinButton = BarButton(Components.Assets.Min, UDim2.new(1, -80, 0, 4), TitleBar.Frame, function()
			Library.Window:Minimize()
		end)

		return TitleBar
	end
end)()
Components.Window = (function()
	local Spring = Flipper.Spring.new
	local Instant = Flipper.Instant.new
	local New = Creator.New

	return function(Config)
		local reqSize = Config.Size or UDim2.fromOffset(650, 445)
		local reqW = reqSize.X.Offset
		local reqH = reqSize.Y.Offset
		local reqTabW = Config.TabWidth or 160
		local vpInit = Camera and Camera.ViewportSize or Vector2.new(1280, 720)

		local function parseScaleMode(mode)
			if mode == nil or mode == "Auto" then
				return nil
			end
			if type(mode) == "number" then
				return math.clamp(mode, 0.45, 1.25)
			end
			if type(mode) == "string" then
				local num = tonumber((string.gsub(mode, "%%", "")))
				if num then
					if num > 3 then num = num / 100 end
					return math.clamp(num, 0.45, 1.25)
				end
			end
			return nil
		end

		local function computeResponsive(vp)
			vp = vp or (Camera and Camera.ViewportSize) or Vector2.new(1280, 720)
			local isTouchOnly = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled
			local isCompact = Mobile or isTouchOnly or (vp.X > 0 and vp.X < 900) or (vp.Y > 0 and vp.Y < 540)
			local isPortrait = vp.Y > vp.X and vp.X > 0
			local targetW, targetH, targetTabW
			if isCompact then
				if isPortrait then
					targetW = math.clamp(reqW, 440, 520)
					targetH = math.clamp(reqH, 420, 520)
					targetTabW = math.min(reqTabW, 130)
				else
					targetW = math.clamp(reqW, 540, 650)
					targetH = math.clamp(reqH, 380, 440)
					targetTabW = math.min(reqTabW, 138)
				end
			else
				targetW = reqW
				targetH = reqH
				targetTabW = reqTabW
			end

			local padX = isCompact and 14 or 32
			local padY = isCompact and 20 or 44
			local availW = (vp.X > 0) and math.max(220, vp.X - padX) or targetW
			local availH = (vp.Y > 0) and math.max(180, vp.Y - padY) or targetH
			local fitScale = math.clamp(math.min(1, availW / targetW, availH / targetH), 0.45, 1.0)
			local forced = parseScaleMode(Library.ScaleMode)
			local finalScale = fitScale
			if forced then
				local maxAllowed = math.max(0.45, math.min(availW / targetW, availH / targetH))
				finalScale = math.min(forced, math.max(1, maxAllowed))
				if forced <= 1 then
					finalScale = math.min(forced, maxAllowed)
				end
			end
			return math.floor(targetW), math.floor(targetH), math.floor(targetTabW), finalScale, isCompact
		end

		local initW, initH, initTabW, initScale, initCompact = computeResponsive(vpInit)
		local Window = {
			Minimized = false,
			Maximized = false,
			Size = UDim2.fromOffset(initW, initH),
			CurrentPos = 0,
			TabWidth = initTabW,
			Position = UDim2.fromOffset(0, 0),
			DropdownsOutsideWindow = Config.DropdownsOutsideWindow == true,
			UIScale = New("UIScale", { Scale = initScale }),
			_reqSize = Vector2.new(reqW, reqH),
			_reqTabWidth = reqTabW,
			_isCompact = initCompact,
			_searchIndex = {},
			_tabsByIndex = {},
		}

		Library.Window = Window

		local Dragging, DragInput, MousePos, StartPos = false
		local Resizing, ResizePos = false
		local MinimizeNotif = false

		Window.AcrylicPaint = Acrylic.AcrylicPaint()

		local function CenterWindow()
			local vp = Camera.ViewportSize
			local s = (Window.UIScale and Window.UIScale.Scale > 0.05) and Window.UIScale.Scale or 1
			local visW = Window.Size.X.Offset * s
			local visH = Window.Size.Y.Offset * s
			local x = math.max(0, (vp.X - visW) / 2)
			local y = math.max(0, (vp.Y - visH) / 2)
			Window.Position = UDim2.fromOffset(math.floor(x), math.floor(y))
			if Window.Root then
				Window.Root.Position = Window.Position
			end
		end

		local Selector = New("Frame", {
			Size = UDim2.fromOffset(4, 0),
			BackgroundColor3 = Color3.fromRGB(255, 255, 255),
			Position = UDim2.fromOffset(0, (Window.TabHolderTop or 45) + 0),
			AnchorPoint = Vector2.new(0, 0.5),
			ZIndex = 15,
		}, {
			New("UICorner", {
				CornerRadius = UDim.new(0, 9),
			}),
			New("UIGradient", {
				Rotation = 90,
				Color = ColorSequence.new({
					ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 210, 31)),
					ColorSequenceKeypoint.new(1, Color3.fromRGB(249, 115, 22)),
				}),
			}),
		})

		local ResizeStartFrame = New("Frame", {
			Size = UDim2.fromOffset(20, 20),
			BackgroundTransparency = 1,
			Position = UDim2.new(1, -20, 1, -2),
		})

		local SearchElements = {}
		local AllElements = {}

		local function normalizeSearchText(text)
			if not text then return "" end
			text = tostring(text):gsub("^%s+", ""):gsub("%s+$", ""):gsub("%s+", " ")
			return string.lower(text)
		end

		local function checkSearchMatch(haystack, query)
			if query == "" then return true end
			local h = normalizeSearchText(haystack)
			if h == "" then return false end
			local q = normalizeSearchText(query)
			if q == "" then return true end
			for word in string.gmatch(q, "%S+") do
				if not string.find(h, word, 1, true) then
					return false
				end
			end
			return true
		end

		local function jumpToSearchEntry(entry)
			if not entry then return end
			if Window._searchInput then
				Window._searchInput.Text = ""
			end
			if entry.tabIndex and Window.SelectTab then
				Window:SelectTab(entry.tabIndex)
			end
			if entry.sectionObj and entry.sectionObj.SetCollapsed then
				entry.sectionObj:SetCollapsed(false)
			end
			task.spawn(function()
				task.wait(0.08)
				local tabObj = entry.tabIndex and Window._tabsByIndex[entry.tabIndex]
				local scroller = tabObj and tabObj.ContainerFrame
				if scroller and entry.frame and entry.frame.Parent then
					pcall(function()
						local scale = Library.GetUIScale and Library.GetUIScale() or 1
						local relY = (entry.frame.AbsolutePosition.Y - scroller.AbsolutePosition.Y) / scale + scroller.CanvasPosition.Y
						local targetY = math.max(0, relY - (scroller.AbsoluteSize.Y / scale) * 0.25)
						TweenService:Create(scroller, TweenInfo.new(0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
							CanvasPosition = Vector2.new(0, targetY),
						}):Play()
					end)
				end
				if entry.frame and entry.frame.Parent then
					local flash = New("UIStroke", {
						Thickness = 2,
						Color = Color3.fromRGB(250, 196, 36),
						Transparency = 0,
						ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
						Parent = entry.frame,
					})
					task.delay(1.1, function()
						pcall(function() flash:Destroy() end)
					end)
				end
			end)
		end

		local function UpdateElementVisibility(searchTerm)
			local q = normalizeSearchText(searchTerm or "")
			local overlay = Window.SearchOverlay
			local resultsScroll = Window.SearchResultsScroll
			local headerLabel = Window.SearchResultsHeader
			if Window._searchClearBtn then
				Window._searchClearBtn.Visible = (q ~= "")
			end

			if q == "" then
				if overlay then overlay.Visible = false end
				for _, tabObj in pairs(Window._tabsByIndex) do
					if tabObj and tabObj.UpdateBadge then
						tabObj:UpdateBadge()
					end
				end
				return
			end

			if overlay then overlay.Visible = true end
			if not resultsScroll then return end

			for _, ch in ipairs(resultsScroll:GetChildren()) do
				if not ch:IsA("UIListLayout") then
					ch:Destroy()
				end
			end

			local tabMatchCounts = {}
			local matchedEntries = {}
			for _, entry in ipairs(Window._searchIndex) do
				if entry.type ~= "Section" and entry.frame and entry.frame.Parent then
					local meta = AllElements[entry.frame]
					local rawTitle = (meta and meta.title) or entry.title or ""
					local trTitle = (meta and meta.translatedTitle) or (Library.Translate and Library:Translate(rawTitle)) or rawTitle
					local rawDesc = (meta and meta.description) or entry.description or ""
					local trDesc = (meta and meta.translatedDescription) or (Library.Translate and Library:Translate(rawDesc)) or rawDesc
					local secTitle = entry.sectionTitle or ""
					local trSecTitle = (Library.Translate and Library:Translate(secTitle)) or secTitle
					local tabTitle = entry.tabName or ""
					local trTabTitle = (Library.Translate and Library:Translate(tabTitle)) or tabTitle
					local combined = rawTitle .. " " .. trTitle .. " " .. rawDesc .. " " .. trDesc .. " " .. secTitle .. " " .. trSecTitle .. " " .. tabTitle .. " " .. trTabTitle
					if checkSearchMatch(combined, q) then
						table.insert(matchedEntries, {
							entry = entry,
							title = trTitle,
							desc = trDesc,
							sectionTitle = trSecTitle,
							tabName = trTabTitle,
						})
						if entry.tabIndex then
							tabMatchCounts[entry.tabIndex] = (tabMatchCounts[entry.tabIndex] or 0) + 1
						end
					end
				end
			end

			for idx, tabObj in pairs(Window._tabsByIndex) do
				if tabObj and tabObj.UpdateBadge then
					local mc = tabMatchCounts[idx] or 0
					if mc > 0 then
						tabObj:UpdateBadge(mc, Color3.fromRGB(249, 115, 22))
					elseif tabObj.Badge then
						tabObj.Badge.Visible = false
					end
				end
			end

			if headerLabel then
				local srPrefix = (Library.Translate and Library:Translate("Search Results (")) or "Search Results ("
				headerLabel.Text = srPrefix .. tostring(#matchedEntries) .. ")"
			end

			local maxShow = math.min(#matchedEntries, 60)
			for i = 1, maxShow do
				local item = matchedEntries[i]
				local e = item.entry
				local badgeLabel = (item.sectionTitle ~= "" and (tostring(item.tabName) .. " > " .. tostring(item.sectionTitle))) or tostring(item.tabName or "Tab")
				local row = New("TextButton", {
					Size = UDim2.new(1, -6, 0, item.desc ~= "" and 48 or 34),
					BackgroundTransparency = 0.14,
					LayoutOrder = i,
					Text = "",
					AutoButtonColor = false,
					Parent = resultsScroll,
					ThemeTag = { BackgroundColor3 = "Element" },
				}, {
					New("UICorner", { CornerRadius = UDim.new(0, 6) }),
					New("UIStroke", { Thickness = 1, Transparency = 0.5, ThemeTag = { Color = "ElementBorder" } }),
					New("TextLabel", {
						Text = item.title,
						FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal),
						TextSize = 13,
						TextXAlignment = Enum.TextXAlignment.Left,
						TextTruncate = Enum.TextTruncate.AtEnd,
						Position = UDim2.fromOffset(10, 6),
						Size = UDim2.new(1, -138, 0, 16),
						BackgroundTransparency = 1,
						ThemeTag = { TextColor3 = "Text" },
					}),
					New("TextLabel", {
						Text = badgeLabel,
						FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal),
						TextSize = 10,
						TextColor3 = Color3.fromRGB(15, 17, 24),
						BackgroundColor3 = Color3.fromRGB(250, 196, 36),
						BackgroundTransparency = 0.08,
						Position = UDim2.new(1, -8, 0, 6),
						AnchorPoint = Vector2.new(1, 0),
						Size = UDim2.fromOffset(118, 16),
						TextTruncate = Enum.TextTruncate.AtEnd,
					}, {
						New("UICorner", { CornerRadius = UDim.new(1, 0) }),
					}),
					item.desc ~= "" and New("TextLabel", {
						Text = item.desc,
						FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal),
						TextSize = 11,
						TextXAlignment = Enum.TextXAlignment.Left,
						TextTruncate = Enum.TextTruncate.AtEnd,
						Position = UDim2.fromOffset(10, 24),
						Size = UDim2.new(1, -20, 0, 16),
						BackgroundTransparency = 1,
						ThemeTag = { TextColor3 = "SubText" },
					}) or nil,
				})
				Creator.AddSignal(row.MouseButton1Click, function()
					jumpToSearchEntry(e)
				end)
			end
		end

		local function RegisterElement(elementFrame, title, elementType, description, contextMeta)
			if elementFrame then
				local sectionFrame = nil
				local parent = elementFrame.Parent
				while parent do
					if parent:FindFirstChild("Container") then
						local sectionContainer = parent:FindFirstChild("Container")
						if sectionContainer and elementFrame.Parent == sectionContainer then
							sectionFrame = parent
							break
						end
					end
					parent = parent.Parent
				end

				AllElements[elementFrame] = {
					title = tostring(title or ""),
					type = elementType or "Element",
					description = tostring(description or ""),
					section = sectionFrame,
				}

				if elementType ~= "Section" then
					local meta = type(contextMeta) == "table" and contextMeta or {}
					table.insert(Window._searchIndex, {
						frame = elementFrame,
						title = tostring(title or ""),
						description = tostring(description or ""),
						type = elementType or "Element",
						tabIndex = meta.tabIndex,
						tabName = meta.tabName or "",
						sectionObj = meta.sectionObj,
						sectionTitle = meta.sectionTitle or "",
					})
				end
			end
		end

		Window.ShowSearch = (Config.Search == nil) and true or (Config.Search and true or false)

		local ImageAsset = Config.Image
		local hasImage = ImageAsset and type(ImageAsset) == "string" and ImageAsset ~= ""
		local imageSize = Window.TabWidth - 24
		local topOffset = 0

		local ImageFrame = hasImage and New("ImageLabel", {
			Size = UDim2.new(0, imageSize, 0, imageSize),
			Position = UDim2.new(0.5, 0, 0, topOffset),
			AnchorPoint = Vector2.new(0.5, 0),
			BackgroundTransparency = 1,
			Image = ImageAsset,
			ZIndex = 5,
			Visible = true,
		}, {
			New("UICorner", {
				CornerRadius = UDim.new(0, 6),
			}),
		}) or nil

		Window.HasImage = hasImage
		Window.ImageFrame = ImageFrame
		Window.ImageSize = imageSize
		Window.TopOffset = topOffset

		local searchOffset = hasImage and (imageSize + 10 + topOffset) or topOffset
		local searchHeight = 28

		local tabHolderTop
		if hasImage then
			if Window.ShowSearch then
				tabHolderTop = imageSize + 10 + topOffset + searchHeight + 6
			else
				tabHolderTop = imageSize + 10 + topOffset
			end
		else
			if Window.ShowSearch then
				tabHolderTop = topOffset + searchHeight + 6
			else
				tabHolderTop = 45
			end
		end
		Window.TabHolderTop = tabHolderTop

		Window.TabHolder = New("ScrollingFrame", {
			Size = UDim2.new(1, 0, 1, -(tabHolderTop + 6)),
			Position = UDim2.new(0, 0, 0, tabHolderTop),
			BackgroundTransparency = 1,
			ScrollBarImageTransparency = 1,
			ScrollBarThickness = 0,
			BorderSizePixel = 0,
			CanvasSize = UDim2.fromScale(0, 0),
			ScrollingDirection = Enum.ScrollingDirection.Y,
		}, {
			New("UIListLayout", {
				Padding = UDim.new(0, 4),
			}),
		})

		local SearchFrame = New("Frame", {
			Size = UDim2.new(1, 0, 0, 28),
			Position = UDim2.new(0, 0, 0, searchOffset),
			BackgroundTransparency = 0.7,
			ZIndex = 10,
			Visible = Window.ShowSearch,
			BackgroundColor3 = Color3.fromRGB(20, 20, 20),
			ThemeTag = {
				BackgroundColor3 = "Element",
			},
		}, {
			New("UICorner", {
				CornerRadius = UDim.new(0, 4),
			}),
		})

		local SearchInput = New("TextBox", {
			FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json"),
			TextColor3 = Color3.fromRGB(200, 200, 200),
			TextSize = 13,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextYAlignment = Enum.TextYAlignment.Center,
			BackgroundTransparency = 1,
			Size = UDim2.new(1, -36, 1, 0),
			Position = UDim2.new(0, 8, 0, 0),
			PlaceholderText = (Library.Translate and Library:Translate("Search...")) or "Search...",
			PlaceholderColor3 = Color3.fromRGB(120, 120, 120),
			ClearTextOnFocus = false,
			Text = "",
			Parent = SearchFrame,
			ThemeTag = {
				TextColor3 = "Text",
				PlaceholderColor3 = "SubText",
			},
		})

		local SearchIcon = New("ImageLabel", {
			Size = UDim2.fromOffset(16, 16),
			Position = UDim2.new(1, -13, 0.5, 0),
			AnchorPoint = Vector2.new(0.5, 0.5),
			BackgroundTransparency = 1,
			Image = "rbxassetid://10734943674",
			Parent = SearchFrame,
			ImageTransparency = 0.3,
			ThemeTag = {
				ImageColor3 = "SubText",
			},
		})

		local SearchClearBtn = New("TextButton", {
			Size = UDim2.fromOffset(18, 18),
			Position = UDim2.new(1, -24, 0.5, 0),
			AnchorPoint = Vector2.new(0.5, 0.5),
			BackgroundTransparency = 1,
			Text = "x",
			FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal),
			TextSize = 12,
			Visible = false,
			ZIndex = 12,
			Parent = SearchFrame,
			ThemeTag = { TextColor3 = "SubText" },
		})
		Creator.AddSignal(SearchClearBtn.MouseButton1Click, function()
			SearchInput.Text = ""
		end)
		Window._searchInput = SearchInput
		if Library.RegisterTranslatable then
			Library:RegisterTranslatable(SearchInput, function()
				SearchInput.PlaceholderText = Library:Translate("Search...")
			end)
		end
		Window._searchClearBtn = SearchClearBtn

		local SearchTextbox = {
			Input = SearchInput,
			Frame = SearchFrame,
		}

		Creator.AddSignal(SearchTextbox.Input:GetPropertyChangedSignal("Text"), function()
			local searchText = SearchTextbox.Input.Text or ""
			UpdateElementVisibility(searchText)
		end)

		Creator.AddSignal(SearchTextbox.Input.FocusLost, function(enterPressed)
		end)

		Creator.AddSignal(UserInputService.InputBegan, function(input, gameProcessed)
			if gameProcessed then return end
			if input.KeyCode == Enum.KeyCode.Escape and SearchTextbox.Input:IsFocused() then
				SearchTextbox.Input.Text = ""
				SearchTextbox.Input:ReleaseFocus()
			end
		end)

		Window.SearchElements = SearchElements
		Window.AllElements = AllElements
		Window.RegisterElement = RegisterElement
		Window.UpdateElementVisibility = UpdateElementVisibility

		local imageSize = Window.TabWidth - 24
		local topOffset = Window.TopOffset or 25
		local imageOffset = hasImage and (imageSize + 10 + topOffset) or topOffset
		local searchHeight = 28
		local totalOffset = (Window.ShowSearch and searchHeight or 0) + imageOffset

		local TabFrame = New("Frame", {
			Size = UDim2.new(0, Window.TabWidth, 1, Window.ShowSearch and -63 or -31),
			Position = UDim2.new(0, 12, 0, Window.ShowSearch and 54 or 19),
			BackgroundTransparency = 1,
			ClipsDescendants = true,
		}, {
			ImageFrame,
			SearchFrame,
			Window.TabHolder,
			Selector,
		})

		Window.TabFrame = TabFrame

		Window._currentTabName = "Tab"
		Window.TabDisplay = New("TextLabel", {
			RichText = true,
			Text = (Library.Translate and Library:Translate("Tab")) or "Tab",
			TextTransparency = 0,
			FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal),
			TextSize = 24,
			TextXAlignment = "Left",
			TextYAlignment = "Center",
			Size = UDim2.new(1, -(Window.TabWidth + 36), 0, 28),
			Position = UDim2.fromOffset(Window.TabWidth + 26, 50),
			BackgroundTransparency = 1,
			ThemeTag = {
				TextColor3 = "Text",
			},
		})
		if Library.RegisterTranslatable then
			Library:RegisterTranslatable(Window.TabDisplay, function()
				Window.TabDisplay.Text = Library:Translate(Window._currentTabName or "Tab")
			end)
		end

		Window.ContainerHolder = New("Frame", {
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			ClipsDescendants = true,
		})

		Window.ContainerAnim = New("CanvasGroup", {
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
		})

		local SearchResultsLayout = New("UIListLayout", {
			Padding = UDim.new(0, 5),
			SortOrder = Enum.SortOrder.LayoutOrder,
		})

		local SearchResultsScroll = New("ScrollingFrame", {
			Size = UDim2.new(1, 0, 1, -26),
			Position = UDim2.fromOffset(0, 26),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			ScrollBarThickness = 3,
			ScrollBarImageTransparency = 0.6,
			CanvasSize = UDim2.fromScale(0, 0),
			AutomaticCanvasSize = Enum.AutomaticSize.Y,
			ScrollingDirection = Enum.ScrollingDirection.Y,
		}, {
			SearchResultsLayout,
		})

		local SearchResultsHeader = New("TextLabel", {
			Text = "Search Results (0)",
			Size = UDim2.new(1, 0, 0, 22),
			Position = UDim2.fromOffset(2, 0),
			BackgroundTransparency = 1,
			FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal),
			TextSize = 13,
			TextXAlignment = Enum.TextXAlignment.Left,
			ThemeTag = { TextColor3 = "Accent" },
		})

		local SearchOverlay = New("Frame", {
			Name = "GlobalSearchOverlay",
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 0.03,
			Visible = false,
			ZIndex = 20,
			ThemeTag = { BackgroundColor3 = "AcrylicMain" },
		}, {
			SearchResultsHeader,
			SearchResultsScroll,
		})

		Window.SearchOverlay = SearchOverlay
		Window.SearchResultsScroll = SearchResultsScroll
		Window.SearchResultsHeader = SearchResultsHeader

		Window.ContainerCanvas = New("Frame", {
			Size = UDim2.new(1, -Window.TabWidth - 34, 1, -94),
			Position = UDim2.fromOffset(Window.TabWidth + 24, 84),
			BackgroundTransparency = 1,
			ClipsDescendants = true,
		}, {
			Window.ContainerAnim,
			Window.ContainerHolder,
			SearchOverlay,
		})

		local backgroundTransparency = Config.BackgroundTransparency
		if backgroundTransparency == nil then
			backgroundTransparency = 0.5
		end
		Window.BackgroundTransparency = backgroundTransparency

		local backgroundImageTransparency = Config.BackgroundImageTransparency
		if backgroundImageTransparency == nil then
			backgroundImageTransparency = backgroundTransparency
		end
		Window.BackgroundImageTransparency = backgroundImageTransparency

		local rootChildren = {}
		
		if type(Config.BackgroundImage) == "string" and Config.BackgroundImage ~= "" then
			local BackgroundImageFrame = New("ImageLabel", {
				Name = "BackgroundImage",
				Size = UDim2.fromScale(1, 1),
				Position = UDim2.fromOffset(0, 0),
				BackgroundTransparency = 1,
				Image = Config.BackgroundImage,
				ImageTransparency = math.max(0, math.min(1, backgroundImageTransparency)),
				ZIndex = 0,
				ScaleType = Enum.ScaleType.Stretch,
			}, {
				New("UICorner", {
					CornerRadius = UDim.new(0, 8),
				}),
			})
			Window.BackgroundImage = BackgroundImageFrame
			table.insert(rootChildren, BackgroundImageFrame)
			
			if Window.AcrylicPaint and Window.AcrylicPaint.Frame then
				if backgroundImageTransparency <= 0.1 then
					Window.AcrylicPaint.Frame.BackgroundTransparency = 1
					if Window.AcrylicPaint.Model then
						Window.AcrylicPaint.Model.Transparency = 1
					end
					local function makeTransparent(obj)
						if obj:IsA("Frame") then
							obj.BackgroundTransparency = 1
						elseif obj:IsA("ImageLabel") then
							obj.ImageTransparency = 1
						end
						for _, child in ipairs(obj:GetChildren()) do
							if not child:IsA("UICorner") and not child:IsA("UIGradient") and not child:IsA("UIStroke") and not child:IsA("UIListLayout") and not child:IsA("UIPadding") then
								makeTransparent(child)
							end
						end
					end
					makeTransparent(Window.AcrylicPaint.Frame)
				elseif backgroundImageTransparency < 0.3 then
					Window.AcrylicPaint.Frame.BackgroundTransparency = 0.99
					if Window.AcrylicPaint.Model then
						Window.AcrylicPaint.Model.Transparency = 0.99
					end
				else
					Window.AcrylicPaint.Frame.BackgroundTransparency = 0.98
					if Window.AcrylicPaint.Model then
						Window.AcrylicPaint.Model.Transparency = 0.98
					end
				end
			end
		end
		
		local SidebarBackdrop = New("Frame", {
			Name = "SidebarBackdrop",
			Size = UDim2.new(0, Window.TabWidth + 20, 1, -44),
			Position = UDim2.fromOffset(1, 43),
			BackgroundColor3 = Color3.fromRGB(11, 13, 19),
			BackgroundTransparency = 0.25,
			BorderSizePixel = 0,
			ZIndex = 1,
			ThemeTag = { BackgroundColor3 = "SidebarBg" },
		}, {
			New("UICorner", { CornerRadius = UDim.new(0, 8) }),
			New("Frame", {
				Size = UDim2.new(0, 1, 1, 0),
				Position = UDim2.new(1, 0, 0, 0),
				BackgroundTransparency = 0.45,
				BorderSizePixel = 0,
				ThemeTag = { BackgroundColor3 = "TitleBarLine" },
			}),
		})

		local TopAccentBar = New("Frame", {
			Name = "TopAccentBar",
			Size = UDim2.new(1, -20, 0, 2),
			Position = UDim2.fromOffset(10, 0),
			BorderSizePixel = 0,
			ZIndex = 30,
		}, {
			New("UICorner", { CornerRadius = UDim.new(1, 0) }),
			New("UIGradient", {
				Color = ColorSequence.new({
					ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 210, 31)),
					ColorSequenceKeypoint.new(0.55, Color3.fromRGB(245, 158, 11)),
					ColorSequenceKeypoint.new(1, Color3.fromRGB(234, 88, 12)),
				}),
			}),
		})

		table.insert(rootChildren, Window.UIScale)
		table.insert(rootChildren, Window.AcrylicPaint.Frame)
		table.insert(rootChildren, SidebarBackdrop)
		table.insert(rootChildren, TopAccentBar)
		table.insert(rootChildren, Window.TabDisplay)
		table.insert(rootChildren, Window.ContainerCanvas)
		table.insert(rootChildren, TabFrame)
		table.insert(rootChildren, ResizeStartFrame)

		Window.Root = New("Frame", {
			BackgroundTransparency = 1,
			Size = Window.Size,
			Position = Window.Position,
			Parent = Config.Parent,
		}, rootChildren)

		CenterWindow()
		if Library._syncNotificationScale then
			Library._syncNotificationScale(initScale, initCompact)
		end


		Window.TitleBar = Components.TitleBar({
			Title = Config.Title,
			SubTitle = Config.SubTitle,
			Icon = Config.Icon,
			Parent = Window.Root,
			Window = Window,
			UserInfoTitle = Config.UserInfoTitle,
			UserInfo = Config.UserInfo,
			UserInfoSubtitle = Config.UserInfoSubtitle,
			UserInfoSubtitleColor = Config.UserInfoSubtitleColor,
		})

		if Config.UserInfo then
			local function parseColor(value)
				if typeof(value) == "Color3" then return value end
				return Themes[Library.Theme].SubText or Color3.fromRGB(170,170,170)
			end

			local userInfoHeight = 56
			Window.UserInfoHeight = userInfoHeight
			Window.UserInfoTop = Config.UserInfoTop
			local UserInfoSection = New("Frame", {
				Name = "UserInfoSection",
				BackgroundTransparency = 1,
				Size = UDim2.new(1, 0, 0, userInfoHeight),
				Position = Config.UserInfoTop and UDim2.fromOffset(0, 0) or UDim2.new(0, 0, 1, -(userInfoHeight + 2)),
				ZIndex = 15,
				Parent = TabFrame,
			})

			New("Frame", {
				Name = "UserInfoSeparator",
				BackgroundTransparency = 0.5,
				Size = UDim2.new(1, 0, 0, 1),
				Position = Config.UserInfoTop and UDim2.fromOffset(0, userInfoHeight + 4) or UDim2.new(0, 0, 1, -(userInfoHeight + 4)),
				ZIndex = 15,
				Parent = TabFrame,
				ThemeTag = {
					BackgroundColor3 = "TitleBarLine",
				},
			})

			local avatarSize = 28
			local Avatar = New("ImageLabel", {
				Name = "Avatar",
				BackgroundTransparency = 1,
				Size = UDim2.fromOffset(avatarSize, avatarSize),
				Position = UDim2.new(0, 0, 0.5, 0),
				AnchorPoint = Vector2.new(0, 0.5),
				Image = "rbxassetid://0",
				Parent = UserInfoSection,
			}, {
				New("UICorner", { CornerRadius = UDim.new(1, 0) }),
				New("UIStroke", { Transparency = 0.7, Thickness = 1, ThemeTag = { Color = "ElementBorder" } }),
			})

			pcall(function()
				local Players = game:GetService("Players")
				local content, isReady = Players:GetUserThumbnailAsync(Players.LocalPlayer.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size100x100)
				if isReady and content then
					Avatar.Image = content
				end
			end)

			local titleText = tostring((Config.UserInfoTitle ~= nil and Config.UserInfoTitle) or (LocalPlayer.Name or "User"))
			local subtitleText = (Config.UserInfoSubtitle ~= nil) and tostring(Config.UserInfoSubtitle) or ""

			New("TextLabel", {
				Name = "UserName",
				BackgroundTransparency = 1,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextYAlignment = Enum.TextYAlignment.Bottom,
				FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Medium, Enum.FontStyle.Normal),
				TextSize = 13,
				Text = titleText,
				Size = UDim2.new(1, -avatarSize - 12, 0.5, 0),
				Position = UDim2.new(0, avatarSize + 12, 0, -2),
				Parent = UserInfoSection,
				ThemeTag = { TextColor3 = "Text" },
			})

			New("TextLabel", {
				Name = "UserSubtitle",
				BackgroundTransparency = 1,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextYAlignment = Enum.TextYAlignment.Top,
				FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal),
				TextSize = 12,
				TextTransparency = 0.2,
				Text = subtitleText,
				TextColor3 = parseColor(Config.UserInfoSubtitleColor),
				Size = UDim2.new(1, -avatarSize - 12, 0.5, 0),
				Position = UDim2.new(0, avatarSize + 12, 0.5, 2),
				Parent = UserInfoSection,
			})

			if Config.UserInfoTop then
				local topOffset = Window.TopOffset or 0
				local imageOffset = hasImage and (imageSize + 10 + topOffset) or topOffset
				TabFrame.Position = UDim2.new(0, 12, 0, 39)
				TabFrame.Size = UDim2.new(0, Window.TabWidth, 1, -(31 + imageOffset + userInfoHeight))
				local searchOffset = hasImage and (imageSize + 10 + topOffset) or topOffset
				SearchFrame.Position = UDim2.new(0, 0, 0, userInfoHeight + 6 + searchOffset)
				if ImageFrame then
					ImageFrame.Position = UDim2.new(0.5, 0, 0, userInfoHeight + topOffset)
				end
				local newTabHolderTop = userInfoHeight + 6 + (hasImage and (imageSize + 10 + topOffset) or topOffset) + (Window.ShowSearch and (searchHeight + 6) or 0)
				Window.TabHolderTop = newTabHolderTop
				Window.TabHolder.Position = UDim2.new(0, 0, 0, newTabHolderTop)
				Window.TabHolder.Size = UDim2.new(1, 0, 1, -(newTabHolderTop + 6 + userInfoHeight))
				if Window.UpdateTabHolderLayout then
					Window:UpdateTabHolderLayout(newTabHolderTop)
				end
			else
				Window.TabHolder.Size = UDim2.new(1, 0, 1, -(tabHolderTop + 6 + userInfoHeight))
				if Window.UpdateTabHolderLayout then
					Window:UpdateTabHolderLayout(tabHolderTop)
				end
			end
		end

		if Library.UseAcrylic then
			Window.AcrylicPaint.AddParent(Window.Root)
		end

		local SizeMotor = Flipper.GroupMotor.new({
			X = Window.Size.X.Offset,
			Y = Window.Size.Y.Offset,
		})

		local PosMotor = Flipper.GroupMotor.new({
			X = Window.Position.X.Offset,
			Y = Window.Position.Y.Offset,
		})

		_G.CDDrag = 0
		Window.SelectorPosMotor = Flipper.SingleMotor.new(17)
		Window.SelectorSizeMotor = Flipper.SingleMotor.new(0)
		Window.ContainerBackMotor = Flipper.SingleMotor.new(0)
		Window.ContainerPosMotor = Flipper.SingleMotor.new(94)
		Window.ContainerXMotor = Flipper.SingleMotor.new(0)

		SizeMotor:onStep(function(values)
			task.wait(_G.CDDrag / 10)
			Window.Root.Size = UDim2.new(0, values.X, 0, values.Y)
			task.spawn(function()
				task.wait(0.01)
				if Window.UpdateTabHolderLayout then
					Window:UpdateTabHolderLayout()
				end
			end)
		end)

		PosMotor:onStep(function(values)
			task.wait(_G.CDDrag / 10)
			Window.Root.Position = UDim2.new(0, values.X, 0, values.Y)
		end)

		local function applyTabWidth(newTabW)
			if not newTabW or Window.TabWidth == newTabW then return end
			Window.TabWidth = newTabW
			TabFrame.Size = UDim2.new(0, Window.TabWidth, 1, Window.ShowSearch and -63 or -31)
			SidebarBackdrop.Size = UDim2.new(0, Window.TabWidth + 20, 1, -44)
			Window.TabDisplay.Size = UDim2.new(1, -(Window.TabWidth + 36), 0, 28)
			Window.TabDisplay.Position = UDim2.fromOffset(Window.TabWidth + 26, 50)
			Window.ContainerCanvas.Size = UDim2.new(1, -Window.TabWidth - 34, 1, -94)
			Window.ContainerCanvas.Position = UDim2.fromOffset(Window.TabWidth + 24, 84)
			if Window.UpdateTabHolderLayout then
				Window:UpdateTabHolderLayout()
			end
		end

		function Window.ApplyResponsiveScale(recenter)
			local vp = Camera and Camera.ViewportSize or Vector2.new(1280, 720)
			local targetW, targetH, targetTabW, finalScale, isCompact = computeResponsive(vp)
			Window._isCompact = isCompact
			Window.UIScale.Scale = finalScale

			if Library._syncNotificationScale then
				Library._syncNotificationScale(finalScale, isCompact)
			end
			for _, openFrame in next, Library.OpenFrames do
				if openFrame and openFrame.Parent then
					local dScale = openFrame:FindFirstChild("DropdownUIScale")
					if dScale then dScale.Scale = finalScale end
				end
			end

			applyTabWidth(targetTabW)
			if Window.Maximized then
				local maxW = math.floor(vp.X / finalScale)
				local maxH = math.floor(vp.Y / finalScale)
				Window.Size = UDim2.fromOffset(maxW, maxH)
				SizeMotor:setGoal({
					X = Instant(maxW),
					Y = Instant(maxH),
				})
				Window.Root.Size = Window.Size
			else
				Window.Size = UDim2.fromOffset(targetW, targetH)
				SizeMotor:setGoal({
					X = Instant(targetW),
					Y = Instant(targetH),
				})
				Window.Root.Size = Window.Size
				if recenter ~= false then
					CenterWindow()
					PosMotor:setGoal({
						X = Instant(Window.Position.X.Offset),
						Y = Instant(Window.Position.Y.Offset),
					})
				end
			end
		end

		Creator.AddSignal(Camera:GetPropertyChangedSignal("ViewportSize"), function()
			Window.ApplyResponsiveScale(true)
		end)

		local LastValue = 0
		local LastTime = 0
		Window.SelectorPosMotor:onStep(function(Value)
			local base = Window.TabHolderTop or 45
			local verticalInset = 16
			local selectorY = base + Value + verticalInset

			local searchOffset = Window.HasImage and (Window.ImageSize + Window.TopOffset + 10) or Window.TopOffset
			local searchTop = searchOffset
			local searchBottom = searchTop + 28

			if Window.HasImage and Window.ImageSize then
				local imageBottom = Window.ImageSize + Window.TopOffset + 10
				if selectorY < imageBottom then
					Selector.Visible = false
					return
				end
			end

			if Window.ShowSearch then
				if selectorY >= searchTop and selectorY <= searchBottom then
					Selector.Visible = false
					return
				end
			end

			if Window.UserInfoHeight then
				local tabFrameSize = Window.TabFrame and Window.TabFrame.Size.Y.Offset or 0
				local userInfoTop = Window.UserInfoTop and 0 or (tabFrameSize - Window.UserInfoHeight - 2)
				local userInfoBottom = userInfoTop + Window.UserInfoHeight
				
				if selectorY >= userInfoTop and selectorY <= userInfoBottom then
					Selector.Visible = false
					return
				end
			end

			Selector.Visible = true
			Selector.Position = UDim2.new(0, 0, 0, selectorY)
			local Now = tick()
			local DeltaTime = Now - LastTime

			if LastValue ~= nil then
				Window.SelectorSizeMotor:setGoal(Spring((math.abs(Value - LastValue) / (DeltaTime * 60)) + 16))
				LastValue = Value
			end
			LastTime = Now
		end)

		Window.SelectorSizeMotor:onStep(function(Value)
			Selector.Size = UDim2.new(0, 4, 0, Value)
		end)

		Window.ContainerBackMotor:onStep(function(Value)
			Window.ContainerAnim.GroupTransparency = Value
		end)

		local ContainerXValue = 0
		local ContainerYValue = 94

		local function UpdateContainerPosition()
			if Window.ContainerAnim then
				Window.ContainerAnim.Position = UDim2.fromOffset(ContainerXValue, ContainerYValue)
			end
		end

		Window.ContainerPosMotor:onStep(function(Value)
			ContainerYValue = Value
			UpdateContainerPosition()
		end)

		Window.ContainerXMotor:onStep(function(Value)
			ContainerXValue = Value
			UpdateContainerPosition()
		end)

		local OldSizeX
		local OldSizeY
		Window.Maximize = function(Value, NoPos, Instant)
			Window.Maximized = Value
			Window.TitleBar.MaxButton.Frame.Icon.Image = Value and Components.Assets.Restore or Components.Assets.Max

			local s = Library.GetUIScale and Library.GetUIScale() or 1
			if Value then
				OldSizeX = Window.Size.X.Offset
				OldSizeY = Window.Size.Y.Offset
			end
			local SizeX = Value and math.floor(Camera.ViewportSize.X / s) or OldSizeX
			local SizeY = Value and math.floor(Camera.ViewportSize.Y / s) or OldSizeY
			SizeMotor:setGoal({
				X = Flipper[Instant and "Instant" or "Spring"].new(SizeX, { frequency = 6 }),
				Y = Flipper[Instant and "Instant" or "Spring"].new(SizeY, { frequency = 6 }),
			})
			Window.Size = UDim2.fromOffset(SizeX, SizeY)

			if not NoPos then
				PosMotor:setGoal({
					X = Spring(Value and 0 or Window.Position.X.Offset, { frequency = 6 }),
					Y = Spring(Value and 0 or Window.Position.Y.Offset, { frequency = 6 }),
				})
			end
		end

		Creator.AddSignal(Window.TitleBar.Frame.InputBegan, function(Input)
			if
				Input.UserInputType == Enum.UserInputType.MouseButton1
				or Input.UserInputType == Enum.UserInputType.Touch
			then
				Dragging = true
				MousePos = Input.Position
				StartPos = Window.Root.Position

				if Window.Maximized then
					local s = Library.GetUIScale and Library.GetUIScale() or 1
					StartPos = UDim2.fromOffset(
						Mouse.X - (Mouse.X * (((OldSizeX - 100) * s) / Window.Root.AbsoluteSize.X)),
						Mouse.Y - (Mouse.Y * ((OldSizeY * s) / Window.Root.AbsoluteSize.Y))
					)
				end

				Input.Changed:Connect(function()
					if Input.UserInputState == Enum.UserInputState.End then
						Dragging = false
					end
				end)
			end
		end)

		Creator.AddSignal(Window.TitleBar.Frame.InputChanged, function(Input)
			if
				Input.UserInputType == Enum.UserInputType.MouseMovement
				or Input.UserInputType == Enum.UserInputType.Touch
			then
				DragInput = Input
			end
		end)

		Creator.AddSignal(ResizeStartFrame.InputBegan, function(Input)
			if
				Input.UserInputType == Enum.UserInputType.MouseButton1
				or Input.UserInputType == Enum.UserInputType.Touch
			then
				Resizing = true
				ResizePos = Input.Position
			end
		end)

		Creator.AddSignal(UserInputService.InputChanged, function(Input)
			if Input == DragInput and Dragging then
				local Delta = Input.Position - MousePos
				local vp = Camera and Camera.ViewportSize or Vector2.new(1280, 720)
				local s = Library.GetUIScale and Library.GetUIScale() or 1
				local visW = Window.Size.X.Offset * s
				local newX = math.clamp(StartPos.X.Offset + Delta.X, -visW + 80, math.max(0, vp.X - 80))
				local newY = math.clamp(StartPos.Y.Offset + Delta.Y, 0, math.max(0, vp.Y - 40))
				Window.Position = UDim2.fromOffset(newX, newY)
				PosMotor:setGoal({
					X = Instant(Window.Position.X.Offset),
					Y = Instant(Window.Position.Y.Offset),
				})

				if Window.Maximized then
					Window.Maximize(false, true, true)
				end
			end

			if
				(Input.UserInputType == Enum.UserInputType.MouseMovement or Input.UserInputType == Enum.UserInputType.Touch)
				and Resizing
			then
				local s = Library.GetUIScale and Library.GetUIScale() or 1
				local Delta = (Input.Position - ResizePos) / s
				local StartSize = Window.Size

				local TargetSize = Vector3.new(StartSize.X.Offset, StartSize.Y.Offset, 0) + Vector3.new(1, 1, 0) * Delta
				local TargetSizeClamped =
					Vector2.new(math.clamp(TargetSize.X, 420, 2048), math.clamp(TargetSize.Y, 300, 2048))

				SizeMotor:setGoal({
					X = Flipper.Instant.new(TargetSizeClamped.X),
					Y = Flipper.Instant.new(TargetSizeClamped.Y),
				})
			end
		end)

		Creator.AddSignal(UserInputService.InputEnded, function(Input)
			if Resizing == true or Input.UserInputType == Enum.UserInputType.Touch then
				Resizing = false
				Window.Size = UDim2.fromOffset(SizeMotor:getValue().X, SizeMotor:getValue().Y)
			end
		end)

		Creator.AddSignal(Window.TabHolder.UIListLayout:GetPropertyChangedSignal("AbsoluteContentSize"), function()
			if Window.TabHolder and Window.TabHolder.UIListLayout then
				local scale = Library.GetUIScale and Library.GetUIScale() or 1
				local padding = Window.TabHolder:FindFirstChild("UIPadding")
				local paddingTop = padding and padding.PaddingTop.Offset or 6
				local paddingBottom = padding and padding.PaddingBottom.Offset or 6
				local contentSize = math.ceil(Window.TabHolder.UIListLayout.AbsoluteContentSize.Y / scale) + paddingTop + paddingBottom
				if contentSize > 0 then
					Window.TabHolder.CanvasSize = UDim2.new(0, 0, 0, contentSize)
				end
			end
		end)

		Creator.AddSignal(UserInputService.InputBegan, function(Input)
			if
				type(Library.MinimizeKeybind) == "table"
				and Library.MinimizeKeybind.Type == "Keybind"
				and not UserInputService:GetFocusedTextBox()
			then
				if Input.KeyCode.Name == Library.MinimizeKeybind.Value then
					Window:Minimize()
				end
			elseif Input.KeyCode == Library.MinimizeKey and not UserInputService:GetFocusedTextBox() then
				Window:Minimize()
			end
		end)

		function Window:ToggleSearch()
			Window.ShowSearch = not Window.ShowSearch
			SearchFrame.Visible = Window.ShowSearch
			local topOffset = Window.TopOffset or 25
			local searchOffset = Window.HasImage and (Window.ImageSize + 10 + topOffset) or topOffset
			SearchFrame.Position = UDim2.new(0, 0, 0, searchOffset)
			local imageOffset = Window.HasImage and (Window.ImageSize + 10 + topOffset) or topOffset
			local searchHeight = 28
			local totalOffset = (Window.ShowSearch and searchHeight or 0) + imageOffset
			TabFrame.Size = UDim2.new(0, Window.TabWidth, 1, -(totalOffset + 31))

			if Window.UpdateTabHolderLayout then
				Window:UpdateTabHolderLayout()
			end
		end

		function Window:Minimize()
			Window.Minimized = not Window.Minimized
			Window.Root.Visible = not Window.Minimized

			for _, Option in next, Library.Options do
				if Option and Option.Type == "Dropdown" and Option.Opened then
					pcall(function()
						Option:Close()
					end)
				end
			end
			if not MinimizeNotif then
				MinimizeNotif = true
				local envTbl = (type(getgenv) == "function") and getgenv() or _G
				if envTbl and envTbl.BeeconHubToggleGUI then
					return
				end
				local Key = Library.MinimizeKeybind and Library.MinimizeKeybind.Value or Library.MinimizeKey.Name
				if not Mobile then Library:Notify({
					Title = "Interface",
					Content = "Press " .. Key .. " to toggle the interface.",
					Duration = 6
					})
				else 
					Library:Notify({
						Title = "Interface",
						Content = "Tap to the button to toggle the interface.",
						Duration = 6
					})
				end
			end

			if not RunService:IsStudio() and Library.Minimizer then
				pcall(function()
					if Mobile then
						local mobileButton = Library.Minimizer:FindFirstChild("TextButton")
						if mobileButton then
							local imageLabel = mobileButton:FindFirstChild("ImageLabel")
							if imageLabel then
								imageLabel.Image = Window.Minimized and "rbxassetid://10734896384" or "rbxassetid://10734897102"
							end
						end
					else
						local desktopButton = Library.Minimizer:FindFirstChild("TextButton")
						if desktopButton then
							local imageLabel = desktopButton:FindFirstChild("ImageLabel")
							if imageLabel then
								imageLabel.Image = Window.Minimized and "rbxassetid://10734896384" or "rbxassetid://10734897102"
							end
						end
					end
				end)
			end
		end

		function Window:Destroy()
			if Library.UseAcrylic then
				Window.AcrylicPaint.Model:Destroy()
			end
			Window.Root:Destroy()
		end

		function Window:SetBackgroundImage(imageUrl, imageTransparency)
			if not Window.BackgroundImage then
				local imgTransparency = imageTransparency or Window.BackgroundImageTransparency or Window.BackgroundTransparency or 0.5
				local BackgroundImageFrame = New("ImageLabel", {
					Name = "BackgroundImage",
					Size = UDim2.fromScale(1, 1),
					Position = UDim2.fromOffset(0, 0),
					BackgroundTransparency = 1,
					Image = imageUrl,
					ImageTransparency = math.max(0, math.min(1, imgTransparency)),
					ZIndex = 0,
					ScaleType = Enum.ScaleType.Stretch,
					Parent = Window.Root,
				}, {
					New("UICorner", {
						CornerRadius = UDim.new(0, 8),
					}),
				})
				Window.BackgroundImage = BackgroundImageFrame
				if imageTransparency ~= nil then
					Window.BackgroundImageTransparency = imageTransparency
				end
			else
				Window.BackgroundImage.Image = imageUrl
				Window.BackgroundImage.ScaleType = Enum.ScaleType.Stretch
				if imageTransparency ~= nil then
					Window.BackgroundImageTransparency = imageTransparency
					Window.BackgroundImage.ImageTransparency = math.max(0, math.min(1, imageTransparency))
				end
			end
		end

		function Window:SetBackgroundTransparency(transparency)
			transparency = transparency or 0.5
			Window.BackgroundTransparency = transparency
		end

		function Window:SetBackgroundImageTransparency(transparency)
			transparency = transparency or 0.5
			Window.BackgroundImageTransparency = transparency
			if Window.BackgroundImage then
				Window.BackgroundImage.ImageTransparency = math.max(0, math.min(1, transparency))
			end
			if Window.AcrylicPaint and Window.AcrylicPaint.Frame then
				if transparency <= 0.1 then
					Window.AcrylicPaint.Frame.BackgroundTransparency = 1
					if Window.AcrylicPaint.Model then
						Window.AcrylicPaint.Model.Transparency = 1
					end
					local function makeTransparent(obj)
						if obj:IsA("Frame") then
							obj.BackgroundTransparency = 1
						elseif obj:IsA("ImageLabel") then
							obj.ImageTransparency = 1
						end
						for _, child in ipairs(obj:GetChildren()) do
							if not child:IsA("UICorner") and not child:IsA("UIGradient") and not child:IsA("UIStroke") and not child:IsA("UIListLayout") and not child:IsA("UIPadding") then
								makeTransparent(child)
							end
						end
					end
					makeTransparent(Window.AcrylicPaint.Frame)
				elseif transparency < 0.3 then
					Window.AcrylicPaint.Frame.BackgroundTransparency = 0.99
					if Window.AcrylicPaint.Model then
						Window.AcrylicPaint.Model.Transparency = 0.99
					end
				else
					Window.AcrylicPaint.Frame.BackgroundTransparency = 0.98
					if Window.AcrylicPaint.Model then
						Window.AcrylicPaint.Model.Transparency = 0.98
					end
				end
			end
		end

		local DialogModule = Components.Dialog:Init(Window)
		function Window:Dialog(Config)
			local Dialog = DialogModule:Create()
			Dialog.Title.Text = (Library.Translate and Library:Translate(Config.Title or "")) or Config.Title

			local ContentHolder = New("ScrollingFrame", {
				BackgroundTransparency = 1,
				ScrollBarImageTransparency = 0.7,
				ScrollBarThickness = 4,
				BottomImage = "rbxassetid://6889812791",
				MidImage = "rbxassetid://6889812721",
				TopImage = "rbxassetid://6276641225",
				Position = UDim2.fromOffset(20, 60),
				Size = UDim2.new(1, -40, 1, -110),
				CanvasSize = UDim2.fromOffset(0, 0),
				AutomaticCanvasSize = Enum.AutomaticSize.Y,
				Parent = Dialog.Root,
			})

			local Content = New("TextLabel", {
				FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json"),
				Text = (Library.Translate and Library:Translate(Config.Content or "")) or Config.Content,
				TextColor3 = Color3.fromRGB(240, 240, 240),
				TextSize = 14,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextYAlignment = Enum.TextYAlignment.Top,
				AutomaticSize = Enum.AutomaticSize.Y,
				TextWrapped = true,
				Size = UDim2.new(1, -8, 0, 0),
				BackgroundTransparency = 1,
				Parent = ContentHolder,
				ThemeTag = { TextColor3 = "Text" },
			})

			New("UISizeConstraint", {
				MinSize = Vector2.new(260, 150),
				MaxSize = Vector2.new(620, math.huge),
				Parent = Dialog.Root,
			})

			local maxWidth = math.max(260, math.min(620, Window.Size.X.Offset - 60))
			local minWidth = math.min(300, maxWidth)
			local baseWidth = math.max(minWidth, math.min(maxWidth, Content.TextBounds.X + 40))
			Dialog.Root.Size = UDim2.fromOffset(baseWidth, 165)
			ContentHolder.Size = UDim2.new(1, -40, 1, -110)
			task.defer(function()
				local contentHeight = Content.TextBounds.Y
				local maxH = math.max(170, math.min(420, Window.Size.Y.Offset - 24))
				local desired = math.clamp(contentHeight + 110, 150, maxH)
				Dialog.Root.Size = UDim2.fromOffset(baseWidth, desired)
				ContentHolder.CanvasSize = UDim2.fromOffset(0, contentHeight)
			end)

			for _, Button in next, Config.Buttons do
				Dialog:Button(Button.Title, Button.Callback)
			end

			Dialog:Open()
		end

		local TabModule = Components.Tab:Init(Window)
		function Window:AddTab(TabConfig)
			local tab = TabModule:New(TabConfig.Title, TabConfig.Icon, Window.TabHolder)
			Window._tabsByIndex[tab._tabIndex] = tab
			return tab
		end

		function Window:SelectTab(Tab)
			TabModule:SelectTab(Tab)
		end

		Creator.AddSignal(Window.TabHolder:GetPropertyChangedSignal("CanvasPosition"), function()
			LastValue = TabModule:GetCurrentTabPos() + 16
			LastTime = 0
			Window.SelectorPosMotor:setGoal(Instant(TabModule:GetCurrentTabPos()))
		end)


		return Window
	end
end)()
local ElementsTable = {}
local AddSignal = Creator.AddSignal

ElementsTable.Button = (function()
	local Element = {}
	Element.__index = Element
	Element.__type = "Button"

	function Element:New(Config)
		assert(Config.Title, "Button - Missing Title")
		Config.Callback = Config.Callback or function() end

		local ButtonFrame = Components.Element(Config.Title, Config.Description, self.Container, true, Config)

		local ButtonIco = New("ImageLabel", {
			Image = "rbxassetid://10709791437",
			Size = UDim2.fromOffset(16, 16),
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, -10, 0.5, 0),
			BackgroundTransparency = 1,
			Parent = ButtonFrame.Frame,
			ThemeTag = {
				ImageColor3 = "Text",
			},
		})

		Creator.AddSignal(ButtonFrame.Frame.MouseButton1Click, function()
			Library:SafeCallback(Config.Callback)
		end)

		return ButtonFrame
	end

	return Element
end)()
ElementsTable.Toggle = (function()
	local Element = {}
	Element.__index = Element
	Element.__type = "Toggle"

	function Element:New(Idx, Config)
		assert(Config.Title, "Toggle - Missing Title")

		local Toggle = {
			Value = Config.Default or false,
			Callback = Config.Callback or function(Value) end,
			Type = "Toggle",
		}

		local ToggleFrame = Components.Element(Config.Title, Config.Description, self.Container, true, Config)
		ToggleFrame._descXOffset = -56
		ToggleFrame.DescLabel.Size = UDim2.new(1, -56, 0, 14)

		Toggle.SetTitle = ToggleFrame.SetTitle
		Toggle.SetDesc = ToggleFrame.SetDesc
		Toggle.Visible = ToggleFrame.Visible
		Toggle.Elements = ToggleFrame
		local notifyOwner = Config._owner

		local ToggleCircle = New("Frame", {
			AnchorPoint = Vector2.new(0, 0.5),
			Size = UDim2.fromOffset(14, 14),
			Position = UDim2.new(0, 3, 0.5, 0),
			BorderSizePixel = 0,
			BackgroundTransparency = 0,
			ThemeTag = {
				BackgroundColor3 = "ToggleSlider",
			},
		}, {
			New("UICorner", { CornerRadius = UDim.new(1, 0) }),
		})

		local ToggleBorder = New("UIStroke", {
			Transparency = 0.45,
			Thickness = 1,
			ThemeTag = {
				Color = "ToggleSlider",
			},
		})

		local ToggleSlider = New("Frame", {
			Size = UDim2.fromOffset(38, 20),
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, -10, 0.5, 0),
			Parent = ToggleFrame.Frame,
			BackgroundTransparency = 0.15,
			ThemeTag = {
				BackgroundColor3 = "ToggleTrackOff",
			},
		}, {
			New("UICorner", {
				CornerRadius = UDim.new(1, 0),
			}),
			ToggleBorder,
			ToggleCircle,
		})

		function Toggle:OnChanged(Func)
			Toggle.Changed = Func
			Func(Toggle.Value)
		end

		function Toggle:SetValue(Value)
			Value = not not Value
			Toggle.Value = Value

			Creator.OverrideTag(ToggleBorder, { Color = Toggle.Value and "Accent" or "ToggleSlider" })
			Creator.OverrideTag(ToggleCircle, { BackgroundColor3 = Toggle.Value and "ToggleToggled" or "ToggleSlider" })
			Creator.OverrideTag(ToggleSlider, { BackgroundColor3 = Toggle.Value and "Accent" or "ToggleTrackOff" })
			TweenService:Create(
				ToggleCircle,
				TweenInfo.new(0.22, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
				{ Position = UDim2.new(0, Toggle.Value and 21 or 3, 0.5, 0) }
			):Play()
			TweenService:Create(
				ToggleSlider,
				TweenInfo.new(0.22, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
				{ BackgroundTransparency = Toggle.Value and 0.05 or 0.15 }
			):Play()
			ToggleBorder.Transparency = Toggle.Value and 0.15 or 0.45

			if notifyOwner and notifyOwner.NotifyToggleChanged then
				pcall(notifyOwner.NotifyToggleChanged, notifyOwner, Toggle, Toggle.Value)
			end

			Library:SafeCallback(Toggle.Callback, Toggle.Value)
			Library:SafeCallback(Toggle.Changed, Toggle.Value)
		end

		function Toggle:Destroy()
			ToggleFrame:Destroy()
			Library.Options[Idx] = nil
		end

		Creator.AddSignal(ToggleFrame.Frame.MouseButton1Click, function()
			Toggle:SetValue(not Toggle.Value)
		end)

		Toggle:SetValue(Toggle.Value)

		Library.Options[Idx] = Toggle
		return Toggle
	end

	return Element
end)()
ElementsTable.Dropdown = (function()
	local Element = {}
	Element.__index = Element
	Element.__type = "Dropdown"
	local New = Creator.New

	function Element:New(Idx, Config)
		local values = type(Config.Values) == "table" and Config.Values or {}
		local useSearch = Config.Search
		if useSearch == nil then
			useSearch = (#values >= 6)
		end

		local Dropdown = {
			Values = values,
			Value = Config.Multi and {} or nil,
			Multi = Config.Multi == true,
			Ordered = Config.Ordered == true,
			Buttons = {},
			Opened = false,
			Type = "Dropdown",
			Callback = Config.Callback or function() end,
			Search = useSearch,
			KeepSearch = Config.KeepSearch == true,
			AllowNull = Config.AllowNull,
			_order = {},
			_listBuilt = false,
		}

		local function hasValue(val)
			return table.find(Dropdown.Values, val) ~= nil
		end

		local function rebuildOrder()
			if not Dropdown.Multi then return end
			local kept = {}
			local seen = {}
			for _, v in ipairs(Dropdown._order) do
				if Dropdown.Value[v] and not seen[v] and hasValue(v) then
					seen[v] = true
					table.insert(kept, v)
				end
			end
			for _, v in ipairs(Dropdown.Values) do
				if Dropdown.Value[v] and not seen[v] then
					seen[v] = true
					table.insert(kept, v)
				end
			end
			Dropdown._order = kept
		end

		-- Initialize default value before UI build
		if Dropdown.Multi then
			if type(Config.Default) == "table" and not Config.AllowNull then
				for k, v in pairs(Config.Default) do
					if type(k) == "number" and type(v) == "string" and hasValue(v) then
						Dropdown.Value[v] = true
						table.insert(Dropdown._order, v)
					elseif type(k) == "string" and v == true and hasValue(k) then
						Dropdown.Value[k] = true
						table.insert(Dropdown._order, k)
					end
				end
			elseif type(Config.Default) == "string" and hasValue(Config.Default) then
				Dropdown.Value[Config.Default] = true
				table.insert(Dropdown._order, Config.Default)
			end
			rebuildOrder()
		else
			if type(Config.Default) == "string" and hasValue(Config.Default) then
				Dropdown.Value = Config.Default
			elseif type(Config.Default) == "number" and Dropdown.Values[Config.Default] ~= nil then
				Dropdown.Value = Dropdown.Values[Config.Default]
			end
		end

		local DropdownFrame = Components.Element(Config.Title, Config.Description, self.Container, false, Config)
		DropdownFrame._descXOffset = -188
		DropdownFrame.DescLabel.Size = UDim2.new(1, -188, 0, 14)

		Dropdown.SetTitle = DropdownFrame.SetTitle
		Dropdown.SetDesc = DropdownFrame.SetDesc
		Dropdown.Visible = DropdownFrame.Visible
		Dropdown.Elements = DropdownFrame

		local DropdownDisplay = New("TextLabel", {
			FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal),
			Text = "--",
			TextColor3 = Color3.fromRGB(240, 240, 240),
			TextSize = 12,
			TextYAlignment = Enum.TextYAlignment.Center,
			TextXAlignment = Enum.TextXAlignment.Left,
			Size = UDim2.new(1, -34, 1, 0),
			Position = UDim2.new(0, 9, 0.5, 0),
			AnchorPoint = Vector2.new(0, 0.5),
			BackgroundTransparency = 1,
			TextTruncate = Enum.TextTruncate.AtEnd,
			ThemeTag = { TextColor3 = "Text" },
		})

		local DropdownIco = New("ImageLabel", {
			Image = "rbxassetid://10709790948",
			Size = UDim2.fromOffset(14, 14),
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, -8, 0.5, 0),
			BackgroundTransparency = 1,
			Rotation = 180,
			ThemeTag = { ImageColor3 = "SubText" },
		})

		local DropdownInner = New("TextButton", {
			Size = UDim2.fromOffset(172, 28),
			Position = UDim2.new(1, -10, 0.5, 0),
			AnchorPoint = Vector2.new(1, 0.5),
			BackgroundTransparency = 0.08,
			Text = "",
			AutoButtonColor = false,
			Parent = DropdownFrame.Frame,
			ThemeTag = { BackgroundColor3 = "DropdownFrame" },
		}, {
			New("UICorner", { CornerRadius = UDim.new(0, 5) }),
			New("UIStroke", {
				Transparency = 0.45,
				ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
				ThemeTag = { Color = "InElementBorder" },
			}),
			DropdownIco,
			DropdownDisplay,
		})

		local function translateOpt(v)
			local s = tostring(v)
			local largeCatalog = (#(Dropdown.Values or {}) > 12)
			return (Library.Translate and Library:Translate(s, largeCatalog)) or s
		end
		local function displayLen(s)
			local ok, n = pcall(function() return utf8 and utf8.len(s) end)
			return (ok and type(n) == "number") and n or #s
		end
		local buttonRawValue = {}

		local DropdownListLayout = New("UIListLayout", {
			Padding = UDim.new(0, 2),
			SortOrder = Enum.SortOrder.LayoutOrder,
		})

		local topOffset = (Dropdown.Search and 36 or 4) + (Dropdown.Multi and 26 or 0)
		local DropdownScrollFrame = New("ScrollingFrame", {
			Size = UDim2.new(1, -8, 1, -(topOffset + 6)),
			Position = UDim2.fromOffset(4, topOffset),
			BackgroundTransparency = 1,
			ScrollBarImageColor3 = Color3.fromRGB(250, 196, 36),
			ScrollBarImageTransparency = 0.55,
			ScrollBarThickness = 4,
			BorderSizePixel = 0,
			CanvasSize = UDim2.fromScale(0, 0),
			AutomaticCanvasSize = Enum.AutomaticSize.Y,
			ScrollingDirection = Enum.ScrollingDirection.Y,
		}, {
			DropdownListLayout,
		})

		local SearchBar, SearchBox
		if Dropdown.Search then
			SearchBar = New("Frame", {
				Size = UDim2.new(1, -10, 0, 26),
				Position = UDim2.fromOffset(5, 5),
				BackgroundTransparency = 0.1,
				ThemeTag = { BackgroundColor3 = "Input" },
				ZIndex = 24,
			}, {
				New("UICorner", { CornerRadius = UDim.new(0, 4) }),
				New("UIStroke", { Transparency = 0.55, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, ThemeTag = { Color = "InElementBorder" } }),
			})
			SearchBox = New("TextBox", {
				FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json"),
				TextSize = 12,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextYAlignment = Enum.TextYAlignment.Center,
				BackgroundTransparency = 1,
				Size = UDim2.new(1, -28, 1, 0),
				Position = UDim2.new(0, 8, 0, 0),
				PlaceholderText = (Library.Translate and Library:Translate("Search items...")) or "Search items...",
				ClearTextOnFocus = false,
				Text = "",
				Parent = SearchBar,
				ThemeTag = { TextColor3 = "Text", PlaceholderColor3 = "SubText" },
				ZIndex = 25,
			})
			New("ImageLabel", {
				Size = UDim2.fromOffset(14, 14),
				Position = UDim2.new(1, -11, 0.5, 0),
				AnchorPoint = Vector2.new(0.5, 0.5),
				BackgroundTransparency = 1,
				Image = "rbxassetid://10734943674",
				Parent = SearchBar,
				ImageTransparency = 0.3,
				ZIndex = 25,
				ThemeTag = { ImageColor3 = "SubText" },
			})
		end

		local MultiBar, MultiCountLabel, btnAll, btnClear
		local RecalculateListSize, RecalculateListPosition, RecalculateCanvasSize
		if Dropdown.Multi then
			MultiBar = New("Frame", {
				Size = UDim2.new(1, -10, 0, 22),
				Position = UDim2.fromOffset(5, Dropdown.Search and 34 or 4),
				BackgroundTransparency = 1,
				ZIndex = 24,
			})
			MultiCountLabel = New("TextLabel", {
				Size = UDim2.new(1, -104, 1, 0),
				Position = UDim2.fromOffset(4, 0),
				BackgroundTransparency = 1,
				FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal),
				TextSize = 11,
				TextXAlignment = Enum.TextXAlignment.Left,
				Text = (Library.Translate and Library:Translate("0 selected")) or "0 selected",
				Parent = MultiBar,
				ThemeTag = { TextColor3 = "Accent" },
				ZIndex = 25,
			})
			btnAll = New("TextButton", {
				Size = UDim2.fromOffset(46, 18),
				Position = UDim2.new(1, -50, 0.5, 0),
				AnchorPoint = Vector2.new(1, 0.5),
				BackgroundColor3 = Color3.fromRGB(36, 40, 54),
				Text = (Library.Translate and Library:Translate("All")) or "All",
				TextTruncate = Enum.TextTruncate.AtEnd,
				FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal),
				TextSize = 10,
				Parent = MultiBar,
				ThemeTag = { TextColor3 = "Text" },
				ZIndex = 25,
			}, { New("UICorner", { CornerRadius = UDim.new(0, 4) }) })
			btnClear = New("TextButton", {
				Size = UDim2.fromOffset(46, 18),
				Position = UDim2.new(1, 0, 0.5, 0),
				AnchorPoint = Vector2.new(1, 0.5),
				BackgroundColor3 = Color3.fromRGB(48, 30, 26),
				Text = (Library.Translate and Library:Translate("Clear")) or "Clear",
				TextTruncate = Enum.TextTruncate.AtEnd,
				TextColor3 = Color3.fromRGB(249, 115, 22),
				FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal),
				TextSize = 10,
				Parent = MultiBar,
				ZIndex = 25,
			}, { New("UICorner", { CornerRadius = UDim.new(0, 4) }) })
			Creator.AddSignal(btnAll.MouseButton1Click, function()
				Dropdown:SelectAll()
			end)
			Creator.AddSignal(btnClear.MouseButton1Click, function()
				Dropdown:ClearAll()
			end)
		end

		local DropdownHolderFrame = New("Frame", {
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 0.02,
			ZIndex = 22,
			ThemeTag = { BackgroundColor3 = "DropdownHolder" },
		}, {
			SearchBar,
			MultiBar,
			DropdownScrollFrame,
			New("UICorner", { CornerRadius = UDim.new(0, 7) }),
			New("UIStroke", { ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Thickness = 1.2, ThemeTag = { Color = "DropdownBorder" } }),
		})

		local DropdownScale = New("UIScale", {
			Name = "DropdownUIScale",
			Scale = Library.GetUIScale and Library.GetUIScale() or 1,
		})

		local DropdownHolderCanvas = New("Frame", {
			BackgroundTransparency = 1,
			Size = UDim2.fromOffset(210, 240),
			Parent = Library.GUI,
			Visible = false,
			ZIndex = 22,
		}, {
			DropdownScale,
		})
		DropdownHolderFrame.Parent = DropdownHolderCanvas
		table.insert(Library.OpenFrames, DropdownHolderCanvas)

		local ListSizeX = 185

		RecalculateCanvasSize = function()
			local ds = (DropdownScale and DropdownScale.Scale > 0.05) and DropdownScale.Scale or 1
			DropdownScrollFrame.CanvasSize = UDim2.fromOffset(0, math.ceil(DropdownListLayout.AbsoluteContentSize.Y / ds))
		end

		RecalculateListSize = function()
			local ds = Library.GetUIScale and Library.GetUIScale() or 1
			if DropdownScale then DropdownScale.Scale = ds end
			local visibleCount = 0
			for _, el in next, DropdownScrollFrame:GetChildren() do
				if not el:IsA("UIListLayout") and el.Visible then
					visibleCount = visibleCount + 1
				end
			end
			local headerH = topOffset + 8
			local contentH = (visibleCount > 0) and (visibleCount * 30 + (visibleCount - 1) * 2) or 28
			local vp = Camera and Camera.ViewportSize or Vector2.new(1280, 720)
			local vpH = math.max(120, (vp.Y - 24) / ds)
			local vpW = math.max(160, (vp.X - 16) / ds)
			local targetH = math.min(contentH + headerH, math.min(300, math.max(120, vpH - 24)))
			local targetW = math.clamp(math.max(195, ListSizeX + 26), 160, math.min(310, vpW))
			DropdownHolderCanvas.Size = UDim2.fromOffset(math.floor(targetW), math.floor(targetH))
		end

		RecalculateListPosition = function()
			if not DropdownHolderCanvas or not DropdownInner then return end
			local ds = Library.GetUIScale and Library.GetUIScale() or 1
			if DropdownScale then DropdownScale.Scale = ds end
			local vp = Camera and Camera.ViewportSize or Vector2.new(1280, 720)
			local ix, iy = DropdownInner.AbsolutePosition.X, DropdownInner.AbsolutePosition.Y
			local iw, ih = DropdownInner.AbsoluteSize.X, DropdownInner.AbsoluteSize.Y
			local cw, ch = DropdownHolderCanvas.AbsoluteSize.X, DropdownHolderCanvas.AbsoluteSize.Y
			if cw <= 0 then cw = DropdownHolderCanvas.Size.X.Offset * ds end
			if ch <= 0 then ch = DropdownHolderCanvas.Size.Y.Offset * ds end

			local tx = math.clamp(ix - (cw - iw), 8, math.max(8, vp.X - cw - 8))
			local spaceBelow = vp.Y - (iy + ih) - 8
			local spaceAbove = iy - 8
			local ty
			if ch <= spaceBelow or spaceBelow >= spaceAbove then
				ty = math.clamp(iy + ih + 4, 8, math.max(8, vp.Y - ch - 8))
			else
				ty = math.clamp(iy - ch - 4, 8, math.max(8, vp.Y - ch - 8))
			end
			DropdownHolderCanvas.Position = UDim2.fromOffset(math.floor(tx), math.floor(ty))
		end

		local function updateMultiHeader()
			if MultiCountLabel and Dropdown.Multi then
				local cnt = 0
				for _, v in next, Dropdown.Value do
					if v then cnt = cnt + 1 end
				end
				local rawSel = tostring(cnt) .. " selected"
				MultiCountLabel.Text = (Library.Translate and Library:Translate(rawSel)) or rawSel
			end
		end

		local function refreshButtonsVisual()
			rebuildOrder()
			updateMultiHeader()
			for _, tbl in next, Dropdown.Buttons do
				if tbl and tbl.UpdateButton then
					tbl:UpdateButton()
				end
			end
		end

		if SearchBox then
			local filterToken = 0
			Creator.AddSignal(SearchBox:GetPropertyChangedSignal("Text"), function()
				filterToken = filterToken + 1
				local tok = filterToken
				task.spawn(function()
					task.wait(0.01)
					if tok ~= filterToken then return end
					local q = (SearchBox.Text or ""):lower()
					for _, el in next, DropdownScrollFrame:GetChildren() do
						if not el:IsA("UIListLayout") then
							local lbl = el:FindFirstChild("ButtonLabel")
							local txt = lbl and lbl.Text or ""
							local rawTxt = buttonRawValue[el] or ""
							el.Visible = (q == "") or (txt:lower():find(q, 1, true) ~= nil) or (rawTxt:lower():find(q, 1, true) ~= nil)
						end
					end
					RecalculateCanvasSize()
					RecalculateListSize()
					RecalculateListPosition()
				end)
			end)
		end

		function Dropdown:Display()
			if Dropdown.Multi then
				rebuildOrder()
				local chosen = {}
				if Dropdown.Ordered then
					for _, v in ipairs(Dropdown._order) do
						if Dropdown.Value[v] then table.insert(chosen, translateOpt(v)) end
					end
				else
					for _, v in ipairs(Dropdown.Values) do
						if Dropdown.Value[v] then table.insert(chosen, translateOpt(v)) end
					end
				end
				if #chosen == 0 then
					DropdownDisplay.Text = "--"
				elseif #chosen <= 2 then
					DropdownDisplay.Text = table.concat(chosen, ", ")
				else
					DropdownDisplay.Text = chosen[1] .. ", " .. chosen[2] .. " (+" .. tostring(#chosen - 2) .. ")"
				end
			else
				DropdownDisplay.Text = (Dropdown.Value and tostring(Dropdown.Value) ~= "") and translateOpt(Dropdown.Value) or "--"
			end
			updateMultiHeader()
		end

		function Dropdown:GetActiveValues()
			if Dropdown.Multi then
				local t = {}
				for v, b in next, Dropdown.Value do
					if b then table.insert(t, v) end
				end
				return t
			end
			return Dropdown.Value and 1 or 0
		end

		function Dropdown:BuildDropdownList()
			Dropdown._listBuilt = true
			local Buttons = {}
			buttonRawValue = {}
			for _, el in next, DropdownScrollFrame:GetChildren() do
				if not el:IsA("UIListLayout") then
					el:Destroy()
				end
			end

			local maxWidth = 175
			for idx, Value in ipairs(Dropdown.Values) do
				local Table = {}
				local trText = translateOpt(Value)
				local ButtonSelector = New("Frame", {
					Size = UDim2.fromOffset(3, 14),
					Position = UDim2.new(0, 2, 0.5, 0),
					AnchorPoint = Vector2.new(0, 0.5),
					BackgroundTransparency = 1,
					ThemeTag = { BackgroundColor3 = "Accent" },
				}, { New("UICorner", { CornerRadius = UDim.new(1, 0) }) })

				local ButtonLabel = New("TextLabel", {
					Name = "ButtonLabel",
					FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json"),
					Text = trText,
					TextSize = 12,
					TextXAlignment = Enum.TextXAlignment.Left,
					TextTruncate = Enum.TextTruncate.AtEnd,
					BackgroundTransparency = 1,
					Size = UDim2.new(1, -44, 1, 0),
					Position = UDim2.fromOffset(10, 0),
					ThemeTag = { TextColor3 = "Text" },
				})

				local OrderBadge = New("TextLabel", {
					Name = "OrderBadge",
					Size = UDim2.fromOffset(22, 16),
					Position = UDim2.new(1, -6, 0.5, 0),
					AnchorPoint = Vector2.new(1, 0.5),
					BackgroundColor3 = Color3.fromRGB(250, 196, 36),
					BackgroundTransparency = 0.08,
					TextColor3 = Color3.fromRGB(15, 17, 24),
					FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal),
					TextSize = 10,
					Text = "",
					Visible = false,
				}, { New("UICorner", { CornerRadius = UDim.new(1, 0) }) })

				local Button = New("TextButton", {
					Size = UDim2.new(1, -4, 0, 28),
					LayoutOrder = idx,
					BackgroundTransparency = 1,
					ZIndex = 24,
					Text = "",
					AutoButtonColor = false,
					Parent = DropdownScrollFrame,
					ThemeTag = { BackgroundColor3 = "DropdownOption" },
				}, {
					ButtonSelector,
					ButtonLabel,
					OrderBadge,
					New("UICorner", { CornerRadius = UDim.new(0, 5) }),
				})

				local approxW = displayLen(trText) * 6.8 + 46
				if approxW > maxWidth then maxWidth = approxW end
				Table.RawValue = Value
				Table.Label = ButtonLabel
				buttonRawValue[Button] = tostring(Value)

				function Table:UpdateButton()
					local sel = Dropdown.Multi and (Dropdown.Value[Value] == true) or (Dropdown.Value == Value)
					Button.BackgroundTransparency = sel and 0.45 or 1
					ButtonSelector.BackgroundTransparency = sel and 0 or 1
					if Dropdown.Multi and Dropdown.Ordered and sel then
						local pos = table.find(Dropdown._order, Value)
						OrderBadge.Text = pos and tostring(pos) or ""
						OrderBadge.Visible = pos ~= nil
					elseif Dropdown.Multi and sel then
						OrderBadge.Text = "v"
						OrderBadge.Visible = true
					else
						OrderBadge.Visible = false
					end
				end

				Creator.AddSignal(Button.MouseEnter, function()
					local sel = Dropdown.Multi and (Dropdown.Value[Value] == true) or (Dropdown.Value == Value)
					Button.BackgroundTransparency = sel and 0.35 or 0.65
				end)
				Creator.AddSignal(Button.MouseLeave, function()
					local sel = Dropdown.Multi and (Dropdown.Value[Value] == true) or (Dropdown.Value == Value)
					Button.BackgroundTransparency = sel and 0.45 or 1
				end)

				Creator.AddSignal(Button.Activated, function()
					local currentlySelected = Dropdown.Multi and (Dropdown.Value[Value] == true) or (Dropdown.Value == Value)
					local trySelect = not currentlySelected
					local activeCount = Dropdown.Multi and #Dropdown:GetActiveValues() or (Dropdown.Value and 1 or 0)
					if activeCount == 1 and not trySelect and Config.AllowNull == false then
						return
					end

					if Dropdown.Multi then
						if trySelect then
							Dropdown.Value[Value] = true
							if not table.find(Dropdown._order, Value) then
								table.insert(Dropdown._order, Value)
							end
						else
							Dropdown.Value[Value] = nil
							local p = table.find(Dropdown._order, Value)
							if p then table.remove(Dropdown._order, p) end
						end
						refreshButtonsVisual()
					else
						Dropdown.Value = trySelect and Value or nil
						refreshButtonsVisual()
						Dropdown:Close()
					end

					Dropdown:Display()
					Library:SafeCallback(Dropdown.Callback, Dropdown.Value)
					Library:SafeCallback(Dropdown.Changed, Dropdown.Value)
				end)

				Table:UpdateButton()
				Buttons[Button] = Table
			end

			Dropdown.Buttons = Buttons
			ListSizeX = math.min(280, maxWidth)
			RecalculateCanvasSize()
			RecalculateListSize()
		end

		function Dropdown:SelectAll()
			if not Dropdown.Multi then return end
			Dropdown.Value = {}
			Dropdown._order = {}
			for _, v in ipairs(Dropdown.Values) do
				Dropdown.Value[v] = true
				table.insert(Dropdown._order, v)
			end
			refreshButtonsVisual()
			Dropdown:Display()
			Library:SafeCallback(Dropdown.Callback, Dropdown.Value)
			Library:SafeCallback(Dropdown.Changed, Dropdown.Value)
		end

		function Dropdown:ClearAll()
			if not Dropdown.Multi then return end
			if Config.AllowNull == false then return end
			Dropdown.Value = {}
			Dropdown._order = {}
			refreshButtonsVisual()
			Dropdown:Display()
			Library:SafeCallback(Dropdown.Callback, Dropdown.Value)
			Library:SafeCallback(Dropdown.Changed, Dropdown.Value)
		end

		function Dropdown:Open()
			if Dropdown.Opened then return end
			if not Dropdown._listBuilt then
				Dropdown:BuildDropdownList()
			end
			Dropdown.Opened = true
			for _, frame in ipairs(Library.OpenFrames) do
				if frame ~= DropdownHolderCanvas and frame.Visible then
					frame.Visible = false
				end
			end
			if SearchBox and not Dropdown.KeepSearch then
				SearchBox.Text = ""
			end
			DropdownHolderCanvas.Visible = true
			RecalculateCanvasSize()
			RecalculateListSize()
			RecalculateListPosition()
			TweenService:Create(
				DropdownIco,
				TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out),
				{ Rotation = 0 }
			):Play()
		end

		function Dropdown:Close()
			if not Dropdown.Opened then return end
			Dropdown.Opened = false
			DropdownHolderCanvas.Visible = false
			TweenService:Create(
				DropdownIco,
				TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out),
				{ Rotation = 180 }
			):Play()
			Dropdown:Display()
			for _, el in next, DropdownScrollFrame:GetChildren() do
				if not el:IsA("UIListLayout") then
					el.Visible = true
				end
			end
		end

		function Dropdown:SetValues(NewValues)
			if type(NewValues) == "table" then
				Dropdown.Values = NewValues
			end
			if Dropdown._listBuilt then
				Dropdown:BuildDropdownList()
			end
			Dropdown:Display()
		end

		function Dropdown:OnChanged(Func)
			Dropdown.Changed = Func
			Func(Dropdown.Value)
		end

		function Dropdown:SetActiveValues(Val)
			Dropdown:SetValue(Val)
		end

		function Dropdown:SetValue(Val)
			if Dropdown.Multi then
				local nTable = {}
				local nOrder = {}
				if type(Val) == "table" then
					for k, v in pairs(Val) do
						if type(k) == "number" and type(v) == "string" and hasValue(v) then
							if not nTable[v] then
								nTable[v] = true
								table.insert(nOrder, v)
							end
						elseif type(k) == "string" and v == true and hasValue(k) then
							if not nTable[k] then
								nTable[k] = true
								table.insert(nOrder, k)
							end
						end
					end
				end
				Dropdown.Value = nTable
				Dropdown._order = nOrder
				rebuildOrder()
			else
				if not Val then
					Dropdown.Value = nil
				elseif hasValue(Val) then
					Dropdown.Value = Val
				end
			end

			if Dropdown._listBuilt then
				refreshButtonsVisual()
			end
			Dropdown:Display()
			Library:SafeCallback(Dropdown.Callback, Dropdown.Value)
			Library:SafeCallback(Dropdown.Changed, Dropdown.Value)
		end

		function Dropdown:Destroy()
			DropdownHolderCanvas:Destroy()
			DropdownFrame:Destroy()
			Library.Options[Idx] = nil
		end

		Creator.AddSignal(DropdownInner.MouseButton1Click, function()
			if Dropdown.Opened then Dropdown:Close() else Dropdown:Open() end
		end)

		Creator.AddSignal(DropdownInner:GetPropertyChangedSignal("AbsolutePosition"), function()
			if Dropdown.Opened then
				RecalculateListPosition()
			end
		end)

		Creator.AddSignal(UserInputService.InputBegan, function(Input)
			if not Dropdown.Opened then return end
			if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
				local mousePos = (Input.UserInputType == Enum.UserInputType.MouseButton1) and Vector2.new(Mouse.X, Mouse.Y) or Input.Position
				local ap, as = DropdownHolderFrame.AbsolutePosition, DropdownHolderFrame.AbsoluteSize
				local ip, is = DropdownInner.AbsolutePosition, DropdownInner.AbsoluteSize
				local inList = mousePos.X >= ap.X and mousePos.X <= ap.X + as.X and mousePos.Y >= ap.Y and mousePos.Y <= ap.Y + as.Y
				local inBtn = mousePos.X >= ip.X and mousePos.X <= ip.X + is.X and mousePos.Y >= ip.Y and mousePos.Y <= ip.Y + is.Y
				if not inList and not inBtn then
					Dropdown:Close()
				end
			end
		end)

		if Library.RegisterTranslatable then
			Library:RegisterTranslatable(DropdownFrame.Frame, function()
				if SearchBox then
					SearchBox.PlaceholderText = Library:Translate("Search items...")
				end
				if btnAll then
					btnAll.Text = Library:Translate("All")
				end
				if btnClear then
					btnClear.Text = Library:Translate("Clear")
				end
				if Dropdown._listBuilt and Dropdown.Buttons then
					local maxWidth = 175
					for _, tbl in next, Dropdown.Buttons do
						if tbl and tbl.Label and tbl.RawValue ~= nil then
							local tr = translateOpt(tbl.RawValue)
							tbl.Label.Text = tr
							local w = displayLen(tr) * 6.8 + 46
							if w > maxWidth then maxWidth = w end
						end
					end
					ListSizeX = math.min(280, maxWidth)
					if Dropdown.Opened then
						RecalculateListSize()
						RecalculateListPosition()
					end
				end
				Dropdown:Display()
			end)
		end

		Dropdown:Display()
		Library.Options[Idx] = Dropdown
		return Dropdown
	end

	return Element
end)()
ElementsTable.Paragraph = (function()
	local Paragraph = {}
	Paragraph.__index = Paragraph
	Paragraph.__type = "Paragraph"

	function Paragraph:New(Config)
		Config.Content = Config.Content or ""

		local Paragraph = Components.Element(Config.Title, Config.Content, Paragraph.Container, false, Config)
		Paragraph.Frame.BackgroundTransparency = 0.18
		Paragraph.Border.Transparency = 0.4

		Paragraph.SetTitle = Paragraph.SetTitle
		Paragraph.SetDesc = Paragraph.SetDesc
		Paragraph.Visible = Paragraph.Visible
		Paragraph.Elements = Paragraph

		return Paragraph
	end

	return Paragraph
end)()
ElementsTable.Slider = (function()
	local Element = {}
	Element.__index = Element
	Element.__type = "Slider"

	function Element:New(Idx, Config)
		assert(Config.Title, "Slider - Missing Title.")
		assert(Config.Default, "Slider - Missing default value.")
		assert(Config.Min, "Slider - Missing minimum value.")
		assert(Config.Max, "Slider - Missing maximum value.")
		assert(Config.Rounding, "Slider - Missing rounding value.")

		local Slider = {
			Value = nil,
			Min = Config.Min,
			Max = Config.Max,
			Rounding = Config.Rounding,
			Callback = Config.Callback or function(Value) end,
			Type = "Slider",
		}

		local Dragging = false

		local SliderFrame = Components.Element(Config.Title, Config.Description, self.Container, false, Config)
		SliderFrame._descXOffset = -170
		SliderFrame.DescLabel.Size = UDim2.new(1, -170, 0, 14)

		Slider.Elements = SliderFrame
		Slider.SetTitle = SliderFrame.SetTitle
		Slider.SetDesc = SliderFrame.SetDesc
		Slider.Visible = SliderFrame.Visible

		local SliderDot = New("ImageLabel", {
			AnchorPoint = Vector2.new(0, 0.5),
			Position = UDim2.new(0, -7, 0.5, 0),
			Size = UDim2.fromOffset(14, 14),
			Image = "http://www.roblox.com/asset/?id=12266946128",
			ThemeTag = {
				ImageColor3 = "Accent",
			},
		})

		local SliderRail = New("Frame", {
			BackgroundTransparency = 1,
			Position = UDim2.fromOffset(7, 0),
			Size = UDim2.new(1, -14, 1, 0),
		}, {
			SliderDot,
		})

		local SliderFill = New("Frame", {
			Size = UDim2.new(0, 0, 1, 0),
			ThemeTag = {
				BackgroundColor3 = "Accent",
			},
		}, {
			New("UICorner", {
				CornerRadius = UDim.new(1, 0),
			}),
		})

		local SliderDisplay = New("TextLabel", {
			FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json"),
			Text = "Value",
			TextSize = 12,
			TextWrapped = true,
			TextXAlignment = Enum.TextXAlignment.Right,
			BackgroundColor3 = Color3.fromRGB(255, 255, 255),
			BackgroundTransparency = 1,
			Size = UDim2.new(0, 100, 0, 14),
			Position = UDim2.new(0, -4, 0.5, 0),
			AnchorPoint = Vector2.new(1, 0.5),
			ThemeTag = {
				TextColor3 = "SubText",
			},
		})

		local SliderInput = New("TextBox", {
			FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json"),
			Text = "",
			TextSize = 12,
			TextXAlignment = Enum.TextXAlignment.Right,
			BackgroundColor3 = Color3.fromRGB(255, 255, 255),
			BackgroundTransparency = 0.8,
			Size = UDim2.new(0, 0, 0, 14),
			Position = UDim2.new(0, -4, 0.5, 0),
			AnchorPoint = Vector2.new(1, 0.5),
			PlaceholderText = (Library.Translate and Library:Translate("Value")) or "Value",
			ClearTextOnFocus = false,
			Visible = true,
			TextWrapped = false,
			TextTransparency = 1,
			BackgroundTransparency = 1,
			ThemeTag = {
				TextColor3 = "SubText",
				BackgroundColor3 = "Element",
			},
		}, {
			New("UICorner", {
				CornerRadius = UDim.new(0, 3),
			}),
			New("UIStroke", {
				ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
				Color = Color3.fromRGB(0, 0, 0),
				Transparency = 1,
				Thickness = 1,
			}),
		})

		if Library.RegisterTranslatable then
			Library:RegisterTranslatable(SliderInput, function()
				SliderInput.PlaceholderText = Library:Translate("Value")
			end)
		end

		local SliderInner = New("Frame", {
			Size = UDim2.new(1, 0, 0, 4),
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, -10, 0.5, 0),
			BackgroundTransparency = 0.4,
			Parent = SliderFrame.Frame,
			ThemeTag = {
				BackgroundColor3 = "SliderRail",
			},
		}, {
			New("UICorner", {
				CornerRadius = UDim.new(1, 0),
			}),
			New("UISizeConstraint", {
				MaxSize = Vector2.new(150, math.huge),
			}),
			SliderDisplay,
			SliderInput,
			SliderFill,
			SliderRail,
		})

		local isHovering = false
		local inputVisible = false
		local currentWidthTween = nil

		local function calculateInputWidth(text)
			local textSize = game:GetService("TextService"):GetTextSize(
				text or "0",
				12,
				Enum.Font.SourceSans,
				Vector2.new(1000, 14)
			)
			local padding = 8
			local minWidth = 25
			local maxWidth = 80
			return math.max(minWidth, math.min(maxWidth, textSize.X + padding))
		end

		local function updateInputWidth(text, animate)
			if currentWidthTween then
				currentWidthTween:Cancel()
				currentWidthTween = nil
			end

			local targetWidth = calculateInputWidth(text)
			local currentWidth = SliderInput.Size.X.Offset

			if animate and math.abs(targetWidth - currentWidth) > 0.5 then
				currentWidthTween = TweenService:Create(SliderInput, TweenInfo.new(0.15, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
					Size = UDim2.new(0, targetWidth, 0, 14)
				})
				currentWidthTween:Play()
				currentWidthTween.Completed:Connect(function()
					currentWidthTween = nil
				end)
			else
				SliderInput.Size = UDim2.new(0, targetWidth, 0, 14)
			end
		end

		Creator.AddSignal(SliderFrame.Frame.MouseEnter, function()
			isHovering = true
			if not SliderInput:IsFocused() then
				SliderDisplay.Visible = false
				SliderInput.Text = tostring(Slider.Value)

				updateInputWidth(tostring(Slider.Value), false)
				inputVisible = true

				local tweenInfo = TweenInfo.new(0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)

				TweenService:Create(SliderInput, tweenInfo, {
					TextTransparency = 0,
					BackgroundTransparency = 0.8
				}):Play()

				TweenService:Create(SliderInput.UIStroke, tweenInfo, {
					Transparency = 0.7
				}):Play()
			end
		end)

		Creator.AddSignal(SliderFrame.Frame.MouseLeave, function()
			isHovering = false
			if not SliderInput:IsFocused() and inputVisible then
				local tweenInfo = TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.In)

				TweenService:Create(SliderInput, tweenInfo, {
					TextTransparency = 1,
					BackgroundTransparency = 1
				}):Play()

				TweenService:Create(SliderInput.UIStroke, tweenInfo, {
					Transparency = 1
				}):Play()

				task.wait(0.2)
				SliderDisplay.Visible = true
				inputVisible = false
			end
		end)

		Creator.AddSignal(SliderInput.Changed, function(property)
			if property == "Text" then
				local text = SliderInput.Text
				local cleanText = text:gsub("[^%d%.%-]", "")
				if cleanText:find("%-") and cleanText:find("%-") ~= 1 then
					cleanText = cleanText:gsub("%-", "")
				end
				local dotCount = 0
				cleanText = cleanText:gsub("%.", function()
					dotCount = dotCount + 1
					return dotCount == 1 and "." or ""
				end)

				if cleanText ~= text then
					SliderInput.Text = cleanText
					return
				end

				if inputVisible or SliderInput:IsFocused() then
					updateInputWidth(cleanText, true)
				end
			end
		end)

		Creator.AddSignal(SliderInput.FocusLost, function(enterPressed)
			local inputValue = tonumber(SliderInput.Text)
			if inputValue then
				Slider:SetValue(inputValue)
			else
				SliderInput.Text = tostring(Slider.Value)
				updateInputWidth(tostring(Slider.Value), true)
			end

			if not isHovering then
				local tweenInfo = TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.In)

				TweenService:Create(SliderInput, tweenInfo, {
					TextTransparency = 1,
					BackgroundTransparency = 1
				}):Play()

				TweenService:Create(SliderInput.UIStroke, tweenInfo, {
					Transparency = 1
				}):Play()

				task.wait(0.2)
				SliderDisplay.Visible = true
				inputVisible = false
			end
		end)

		Creator.AddSignal(SliderInput.Focused, function()
			SliderInput.Text = tostring(Slider.Value)
			updateInputWidth(tostring(Slider.Value), false)
		end)

		Creator.AddSignal(SliderInput.InputBegan, function(Input)
			if Input.UserInputType == Enum.UserInputType.MouseButton1 then
				Dragging = false
			end
		end)

		Creator.AddSignal(SliderDot.InputBegan, function(Input)
			if
				Input.UserInputType == Enum.UserInputType.MouseButton1
				or Input.UserInputType == Enum.UserInputType.Touch
			then
				Dragging = true
			end
		end)

		Creator.AddSignal(SliderDot.InputEnded, function(Input)
			if
				Input.UserInputType == Enum.UserInputType.MouseButton1
				or Input.UserInputType == Enum.UserInputType.Touch
			then
				Dragging = false
			end
		end)

		Creator.AddSignal(UserInputService.InputChanged, function(Input)
			if Dragging then
				local position = nil
				if Input.UserInputType == Enum.UserInputType.MouseMovement then
					position = Input.Position
				elseif Input.UserInputType == Enum.UserInputType.Touch then
					position = Input.Position
				end

				if position then
					local SizeScale = math.clamp((position.X - SliderRail.AbsolutePosition.X) / SliderRail.AbsoluteSize.X, 0, 1)
					Slider:SetValue(Slider.Min + ((Slider.Max - Slider.Min) * SizeScale))
				end
			end
		end)

		Creator.AddSignal(SliderRail.InputBegan, function(Input)
			if Input.UserInputType == Enum.UserInputType.Touch then
				Dragging = true
				local SizeScale = math.clamp((Input.Position.X - SliderRail.AbsolutePosition.X) / SliderRail.AbsoluteSize.X, 0, 1)
				Slider:SetValue(Slider.Min + ((Slider.Max - Slider.Min) * SizeScale))
			end
		end)

		Creator.AddSignal(SliderRail.InputEnded, function(Input)
			if Input.UserInputType == Enum.UserInputType.Touch then
				Dragging = false
			end
		end)

		function Slider:OnChanged(Func)
			Slider.Changed = Func
			Func(Slider.Value)
		end

		function Slider:SetValue(Value)
			self.Value = Library:Round(math.clamp(Value, Slider.Min, Slider.Max), Slider.Rounding)
			SliderDot.Position = UDim2.new((self.Value - Slider.Min) / (Slider.Max - Slider.Min), -7, 0.5, 0)
			SliderFill.Size = UDim2.fromScale((self.Value - Slider.Min) / (Slider.Max - Slider.Min), 1)
			SliderDisplay.Text = tostring(self.Value)

			if inputVisible or SliderInput:IsFocused() then
				SliderInput.Text = tostring(self.Value)
				updateInputWidth(tostring(self.Value), not SliderInput:IsFocused())
			end
			if not inputVisible and not SliderInput:IsFocused() then
				SliderInput.Text = tostring(self.Value)
			end

			Library:SafeCallback(Slider.Callback, self.Value)
			Library:SafeCallback(Slider.Changed, self.Value)
		end

		function Slider:Destroy()
			SliderFrame:Destroy()
			Library.Options[Idx] = nil
		end

		Slider:SetValue(Config.Default)

		Library.Options[Idx] = Slider
		return Slider
	end

	return Element
end)()
ElementsTable.Keybind = (function()
	local Element = {}
	Element.__index = Element
	Element.__type = "Keybind"

	function Element:New(Idx, Config)
		assert(Config.Title, "KeyBind - Missing Title")
		assert(Config.Default, "KeyBind - Missing default value.")

		local Keybind = {
			Value = Config.Default,
			Toggled = false,
			Mode = Config.Mode or "Toggle",
			Type = "Keybind",
			Callback = Config.Callback or function(Value) end,
			ChangedCallback = Config.ChangedCallback or function(New) end,
		}

		local Picking = false

		local KeybindFrame = Components.Element(Config.Title, Config.Description, self.Container, true, Config)

		Keybind.SetTitle = KeybindFrame.SetTitle
		Keybind.SetDesc = KeybindFrame.SetDesc
		Keybind.Visible = KeybindFrame.Visible
		Keybind.Elements = KeybindFrame

		local KeybindDisplayLabel = New("TextLabel", {
			FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal),
			Text = Config.Default,
			TextColor3 = Color3.fromRGB(240, 240, 240),
			TextSize = 13,
			TextXAlignment = Enum.TextXAlignment.Center,
			Size = UDim2.new(0, 0, 0, 14),
			Position = UDim2.new(0, 0, 0.5, 0),
			AnchorPoint = Vector2.new(0, 0.5),
			BackgroundColor3 = Color3.fromRGB(255, 255, 255),
			AutomaticSize = Enum.AutomaticSize.X,
			BackgroundTransparency = 1,
			ThemeTag = {
				TextColor3 = "Text",
			},
		})

		local KeybindDisplayFrame = New("TextButton", {
			Size = UDim2.fromOffset(0, 30),
			Position = UDim2.new(1, -10, 0.5, 0),
			AnchorPoint = Vector2.new(1, 0.5),
			BackgroundTransparency = 0.9,
			Parent = KeybindFrame.Frame,
			AutomaticSize = Enum.AutomaticSize.X,
			ThemeTag = {
				BackgroundColor3 = "Keybind",
			},
		}, {
			New("UICorner", {
				CornerRadius = UDim.new(0, 5),
			}),
			New("UIPadding", {
				PaddingLeft = UDim.new(0, 8),
				PaddingRight = UDim.new(0, 8),
			}),
			New("UIStroke", {
				Transparency = 0.5,
				ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
				ThemeTag = {
					Color = "InElementBorder",
				},
			}),
			KeybindDisplayLabel,
		})

		function Keybind:GetState()
			if UserInputService:GetFocusedTextBox() and Keybind.Mode ~= "Always" then
				return false
			end

			if Keybind.Mode == "Always" then
				return true
			elseif Keybind.Mode == "Hold" then
				if Keybind.Value == "None" then
					return false
				end

				local Key = Keybind.Value

				if Key == "MouseLeft" or Key == "MouseRight" then
					return Key == "MouseLeft" and UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1)
						or Key == "MouseRight"
						and UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2)
				else
					return UserInputService:IsKeyDown(Enum.KeyCode[Keybind.Value])
				end
			else
				return Keybind.Toggled
			end
		end

		function Keybind:SetValue(Key, Mode)
			Key = Key or Keybind.Key
			Mode = Mode or Keybind.Mode

			KeybindDisplayLabel.Text = Key
			Keybind.Value = Key
			Keybind.Mode = Mode
		end

		function Keybind:OnClick(Callback)
			Keybind.Clicked = Callback
		end

		function Keybind:OnChanged(Callback)
			Keybind.Changed = Callback
			Callback(Keybind.Value)
		end

		function Keybind:DoClick()
			Library:SafeCallback(Keybind.Callback, Keybind.Toggled)
			Library:SafeCallback(Keybind.Clicked, Keybind.Toggled)
		end

		function Keybind:Destroy()
			KeybindFrame:Destroy()
			Library.Options[Idx] = nil
		end

		Creator.AddSignal(KeybindDisplayFrame.InputBegan, function(Input)
			if
				Input.UserInputType == Enum.UserInputType.MouseButton1
				or Input.UserInputType == Enum.UserInputType.Touch
			then
				Picking = true
				KeybindDisplayLabel.Text = "..."

				wait(0.2)

				local Event
				Event = UserInputService.InputBegan:Connect(function(Input)
					local Key

					if Input.UserInputType == Enum.UserInputType.Keyboard then
						Key = Input.KeyCode.Name
					elseif Input.UserInputType == Enum.UserInputType.MouseButton1 then
						Key = "MouseLeft"
					elseif Input.UserInputType == Enum.UserInputType.MouseButton2 then
						Key = "MouseRight"
					end

					local EndedEvent
					EndedEvent = UserInputService.InputEnded:Connect(function(Input)
						if
							Input.KeyCode.Name == Key
							or Key == "MouseLeft" and Input.UserInputType == Enum.UserInputType.MouseButton1
							or Key == "MouseRight" and Input.UserInputType == Enum.UserInputType.MouseButton2
						then
							Picking = false

							KeybindDisplayLabel.Text = Key
							Keybind.Value = Key

							Library:SafeCallback(Keybind.ChangedCallback, Input.KeyCode or Input.UserInputType)
							Library:SafeCallback(Keybind.Changed, Input.KeyCode or Input.UserInputType)

							Event:Disconnect()
							EndedEvent:Disconnect()
						end
					end)
				end)
			end
		end)

		Creator.AddSignal(UserInputService.InputBegan, function(Input)
			if not Picking and not UserInputService:GetFocusedTextBox() then
				if Keybind.Mode == "Toggle" then
					local Key = Keybind.Value

					if Key == "MouseLeft" or Key == "MouseRight" then
						if
							Key == "MouseLeft" and Input.UserInputType == Enum.UserInputType.MouseButton1
							or Key == "MouseRight" and Input.UserInputType == Enum.UserInputType.MouseButton2
						then
							Keybind.Toggled = not Keybind.Toggled
							Keybind:DoClick()
						end
					elseif Input.UserInputType == Enum.UserInputType.Keyboard then
						if Input.KeyCode.Name == Key then
							Keybind.Toggled = not Keybind.Toggled
							Keybind:DoClick()
						end
					end
				end
			end
		end)

		Library.Options[Idx] = Keybind
		return Keybind
	end

	return Element
end)()
ElementsTable.Colorpicker = (function()
	local Element = {}
	Element.__index = Element
	Element.__type = "Colorpicker"

	function Element:New(Idx, Config)
		assert(Config.Title, "Colorpicker - Missing Title")
		assert(Config.Default, "AddColorPicker: Missing default value.")

		local Colorpicker = {
			Value = Config.Default,
			Transparency = Config.Transparency or 0,
			Type = "Colorpicker",
			Title = type(Config.Title) == "string" and Config.Title or "Colorpicker",
			Callback = Config.Callback or function(Color) end,
		}

		function Colorpicker:SetHSVFromRGB(Color)
			local H, S, V = Color3.toHSV(Color)
			Colorpicker.Hue = H
			Colorpicker.Sat = S
			Colorpicker.Vib = V
		end

		Colorpicker:SetHSVFromRGB(Colorpicker.Value)

		local ColorpickerFrame = Components.Element(Config.Title, Config.Description, self.Container, true, Config)

		Colorpicker.SetTitle = ColorpickerFrame.SetTitle
		Colorpicker.SetDesc = ColorpickerFrame.SetDesc
		Colorpicker.Visible = ColorpickerFrame.Visible
		Colorpicker.Elements = ColorpickerFrame

		local DisplayFrameColor = New("Frame", {
			Size = UDim2.fromScale(1, 1),
			BackgroundColor3 = Colorpicker.Value,
			Parent = ColorpickerFrame.Frame,
		}, {
			New("UICorner", {
				CornerRadius = UDim.new(0, 4),
			}),
		})

		local DisplayFrame = New("ImageLabel", {
			Size = UDim2.fromOffset(26, 26),
			Position = UDim2.new(1, -10, 0.5, 0),
			AnchorPoint = Vector2.new(1, 0.5),
			Parent = ColorpickerFrame.Frame,
			Image = "http://www.roblox.com/asset/?id=14204231522",
			ImageTransparency = 0.45,
			ScaleType = Enum.ScaleType.Tile,
			TileSize = UDim2.fromOffset(40, 40),
		}, {
			New("UICorner", {
				CornerRadius = UDim.new(0, 4),
			}),
			DisplayFrameColor,
		})

		local function CreateColorDialog()
			local Dialog = Components.Dialog:Create()
			Dialog.Title.Text = (Library.Translate and Library:Translate(Colorpicker.Title or "")) or Colorpicker.Title
			Dialog.Root.Size = UDim2.fromOffset(430, 330)

			local Hue, Sat, Vib = Colorpicker.Hue, Colorpicker.Sat, Colorpicker.Vib
			local Transparency = Colorpicker.Transparency

			local function CreateInput()
				local Box = Components.Textbox()
				Box.Frame.Parent = Dialog.Root
				Box.Frame.Size = UDim2.new(0, 90, 0, 32)

				return Box
			end

			local function CreateInputLabel(Text, Pos)
				return New("TextLabel", {
					FontFace = Font.new(
						"rbxasset://fonts/families/GothamSSm.json",
						Enum.FontWeight.Medium,
						Enum.FontStyle.Normal
					),
					Text = (Library.Translate and Library:Translate(Text)) or Text,
					TextColor3 = Color3.fromRGB(240, 240, 240),
					TextSize = 13,
					TextXAlignment = Enum.TextXAlignment.Left,
					Size = UDim2.new(1, 0, 0, 32),
					Position = Pos,
					BackgroundTransparency = 1,
					Parent = Dialog.Root,
					ThemeTag = {
						TextColor3 = "Text",
					},
				})
			end

			local function GetRGB()
				local Value = Color3.fromHSV(Hue, Sat, Vib)
				return { R = math.floor(Value.r * 255), G = math.floor(Value.g * 255), B = math.floor(Value.b * 255) }
			end

			local SatCursor = New("ImageLabel", {
				Size = UDim2.new(0, 18, 0, 18),
				ScaleType = Enum.ScaleType.Fit,
				AnchorPoint = Vector2.new(0.5, 0.5),
				BackgroundTransparency = 1,
				Image = "http://www.roblox.com/asset/?id=4805639000",
			})

			local SatVibMap = New("ImageLabel", {
				Size = UDim2.fromOffset(180, 160),
				Position = UDim2.fromOffset(20, 55),
				Image = "rbxassetid://4155801252",
				BackgroundColor3 = Colorpicker.Value,
				BackgroundTransparency = 0,
				Parent = Dialog.Root,
			}, {
				New("UICorner", {
					CornerRadius = UDim.new(0, 4),
				}),
				SatCursor,
			})

			local OldColorFrame = New("Frame", {
				BackgroundColor3 = Colorpicker.Value,
				Size = UDim2.fromScale(1, 1),
				BackgroundTransparency = Colorpicker.Transparency,
			}, {
				New("UICorner", {
					CornerRadius = UDim.new(0, 4),
				}),
			})
			local OldColorFrameChecker = New("ImageLabel", {
				Image = "http://www.roblox.com/asset/?id=14204231522",
				ImageTransparency = 0.45,
				ScaleType = Enum.ScaleType.Tile,
				TileSize = UDim2.fromOffset(40, 40),
				BackgroundTransparency = 1,
				Position = UDim2.fromOffset(112, 220),
				Size = UDim2.fromOffset(88, 24),
				Parent = Dialog.Root,
			}, {
				New("UICorner", {
					CornerRadius = UDim.new(0, 4),
				}),
				New("UIStroke", {
					Thickness = 2,
					Transparency = 0.75,
				}),
				OldColorFrame,
			})

			local DialogDisplayFrame = New("Frame", {
				BackgroundColor3 = Colorpicker.Value,
				Size = UDim2.fromScale(1, 1),
				BackgroundTransparency = 0,
			}, {
				New("UICorner", {
					CornerRadius = UDim.new(0, 4),
				}),
			})

			local DialogDisplayFrameChecker = New("ImageLabel", {
				Image = "http://www.roblox.com/asset/?id=14204231522",
				ImageTransparency = 0.45,
				ScaleType = Enum.ScaleType.Tile,
				TileSize = UDim2.fromOffset(40, 40),
				BackgroundTransparency = 1,
				Position = UDim2.fromOffset(20, 220),
				Size = UDim2.fromOffset(88, 24),
				Parent = Dialog.Root,
			}, {
				New("UICorner", {
					CornerRadius = UDim.new(0, 4),
				}),
				New("UIStroke", {
					Thickness = 2,
					Transparency = 0.75,
				}),
				DialogDisplayFrame,
			})

			local SequenceTable = {}

			for Color = 0, 1, 0.1 do
				table.insert(SequenceTable, ColorSequenceKeypoint.new(Color, Color3.fromHSV(Color, 1, 1)))
			end

			local HueSliderGradient = New("UIGradient", {
				Color = ColorSequence.new(SequenceTable),
				Rotation = 90,
			})

			local HueDragHolder = New("Frame", {
				Size = UDim2.new(1, 0, 1, -10),
				Position = UDim2.fromOffset(0, 5),
				BackgroundTransparency = 1,
			})

			local HueDrag = New("ImageLabel", {
				Size = UDim2.fromOffset(14, 14),
				Image = "http://www.roblox.com/asset/?id=12266946128",
				Parent = HueDragHolder,
				ThemeTag = {
					ImageColor3 = "DialogInput",
				},
			})

			local HueSlider = New("Frame", {
				Size = UDim2.fromOffset(12, 190),
				Position = UDim2.fromOffset(210, 55),
				Parent = Dialog.Root,
			}, {
				New("UICorner", {
					CornerRadius = UDim.new(1, 0),
				}),
				HueSliderGradient,
				HueDragHolder,
			})

			local HexInput = CreateInput()
			HexInput.Frame.Position = UDim2.fromOffset(Config.Transparency and 260 or 240, 55)
			CreateInputLabel("Hex", UDim2.fromOffset(Config.Transparency and 360 or 340, 55))

			local RedInput = CreateInput()
			RedInput.Frame.Position = UDim2.fromOffset(Config.Transparency and 260 or 240, 95)
			CreateInputLabel("Red", UDim2.fromOffset(Config.Transparency and 360 or 340, 95))

			local GreenInput = CreateInput()
			GreenInput.Frame.Position = UDim2.fromOffset(Config.Transparency and 260 or 240, 135)
			CreateInputLabel("Green", UDim2.fromOffset(Config.Transparency and 360 or 340, 135))

			local BlueInput = CreateInput()
			BlueInput.Frame.Position = UDim2.fromOffset(Config.Transparency and 260 or 240, 175)
			CreateInputLabel("Blue", UDim2.fromOffset(Config.Transparency and 360 or 340, 175))

			local AlphaInput
			if Config.Transparency then
				AlphaInput = CreateInput()
				AlphaInput.Frame.Position = UDim2.fromOffset(260, 215)
				CreateInputLabel("Transparency", UDim2.fromOffset(360, 215))
			end

			local TransparencySlider, TransparencyDrag, TransparencyColor
			if Config.Transparency then
				local TransparencyDragHolder = New("Frame", {
					Size = UDim2.new(1, 0, 1, -10),
					Position = UDim2.fromOffset(0, 5),
					BackgroundTransparency = 1,
				})

				TransparencyDrag = New("ImageLabel", {
					Size = UDim2.fromOffset(14, 14),
					Image = "http://www.roblox.com/asset/?id=12266946128",
					Parent = TransparencyDragHolder,
					ThemeTag = {
						ImageColor3 = "DialogInput",
					},
				})

				TransparencyColor = New("Frame", {
					Size = UDim2.fromScale(1, 1),
				}, {
					New("UIGradient", {
						Transparency = NumberSequence.new({
							NumberSequenceKeypoint.new(0, 0),
							NumberSequenceKeypoint.new(1, 1),
						}),
						Rotation = 270,
					}),
					New("UICorner", {
						CornerRadius = UDim.new(1, 0),
					}),
				})

				TransparencySlider = New("Frame", {
					Size = UDim2.fromOffset(12, 190),
					Position = UDim2.fromOffset(230, 55),
					Parent = Dialog.Root,
					BackgroundTransparency = 1,
				}, {
					New("UICorner", {
						CornerRadius = UDim.new(1, 0),
					}),
					New("ImageLabel", {
						Image = "http://www.roblox.com/asset/?id=14204231522",
						ImageTransparency = 0.45,
						ScaleType = Enum.ScaleType.Tile,
						TileSize = UDim2.fromOffset(40, 40),
						BackgroundTransparency = 1,
						Size = UDim2.fromScale(1, 1),
						Parent = Dialog.Root,
					}, {
						New("UICorner", {
							CornerRadius = UDim.new(1, 0),
						}),
					}),
					TransparencyColor,
					TransparencyDragHolder,
				})
			end

			local function Display()
				SatVibMap.BackgroundColor3 = Color3.fromHSV(Hue, 1, 1)
				HueDrag.Position = UDim2.new(0, -1, Hue, -6)
				SatCursor.Position = UDim2.new(Sat, 0, 1 - Vib, 0)
				DialogDisplayFrame.BackgroundColor3 = Color3.fromHSV(Hue, Sat, Vib)

				HexInput.Input.Text = "#" .. Color3.fromHSV(Hue, Sat, Vib):ToHex()
				RedInput.Input.Text = GetRGB()["R"]
				GreenInput.Input.Text = GetRGB()["G"]
				BlueInput.Input.Text = GetRGB()["B"]

				if Config.Transparency then
					TransparencyColor.BackgroundColor3 = Color3.fromHSV(Hue, Sat, Vib)
					DialogDisplayFrame.BackgroundTransparency = Transparency
					TransparencyDrag.Position = UDim2.new(0, -1, 1 - Transparency, -6)
					AlphaInput.Input.Text = Library:Round((1 - Transparency) * 100, 0) .. "%"
				end
			end

			Creator.AddSignal(HexInput.Input.FocusLost, function(Enter)
				if Enter then
					local Success, Result = pcall(Color3.fromHex, HexInput.Input.Text)
					if Success and typeof(Result) == "Color3" then
						Hue, Sat, Vib = Color3.toHSV(Result)
					end
				end
				Display()
			end)

			Creator.AddSignal(RedInput.Input.FocusLost, function(Enter)
				if Enter then
					local CurrentColor = GetRGB()
					local Success, Result = pcall(Color3.fromRGB, RedInput.Input.Text, CurrentColor["G"], CurrentColor["B"])
					if Success and typeof(Result) == "Color3" then
						if tonumber(RedInput.Input.Text) <= 255 then
							Hue, Sat, Vib = Color3.toHSV(Result)
						end
					end
				end
				Display()
			end)

			Creator.AddSignal(GreenInput.Input.FocusLost, function(Enter)
				if Enter then
					local CurrentColor = GetRGB()
					local Success, Result =
						pcall(Color3.fromRGB, CurrentColor["R"], GreenInput.Input.Text, CurrentColor["B"])
					if Success and typeof(Result) == "Color3" then
						if tonumber(GreenInput.Input.Text) <= 255 then
							Hue, Sat, Vib = Color3.toHSV(Result)
						end
					end
				end
				Display()
			end)

			Creator.AddSignal(BlueInput.Input.FocusLost, function(Enter)
				if Enter then
					local CurrentColor = GetRGB()
					local Success, Result =
						pcall(Color3.fromRGB, CurrentColor["R"], CurrentColor["G"], BlueInput.Input.Text)
					if Success and typeof(Result) == "Color3" then
						if tonumber(BlueInput.Input.Text) <= 255 then
							Hue, Sat, Vib = Color3.toHSV(Result)
						end
					end
				end
				Display()
			end)

			if Config.Transparency then
				Creator.AddSignal(AlphaInput.Input.FocusLost, function(Enter)
					if Enter then
						pcall(function()
							local Value = tonumber(AlphaInput.Input.Text)
							if Value >= 0 and Value <= 100 then
								Transparency = 1 - Value * 0.01
							end
						end)
					end
					Display()
				end)
			end

			Creator.AddSignal(SatVibMap.InputBegan, function(Input)
				if
					Input.UserInputType == Enum.UserInputType.MouseButton1
					or Input.UserInputType == Enum.UserInputType.Touch
				then
					while UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) do
						local MinX = SatVibMap.AbsolutePosition.X
						local MaxX = MinX + SatVibMap.AbsoluteSize.X
						local MouseX = math.clamp(Mouse.X, MinX, MaxX)

						local MinY = SatVibMap.AbsolutePosition.Y
						local MaxY = MinY + SatVibMap.AbsoluteSize.Y
						local MouseY = math.clamp(Mouse.Y, MinY, MaxY)

						Sat = (MouseX - MinX) / (MaxX - MinX)
						Vib = 1 - ((MouseY - MinY) / (MaxY - MinY))
						Display()

						RenderStepped:Wait()
					end
				end
			end)

			Creator.AddSignal(HueSlider.InputBegan, function(Input)
				if
					Input.UserInputType == Enum.UserInputType.MouseButton1
					or Input.UserInputType == Enum.UserInputType.Touch
				then
					while UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) do
						local MinY = HueSlider.AbsolutePosition.Y
						local MaxY = MinY + HueSlider.AbsoluteSize.Y
						local MouseY = math.clamp(Mouse.Y, MinY, MaxY)

						Hue = ((MouseY - MinY) / (MaxY - MinY))
						Display()

						RenderStepped:Wait()
					end
				end
			end)

			if Config.Transparency then
				Creator.AddSignal(TransparencySlider.InputBegan, function(Input)
					if Input.UserInputType == Enum.UserInputType.MouseButton1 then
						while UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) do
							local MinY = TransparencySlider.AbsolutePosition.Y
							local MaxY = MinY + TransparencySlider.AbsoluteSize.Y
							local MouseY = math.clamp(Mouse.Y, MinY, MaxY)

							Transparency = 1 - ((MouseY - MinY) / (MaxY - MinY))
							Display()

							RenderStepped:Wait()
						end
					end
				end)
			end

			Display()

			Dialog:Button("Done", function()
				Colorpicker:SetValue({ Hue, Sat, Vib }, Transparency)
			end)
			Dialog:Button("Cancel")
			Dialog:Open()
		end

		function Colorpicker:Display()
			Colorpicker.Value = Color3.fromHSV(Colorpicker.Hue, Colorpicker.Sat, Colorpicker.Vib)

			DisplayFrameColor.BackgroundColor3 = Colorpicker.Value
			DisplayFrameColor.BackgroundTransparency = Colorpicker.Transparency

			Element.Library:SafeCallback(Colorpicker.Callback, Colorpicker.Value)
			Element.Library:SafeCallback(Colorpicker.Changed, Colorpicker.Value)
		end

		function Colorpicker:SetValue(HSV, Transparency)
			local Color = Color3.fromHSV(HSV[1], HSV[2], HSV[3])

			Colorpicker.Transparency = Transparency or 0
			Colorpicker:SetHSVFromRGB(Color)
			Colorpicker:Display()
		end

		function Colorpicker:SetValueRGB(Color, Transparency)
			Colorpicker.Transparency = Transparency or 0
			Colorpicker:SetHSVFromRGB(Color)
			Colorpicker:Display()
		end

		function Colorpicker:OnChanged(Func)
			Colorpicker.Changed = Func
			Func(Colorpicker.Value)
		end

		function Colorpicker:Destroy()
			ColorpickerFrame:Destroy()
			Library.Options[Idx] = nil
		end

		Creator.AddSignal(ColorpickerFrame.Frame.MouseButton1Click, function()
			CreateColorDialog()
		end)

		Creator.AddSignal(ColorpickerFrame.Frame.InputBegan, function(Input)
			if Input.UserInputType == Enum.UserInputType.Touch then
				CreateColorDialog()
			end
		end)

		Colorpicker:Display()

		Library.Options[Idx] = Colorpicker
		return Colorpicker
	end

	return Element
end)()
ElementsTable.Input = (function()
	local Element = {}
	Element.__index = Element
	Element.__type = "Input"

	function Element:New(Idx, Config)
		assert(Config.Title, "Input - Missing Title")
		Config.Callback = Config.Callback or function() end

		local Input = {
			Value = Config.Default or "",
			Numeric = Config.Numeric or false,
			Finished = Config.Finished or false,
			Callback = Config.Callback or function(Value) end,
			Type = "Input",
		}

		local InputFrame = Components.Element(Config.Title, Config.Description, self.Container, false, Config)
		InputFrame._descXOffset = -176
		InputFrame.DescLabel.Size = UDim2.new(1, -176, 0, 14)

		Input.SetTitle = InputFrame.SetTitle
		Input.SetDesc = InputFrame.SetDesc
		Input.Visible = InputFrame.Visible
		Input.Elements = InputFrame

		local Textbox = Components.Textbox(InputFrame.Frame, true)
		Textbox.Frame.Position = UDim2.new(1, -10, 0.5, 0)
		Textbox.Frame.AnchorPoint = Vector2.new(1, 0.5)
		Textbox.Frame.Size = UDim2.fromOffset(160, 30)
		Textbox.Input.Text = Config.Default or ""
		local rawPlaceholder = Config.Placeholder or ""
		Textbox.Input.PlaceholderText = (Library.Translate and Library:Translate(rawPlaceholder)) or rawPlaceholder

		local Box = Textbox.Input
		if Library.RegisterTranslatable then
			Library:RegisterTranslatable(Box, function()
				Box.PlaceholderText = Library:Translate(rawPlaceholder)
			end)
		end

		function Input:SetValue(Text)
			if Config.MaxLength and #Text > Config.MaxLength then
				Text = Text:sub(1, Config.MaxLength)
			end

			if Input.Numeric then
				if (not tonumber(Text)) and Text:len() > 0 then
					Text = Input.Value
				end
			end

			Input.Value = Text
			Box.Text = Text

			Library:SafeCallback(Input.Callback, Input.Value)
			Library:SafeCallback(Input.Changed, Input.Value)
		end

		if Input.Finished then
			AddSignal(Box.FocusLost, function(enter)
				if not enter then
					return
				end
				Input:SetValue(Box.Text)
			end)
		else
			AddSignal(Box:GetPropertyChangedSignal("Text"), function()
				Input:SetValue(Box.Text)
			end)
		end

		function Input:OnChanged(Func)
			Input.Changed = Func
			Func(Input.Value)
		end

		function Input:Destroy()
			InputFrame:Destroy()
			Library.Options[Idx] = nil
		end

		Library.Options[Idx] = Input
		return Input
	end

	return Element
end)()

local NotificationModule = Components.Notification
NotificationModule:Init(GUI)

local New = Creator.New

local Icons = {
	["lucide-accessibility"] = "rbxassetid://10709751939",
	["lucide-activity"] = "rbxassetid://10709752035",
	["lucide-air-vent"] = "rbxassetid://10709752131",
	["lucide-airplay"] = "rbxassetid://10709752254",
	["lucide-alarm-check"] = "rbxassetid://10709752405",
	["lucide-alarm-clock"] = "rbxassetid://10709752630",
	["lucide-alarm-clock-off"] = "rbxassetid://10709752508",
	["lucide-alarm-minus"] = "rbxassetid://10709752732",
	["lucide-alarm-plus"] = "rbxassetid://10709752825",
	["lucide-album"] = "rbxassetid://10709752906",
	["lucide-alert-circle"] = "rbxassetid://10709752996",
	["lucide-alert-octagon"] = "rbxassetid://10709753064",
	["lucide-alert-triangle"] = "rbxassetid://10709753149",
	["lucide-align-center"] = "rbxassetid://10709753570",
	["lucide-align-center-horizontal"] = "rbxassetid://10709753272",
	["lucide-align-center-vertical"] = "rbxassetid://10709753421",
	["lucide-align-end-horizontal"] = "rbxassetid://10709753692",
	["lucide-align-end-vertical"] = "rbxassetid://10709753808",
	["lucide-align-horizontal-distribute-center"] = "rbxassetid://10747779791",
	["lucide-align-horizontal-distribute-end"] = "rbxassetid://10747784534",
	["lucide-align-horizontal-distribute-start"] = "rbxassetid://10709754118",
	["lucide-align-horizontal-justify-center"] = "rbxassetid://10709754204",
	["lucide-align-horizontal-justify-end"] = "rbxassetid://10709754317",
	["lucide-align-horizontal-justify-start"] = "rbxassetid://10709754436",
	["lucide-align-horizontal-space-around"] = "rbxassetid://10709754590",
	["lucide-align-horizontal-space-between"] = "rbxassetid://10709754749",
	["lucide-align-justify"] = "rbxassetid://10709759610",
	["lucide-align-left"] = "rbxassetid://10709759764",
	["lucide-align-right"] = "rbxassetid://10709759895",
	["lucide-align-start-horizontal"] = "rbxassetid://10709760051",
	["lucide-align-start-vertical"] = "rbxassetid://10709760244",
	["lucide-align-vertical-distribute-center"] = "rbxassetid://10709760351",
	["lucide-align-vertical-distribute-end"] = "rbxassetid://10709760434",
	["lucide-align-vertical-distribute-start"] = "rbxassetid://10709760612",
	["lucide-align-vertical-justify-center"] = "rbxassetid://10709760814",
	["lucide-align-vertical-justify-end"] = "rbxassetid://10709761003",
	["lucide-align-vertical-justify-start"] = "rbxassetid://10709761176",
	["lucide-align-vertical-space-around"] = "rbxassetid://10709761324",
	["lucide-align-vertical-space-between"] = "rbxassetid://10709761434",
	["lucide-anchor"] = "rbxassetid://10709761530",
	["lucide-angry"] = "rbxassetid://10709761629",
	["lucide-annoyed"] = "rbxassetid://10709761722",
	["lucide-aperture"] = "rbxassetid://10709761813",
	["lucide-apple"] = "rbxassetid://10709761889",
	["lucide-archive"] = "rbxassetid://10709762233",
	["lucide-archive-restore"] = "rbxassetid://10709762058",
	["lucide-armchair"] = "rbxassetid://10709762327",
	["lucide-anvil"] = "rbxassetid://77943964625400",
	["lucide-arrow-big-down"] = "rbxassetid://10747796644",
	["lucide-arrow-big-left"] = "rbxassetid://10709762574",
	["lucide-arrow-big-right"] = "rbxassetid://10709762727",
	["lucide-arrow-big-up"] = "rbxassetid://10709762879",
	["lucide-arrow-down"] = "rbxassetid://10709767827",
	["lucide-arrow-down-circle"] = "rbxassetid://10709763034",
	["lucide-arrow-down-left"] = "rbxassetid://10709767656",
	["lucide-arrow-down-right"] = "rbxassetid://10709767750",
	["lucide-arrow-left"] = "rbxassetid://10709768114",
	["lucide-arrow-left-circle"] = "rbxassetid://10709767936",
	["lucide-arrow-left-right"] = "rbxassetid://10709768019",
	["lucide-arrow-right"] = "rbxassetid://10709768347",
	["lucide-arrow-right-circle"] = "rbxassetid://10709768226",
	["lucide-arrow-up"] = "rbxassetid://10709768939",
	["lucide-arrow-up-circle"] = "rbxassetid://10709768432",
	["lucide-arrow-up-down"] = "rbxassetid://10709768538",
	["lucide-arrow-up-left"] = "rbxassetid://10709768661",
	["lucide-arrow-up-right"] = "rbxassetid://10709768787",
	["lucide-asterisk"] = "rbxassetid://10709769095",
	["lucide-at-sign"] = "rbxassetid://10709769286",
	["lucide-award"] = "rbxassetid://10709769406",
	["lucide-axe"] = "rbxassetid://10709769508",
	["lucide-axis-3d"] = "rbxassetid://10709769598",
	["lucide-baby"] = "rbxassetid://10709769732",
	["lucide-backpack"] = "rbxassetid://10709769841",
	["lucide-baggage-claim"] = "rbxassetid://10709769935",
	["lucide-banana"] = "rbxassetid://10709770005",
	["lucide-banknote"] = "rbxassetid://10709770178",
	["lucide-bar-chart"] = "rbxassetid://10709773755",
	["lucide-bar-chart-2"] = "rbxassetid://10709770317",
	["lucide-bar-chart-3"] = "rbxassetid://10709770431",
	["lucide-bar-chart-4"] = "rbxassetid://10709770560",
	["lucide-bar-chart-horizontal"] = "rbxassetid://10709773669",
	["lucide-barcode"] = "rbxassetid://10747360675",
	["lucide-baseline"] = "rbxassetid://10709773863",
	["lucide-bath"] = "rbxassetid://10709773963",
	["lucide-battery"] = "rbxassetid://10709774640",
	["lucide-battery-charging"] = "rbxassetid://10709774068",
	["lucide-battery-full"] = "rbxassetid://10709774206",
	["lucide-battery-low"] = "rbxassetid://10709774370",
	["lucide-battery-medium"] = "rbxassetid://10709774513",
	["lucide-beaker"] = "rbxassetid://10709774756",
	["lucide-bed"] = "rbxassetid://10709775036",
	["lucide-bed-double"] = "rbxassetid://10709774864",
	["lucide-bed-single"] = "rbxassetid://10709774968",
	["lucide-beer"] = "rbxassetid://10709775167",
	["lucide-bell"] = "rbxassetid://10709775704",
	["lucide-bell-minus"] = "rbxassetid://10709775241",
	["lucide-bell-off"] = "rbxassetid://10709775320",
	["lucide-bell-plus"] = "rbxassetid://10709775448",
	["lucide-bell-ring"] = "rbxassetid://10709775560",
	["lucide-bike"] = "rbxassetid://10709775894",
	["lucide-binary"] = "rbxassetid://10709776050",
	["lucide-bitcoin"] = "rbxassetid://10709776126",
	["lucide-bluetooth"] = "rbxassetid://10709776655",
	["lucide-bluetooth-connected"] = "rbxassetid://10709776240",
	["lucide-bluetooth-off"] = "rbxassetid://10709776344",
	["lucide-bluetooth-searching"] = "rbxassetid://10709776501",
	["lucide-bold"] = "rbxassetid://10747813908",
	["lucide-bomb"] = "rbxassetid://10709781460",
	["lucide-bone"] = "rbxassetid://10709781605",
	["lucide-book"] = "rbxassetid://10709781824",
	["lucide-book-open"] = "rbxassetid://10709781717",
	["lucide-bookmark"] = "rbxassetid://10709782154",
	["lucide-bookmark-minus"] = "rbxassetid://10709781919",
	["lucide-bookmark-plus"] = "rbxassetid://10709782044",
	["lucide-bot"] = "rbxassetid://10709782230",
	["lucide-box"] = "rbxassetid://10709782497",
	["lucide-box-select"] = "rbxassetid://10709782342",
	["lucide-boxes"] = "rbxassetid://10709782582",
	["lucide-briefcase"] = "rbxassetid://10709782662",
	["lucide-brush"] = "rbxassetid://10709782758",
	["lucide-bug"] = "rbxassetid://10709782845",
	["lucide-building"] = "rbxassetid://10709783051",
	["lucide-building-2"] = "rbxassetid://10709782939",
	["lucide-bus"] = "rbxassetid://10709783137",
	["lucide-cake"] = "rbxassetid://10709783217",
	["lucide-calculator"] = "rbxassetid://10709783311",
	["lucide-calendar"] = "rbxassetid://10709789505",
	["lucide-calendar-check"] = "rbxassetid://10709783474",
	["lucide-calendar-check-2"] = "rbxassetid://10709783392",
	["lucide-calendar-clock"] = "rbxassetid://10709783577",
	["lucide-calendar-days"] = "rbxassetid://10709783673",
	["lucide-calendar-heart"] = "rbxassetid://10709783835",
	["lucide-calendar-minus"] = "rbxassetid://10709783959",
	["lucide-calendar-off"] = "rbxassetid://10709788784",
	["lucide-calendar-plus"] = "rbxassetid://10709788937",
	["lucide-calendar-range"] = "rbxassetid://10709789053",
	["lucide-calendar-search"] = "rbxassetid://10709789200",
	["lucide-calendar-x"] = "rbxassetid://10709789407",
	["lucide-calendar-x-2"] = "rbxassetid://10709789329",
	["lucide-camera"] = "rbxassetid://10709789686",
	["lucide-camera-off"] = "rbxassetid://10747822677",
	["lucide-car"] = "rbxassetid://10709789810",
	["lucide-carrot"] = "rbxassetid://10709789960",
	["lucide-cast"] = "rbxassetid://10709790097",
	["lucide-charge"] = "rbxassetid://10709790202",
	["lucide-check"] = "rbxassetid://10709790644",
	["lucide-check-circle"] = "rbxassetid://10709790387",
	["lucide-check-circle-2"] = "rbxassetid://10709790298",
	["lucide-check-square"] = "rbxassetid://10709790537",
	["lucide-chef-hat"] = "rbxassetid://10709790757",
	["lucide-cherry"] = "rbxassetid://10709790875",
	["lucide-chevron-down"] = "rbxassetid://10709790948",
	["lucide-chevron-first"] = "rbxassetid://10709791015",
	["lucide-chevron-last"] = "rbxassetid://10709791130",
	["lucide-chevron-left"] = "rbxassetid://10709791281",
	["lucide-chevron-right"] = "rbxassetid://10709791437",
	["lucide-chevron-up"] = "rbxassetid://10709791523",
	["lucide-chevrons-down"] = "rbxassetid://10709796864",
	["lucide-chevrons-down-up"] = "rbxassetid://10709791632",
	["lucide-chevrons-left"] = "rbxassetid://10709797151",
	["lucide-chevrons-left-right"] = "rbxassetid://10709797006",
	["lucide-chevrons-right"] = "rbxassetid://10709797382",
	["lucide-chevrons-right-left"] = "rbxassetid://10709797274",
	["lucide-chevrons-up"] = "rbxassetid://10709797622",
	["lucide-chevrons-up-down"] = "rbxassetid://10709797508",
	["lucide-chrome"] = "rbxassetid://10709797725",
	["lucide-circle"] = "rbxassetid://10709798174",
	["lucide-circle-dot"] = "rbxassetid://10709797837",
	["lucide-circle-ellipsis"] = "rbxassetid://10709797985",
	["lucide-circle-slashed"] = "rbxassetid://10709798100",
	["lucide-citrus"] = "rbxassetid://10709798276",
	["lucide-clapperboard"] = "rbxassetid://10709798350",
	["lucide-clipboard"] = "rbxassetid://10709799288",
	["lucide-clipboard-check"] = "rbxassetid://10709798443",
	["lucide-clipboard-copy"] = "rbxassetid://10709798574",
	["lucide-clipboard-edit"] = "rbxassetid://10709798682",
	["lucide-clipboard-list"] = "rbxassetid://10709798792",
	["lucide-clipboard-signature"] = "rbxassetid://10709798890",
	["lucide-clipboard-type"] = "rbxassetid://10709798999",
	["lucide-clipboard-x"] = "rbxassetid://10709799124",
	["lucide-clock"] = "rbxassetid://10709805144",
	["lucide-clock-1"] = "rbxassetid://10709799535",
	["lucide-clock-10"] = "rbxassetid://10709799718",
	["lucide-clock-11"] = "rbxassetid://10709799818",
	["lucide-clock-12"] = "rbxassetid://10709799962",
	["lucide-clock-2"] = "rbxassetid://10709803876",
	["lucide-clock-3"] = "rbxassetid://10709803989",
	["lucide-clock-4"] = "rbxassetid://10709804164",
	["lucide-clock-5"] = "rbxassetid://10709804291",
	["lucide-clock-6"] = "rbxassetid://10709804435",
	["lucide-clock-7"] = "rbxassetid://10709804599",
	["lucide-clock-8"] = "rbxassetid://10709804784",
	["lucide-clock-9"] = "rbxassetid://10709804996",
	["lucide-cloud"] = "rbxassetid://10709806740",
	["lucide-cloud-cog"] = "rbxassetid://10709805262",
	["lucide-cloud-drizzle"] = "rbxassetid://10709805371",
	["lucide-cloud-fog"] = "rbxassetid://10709805477",
	["lucide-cloud-hail"] = "rbxassetid://10709805596",
	["lucide-cloud-lightning"] = "rbxassetid://10709805727",
	["lucide-cloud-moon"] = "rbxassetid://10709805942",
	["lucide-cloud-moon-rain"] = "rbxassetid://10709805838",
	["lucide-cloud-off"] = "rbxassetid://10709806060",
	["lucide-cloud-rain"] = "rbxassetid://10709806277",
	["lucide-cloud-rain-wind"] = "rbxassetid://10709806166",
	["lucide-cloud-snow"] = "rbxassetid://10709806374",
	["lucide-cloud-sun"] = "rbxassetid://10709806631",
	["lucide-cloud-sun-rain"] = "rbxassetid://10709806475",
	["lucide-cloudy"] = "rbxassetid://10709806859",
	["lucide-clover"] = "rbxassetid://10709806995",
	["lucide-code"] = "rbxassetid://10709810463",
	["lucide-code-2"] = "rbxassetid://10709807111",
	["lucide-codepen"] = "rbxassetid://10709810534",
	["lucide-codesandbox"] = "rbxassetid://10709810676",
	["lucide-coffee"] = "rbxassetid://10709810814",
	["lucide-cog"] = "rbxassetid://10709810948",
	["lucide-coins"] = "rbxassetid://10709811110",
	["lucide-columns"] = "rbxassetid://10709811261",
	["lucide-command"] = "rbxassetid://10709811365",
	["lucide-compass"] = "rbxassetid://10709811445",
	["lucide-component"] = "rbxassetid://10709811595",
	["lucide-concierge-bell"] = "rbxassetid://10709811706",
	["lucide-connection"] = "rbxassetid://10747361219",
	["lucide-contact"] = "rbxassetid://10709811834",
	["lucide-contrast"] = "rbxassetid://10709811939",
	["lucide-cookie"] = "rbxassetid://10709812067",
	["lucide-copy"] = "rbxassetid://10709812159",
	["lucide-copyleft"] = "rbxassetid://10709812251",
	["lucide-copyright"] = "rbxassetid://10709812311",
	["lucide-corner-down-left"] = "rbxassetid://10709812396",
	["lucide-corner-down-right"] = "rbxassetid://10709812485",
	["lucide-corner-left-down"] = "rbxassetid://10709812632",
	["lucide-corner-left-up"] = "rbxassetid://10709812784",
	["lucide-corner-right-down"] = "rbxassetid://10709812939",
	["lucide-corner-right-up"] = "rbxassetid://10709813094",
	["lucide-corner-up-left"] = "rbxassetid://10709813185",
	["lucide-corner-up-right"] = "rbxassetid://10709813281",
	["lucide-cpu"] = "rbxassetid://10709813383",
	["lucide-croissant"] = "rbxassetid://10709818125",
	["lucide-crop"] = "rbxassetid://10709818245",
	["lucide-cross"] = "rbxassetid://10709818399",
	["lucide-crosshair"] = "rbxassetid://10709818534",
	["lucide-crown"] = "rbxassetid://10709818626",
	["lucide-cup-soda"] = "rbxassetid://10709818763",
	["lucide-curly-braces"] = "rbxassetid://10709818847",
	["lucide-currency"] = "rbxassetid://10709818931",
	["lucide-container"] = "rbxassetid://17466205552",
	["lucide-database"] = "rbxassetid://10709818996",
	["lucide-delete"] = "rbxassetid://10709819059",
	["lucide-diamond"] = "rbxassetid://10709819149",
	["lucide-dice-1"] = "rbxassetid://10709819266",
	["lucide-dice-2"] = "rbxassetid://10709819361",
	["lucide-dice-3"] = "rbxassetid://10709819508",
	["lucide-dice-4"] = "rbxassetid://10709819670",
	["lucide-dice-5"] = "rbxassetid://10709819801",
	["lucide-dice-6"] = "rbxassetid://10709819896",
	["lucide-dices"] = "rbxassetid://10723343321",
	["lucide-diff"] = "rbxassetid://10723343416",
	["lucide-disc"] = "rbxassetid://10723343537",
	["lucide-divide"] = "rbxassetid://10723343805",
	["lucide-divide-circle"] = "rbxassetid://10723343636",
	["lucide-divide-square"] = "rbxassetid://10723343737",
	["lucide-dollar-sign"] = "rbxassetid://10723343958",
	["lucide-download"] = "rbxassetid://10723344270",
	["lucide-download-cloud"] = "rbxassetid://10723344088",
	["lucide-door-open"] = "rbxassetid://124179241653522",
	["lucide-droplet"] = "rbxassetid://10723344432",
	["lucide-droplets"] = "rbxassetid://10734883356",
	["lucide-drumstick"] = "rbxassetid://10723344737",
	["lucide-edit"] = "rbxassetid://10734883598",
	["lucide-edit-2"] = "rbxassetid://10723344885",
	["lucide-edit-3"] = "rbxassetid://10723345088",
	["lucide-egg"] = "rbxassetid://10723345518",
	["lucide-egg-fried"] = "rbxassetid://10723345347",
	["lucide-electricity"] = "rbxassetid://10723345749",
	["lucide-electricity-off"] = "rbxassetid://10723345643",
	["lucide-equal"] = "rbxassetid://10723345990",
	["lucide-equal-not"] = "rbxassetid://10723345866",
	["lucide-eraser"] = "rbxassetid://10723346158",
	["lucide-euro"] = "rbxassetid://10723346372",
	["lucide-expand"] = "rbxassetid://10723346553",
	["lucide-external-link"] = "rbxassetid://10723346684",
	["lucide-eye"] = "rbxassetid://10723346959",
	["lucide-eye-off"] = "rbxassetid://10723346871",
	["lucide-factory"] = "rbxassetid://10723347051",
	["lucide-fan"] = "rbxassetid://10723354359",
	["lucide-fast-forward"] = "rbxassetid://10723354521",
	["lucide-feather"] = "rbxassetid://10723354671",
	["lucide-figma"] = "rbxassetid://10723354801",
	["lucide-file"] = "rbxassetid://10723374641",
	["lucide-file-archive"] = "rbxassetid://10723354921",
	["lucide-file-audio"] = "rbxassetid://10723355148",
	["lucide-file-audio-2"] = "rbxassetid://10723355026",
	["lucide-file-axis-3d"] = "rbxassetid://10723355272",
	["lucide-file-badge"] = "rbxassetid://10723355622",
	["lucide-file-badge-2"] = "rbxassetid://10723355451",
	["lucide-file-bar-chart"] = "rbxassetid://10723355887",
	["lucide-file-bar-chart-2"] = "rbxassetid://10723355746",
	["lucide-file-box"] = "rbxassetid://10723355989",
	["lucide-file-check"] = "rbxassetid://10723356210",
	["lucide-file-check-2"] = "rbxassetid://10723356100",
	["lucide-file-clock"] = "rbxassetid://10723356329",
	["lucide-file-code"] = "rbxassetid://10723356507",
	["lucide-file-cog"] = "rbxassetid://10723356830",
	["lucide-file-cog-2"] = "rbxassetid://10723356676",
	["lucide-file-diff"] = "rbxassetid://10723357039",
	["lucide-file-digit"] = "rbxassetid://10723357151",
	["lucide-file-down"] = "rbxassetid://10723357322",
	["lucide-file-edit"] = "rbxassetid://10723357495",
	["lucide-file-heart"] = "rbxassetid://10723357637",
	["lucide-file-image"] = "rbxassetid://10723357790",
	["lucide-file-input"] = "rbxassetid://10723357933",
	["lucide-file-json"] = "rbxassetid://10723364435",
	["lucide-file-json-2"] = "rbxassetid://10723364361",
	["lucide-file-key"] = "rbxassetid://10723364605",
	["lucide-file-key-2"] = "rbxassetid://10723364515",
	["lucide-file-line-chart"] = "rbxassetid://10723364725",
	["lucide-file-lock"] = "rbxassetid://10723364957",
	["lucide-file-lock-2"] = "rbxassetid://10723364861",
	["lucide-file-minus"] = "rbxassetid://10723365254",
	["lucide-file-minus-2"] = "rbxassetid://10723365086",
	["lucide-file-output"] = "rbxassetid://10723365457",
	["lucide-file-pie-chart"] = "rbxassetid://10723365598",
	["lucide-file-plus"] = "rbxassetid://10723365877",
	["lucide-file-plus-2"] = "rbxassetid://10723365766",
	["lucide-file-question"] = "rbxassetid://10723365987",
	["lucide-file-scan"] = "rbxassetid://10723366167",
	["lucide-file-search"] = "rbxassetid://10723366550",
	["lucide-file-search-2"] = "rbxassetid://10723366340",
	["lucide-file-signature"] = "rbxassetid://10723366741",
	["lucide-file-spreadsheet"] = "rbxassetid://10723366962",
	["lucide-file-symlink"] = "rbxassetid://10723367098",
	["lucide-file-terminal"] = "rbxassetid://10723367244",
	["lucide-file-text"] = "rbxassetid://10723367380",
	["lucide-file-type"] = "rbxassetid://10723367606",
	["lucide-file-type-2"] = "rbxassetid://10723367509",
	["lucide-file-up"] = "rbxassetid://10723367734",
	["lucide-file-video"] = "rbxassetid://10723373884",
	["lucide-file-video-2"] = "rbxassetid://10723367834",
	["lucide-file-volume"] = "rbxassetid://10723374172",
	["lucide-file-volume-2"] = "rbxassetid://10723374030",
	["lucide-file-warning"] = "rbxassetid://10723374276",
	["lucide-file-x"] = "rbxassetid://10723374544",
	["lucide-file-x-2"] = "rbxassetid://10723374378",
	["lucide-files"] = "rbxassetid://10723374759",
	["lucide-film"] = "rbxassetid://10723374981",
	["lucide-filter"] = "rbxassetid://10723375128",
	["lucide-fingerprint"] = "rbxassetid://10723375250",
	["lucide-flag"] = "rbxassetid://10723375890",
	["lucide-flag-off"] = "rbxassetid://10723375443",
	["lucide-flag-triangle-left"] = "rbxassetid://10723375608",
	["lucide-flag-triangle-right"] = "rbxassetid://10723375727",
	["lucide-flame"] = "rbxassetid://10723376114",
	["lucide-flashlight"] = "rbxassetid://10723376471",
	["lucide-flashlight-off"] = "rbxassetid://10723376365",
	["lucide-flask-conical"] = "rbxassetid://10734883986",
	["lucide-flask-round"] = "rbxassetid://10723376614",
	["lucide-flip-horizontal"] = "rbxassetid://10723376884",
	["lucide-flip-horizontal-2"] = "rbxassetid://10723376745",
	["lucide-flip-vertical"] = "rbxassetid://10723377138",
	["lucide-flip-vertical-2"] = "rbxassetid://10723377026",
	["lucide-flower"] = "rbxassetid://10747830374",
	["lucide-flower-2"] = "rbxassetid://10723377305",
	["lucide-focus"] = "rbxassetid://10723377537",
	["lucide-folder"] = "rbxassetid://10723387563",
	["lucide-folder-archive"] = "rbxassetid://10723384478",
	["lucide-folder-check"] = "rbxassetid://10723384605",
	["lucide-folder-clock"] = "rbxassetid://10723384731",
	["lucide-folder-closed"] = "rbxassetid://10723384893",
	["lucide-folder-cog"] = "rbxassetid://10723385213",
	["lucide-folder-cog-2"] = "rbxassetid://10723385036",
	["lucide-folder-down"] = "rbxassetid://10723385338",
	["lucide-folder-edit"] = "rbxassetid://10723385445",
	["lucide-folder-heart"] = "rbxassetid://10723385545",
	["lucide-folder-input"] = "rbxassetid://10723385721",
	["lucide-folder-key"] = "rbxassetid://10723385848",
	["lucide-folder-lock"] = "rbxassetid://10723386005",
	["lucide-folder-minus"] = "rbxassetid://10723386127",
	["lucide-folder-open"] = "rbxassetid://10723386277",
	["lucide-folder-output"] = "rbxassetid://10723386386",
	["lucide-folder-plus"] = "rbxassetid://10723386531",
	["lucide-folder-search"] = "rbxassetid://10723386787",
	["lucide-folder-search-2"] = "rbxassetid://10723386674",
	["lucide-folder-symlink"] = "rbxassetid://10723386930",
	["lucide-folder-tree"] = "rbxassetid://10723387085",
	["lucide-folder-up"] = "rbxassetid://10723387265",
	["lucide-folder-x"] = "rbxassetid://10723387448",
	["lucide-folders"] = "rbxassetid://10723387721",
	["lucide-form-input"] = "rbxassetid://10723387841",
	["lucide-forward"] = "rbxassetid://10723388016",
	["lucide-frame"] = "rbxassetid://10723394389",
	["lucide-framer"] = "rbxassetid://10723394565",
	["lucide-frown"] = "rbxassetid://10723394681",
	["lucide-fuel"] = "rbxassetid://10723394846",
	["lucide-function-square"] = "rbxassetid://10723395041",
	["lucide-gamepad"] = "rbxassetid://10723395457",
	["lucide-gamepad-2"] = "rbxassetid://10723395215",
	["lucide-gauge"] = "rbxassetid://10723395708",
	["lucide-gavel"] = "rbxassetid://10723395896",
	["lucide-gem"] = "rbxassetid://10723396000",
	["lucide-ghost"] = "rbxassetid://10723396107",
	["lucide-gift"] = "rbxassetid://10723396402",
	["lucide-gift-card"] = "rbxassetid://10723396225",
	["lucide-git-branch"] = "rbxassetid://10723396676",
	["lucide-git-branch-plus"] = "rbxassetid://10723396542",
	["lucide-git-commit"] = "rbxassetid://10723396812",
	["lucide-git-compare"] = "rbxassetid://10723396954",
	["lucide-git-fork"] = "rbxassetid://10723397049",
	["lucide-git-merge"] = "rbxassetid://10723397165",
	["lucide-git-pull-request"] = "rbxassetid://10723397431",
	["lucide-git-pull-request-closed"] = "rbxassetid://10723397268",
	["lucide-git-pull-request-draft"] = "rbxassetid://10734884302",
	["lucide-glass"] = "rbxassetid://10723397788",
	["lucide-glass-2"] = "rbxassetid://10723397529",
	["lucide-glass-water"] = "rbxassetid://10723397678",
	["lucide-glasses"] = "rbxassetid://10723397895",
	["lucide-globe"] = "rbxassetid://10723404337",
	["lucide-globe-2"] = "rbxassetid://10723398002",
	["lucide-grab"] = "rbxassetid://10723404472",
	["lucide-graduation-cap"] = "rbxassetid://10723404691",
	["lucide-grape"] = "rbxassetid://10723404822",
	["lucide-grid"] = "rbxassetid://10723404936",
	["lucide-grip-horizontal"] = "rbxassetid://10723405089",
	["lucide-grip-vertical"] = "rbxassetid://10723405236",
	["lucide-hammer"] = "rbxassetid://10723405360",
	["lucide-hand"] = "rbxassetid://10723405649",
	["lucide-hand-metal"] = "rbxassetid://10723405508",
	["lucide-hard-drive"] = "rbxassetid://10723405749",
	["lucide-hard-hat"] = "rbxassetid://10723405859",
	["lucide-hash"] = "rbxassetid://10723405975",
	["lucide-haze"] = "rbxassetid://10723406078",
	["lucide-headphones"] = "rbxassetid://10723406165",
	["lucide-heart"] = "rbxassetid://10723406885",
	["lucide-heart-crack"] = "rbxassetid://10723406299",
	["lucide-heart-handshake"] = "rbxassetid://10723406480",
	["lucide-heart-off"] = "rbxassetid://10723406662",
	["lucide-heart-pulse"] = "rbxassetid://10723406795",
	["lucide-help-circle"] = "rbxassetid://10723406988",
	["lucide-hexagon"] = "rbxassetid://10723407092",
	["lucide-highlighter"] = "rbxassetid://10723407192",
	["lucide-history"] = "rbxassetid://10723407335",
	["lucide-home"] = "rbxassetid://10723407389",
	["lucide-hourglass"] = "rbxassetid://10723407498",
	["lucide-ice-cream"] = "rbxassetid://10723414308",
	["lucide-image"] = "rbxassetid://10723415040",
	["lucide-image-minus"] = "rbxassetid://10723414487",
	["lucide-image-off"] = "rbxassetid://10723414677",
	["lucide-image-plus"] = "rbxassetid://10723414827",
	["lucide-import"] = "rbxassetid://10723415205",
	["lucide-inbox"] = "rbxassetid://10723415335",
	["lucide-indent"] = "rbxassetid://10723415494",
	["lucide-indian-rupee"] = "rbxassetid://10723415642",
	["lucide-infinity"] = "rbxassetid://10723415766",
	["lucide-info"] = "rbxassetid://10723415903",
	["lucide-inspect"] = "rbxassetid://10723416057",
	["lucide-italic"] = "rbxassetid://10723416195",
	["lucide-japanese-yen"] = "rbxassetid://10723416363",
	["lucide-joystick"] = "rbxassetid://10723416527",
	["lucide-key"] = "rbxassetid://10723416652",
	["lucide-keyboard"] = "rbxassetid://10723416765",
	["lucide-lamp"] = "rbxassetid://10723417513",
	["lucide-lamp-ceiling"] = "rbxassetid://10723416922",
	["lucide-lamp-desk"] = "rbxassetid://10723417016",
	["lucide-lamp-floor"] = "rbxassetid://10723417131",
	["lucide-lamp-wall-down"] = "rbxassetid://10723417240",
	["lucide-lamp-wall-up"] = "rbxassetid://10723417356",
	["lucide-landmark"] = "rbxassetid://10723417608",
	["lucide-languages"] = "rbxassetid://10723417703",
	["lucide-laptop"] = "rbxassetid://10723423881",
	["lucide-laptop-2"] = "rbxassetid://10723417797",
	["lucide-lasso"] = "rbxassetid://10723424235",
	["lucide-lasso-select"] = "rbxassetid://10723424058",
	["lucide-laugh"] = "rbxassetid://10723424372",
	["lucide-layers"] = "rbxassetid://10723424505",
	["lucide-layout"] = "rbxassetid://10723425376",
	["lucide-layout-dashboard"] = "rbxassetid://10723424646",
	["lucide-layout-grid"] = "rbxassetid://10723424838",
	["lucide-layout-list"] = "rbxassetid://10723424963",
	["lucide-layout-template"] = "rbxassetid://10723425187",
	["lucide-leaf"] = "rbxassetid://10723425539",
	["lucide-library"] = "rbxassetid://10723425615",
	["lucide-life-buoy"] = "rbxassetid://10723425685",
	["lucide-lightbulb"] = "rbxassetid://10723425852",
	["lucide-lightbulb-off"] = "rbxassetid://10723425762",
	["lucide-line-chart"] = "rbxassetid://10723426393",
	["lucide-link"] = "rbxassetid://10723426722",
	["lucide-link-2"] = "rbxassetid://10723426595",
	["lucide-link-2-off"] = "rbxassetid://10723426513",
	["lucide-list"] = "rbxassetid://10723433811",
	["lucide-list-checks"] = "rbxassetid://10734884548",
	["lucide-list-end"] = "rbxassetid://10723426886",
	["lucide-list-minus"] = "rbxassetid://10723426986",
	["lucide-list-music"] = "rbxassetid://10723427081",
	["lucide-list-ordered"] = "rbxassetid://10723427199",
	["lucide-list-plus"] = "rbxassetid://10723427334",
	["lucide-list-start"] = "rbxassetid://10723427494",
	["lucide-list-video"] = "rbxassetid://10723427619",
	["lucide-list-todo"] = "rbxassetid://17376008003",
	["lucide-list-x"] = "rbxassetid://10723433655",
	["lucide-loader"] = "rbxassetid://10723434070",
	["lucide-loader-2"] = "rbxassetid://10723433935",
	["lucide-locate"] = "rbxassetid://10723434557",
	["lucide-locate-fixed"] = "rbxassetid://10723434236",
	["lucide-locate-off"] = "rbxassetid://10723434379",
	["lucide-lock"] = "rbxassetid://10723434711",
	["lucide-log-in"] = "rbxassetid://10723434830",
	["lucide-log-out"] = "rbxassetid://10723434906",
	["lucide-luggage"] = "rbxassetid://10723434993",
	["lucide-magnet"] = "rbxassetid://10723435069",
	["lucide-mail"] = "rbxassetid://10734885430",
	["lucide-mail-check"] = "rbxassetid://10723435182",
	["lucide-mail-minus"] = "rbxassetid://10723435261",
	["lucide-mail-open"] = "rbxassetid://10723435342",
	["lucide-mail-plus"] = "rbxassetid://10723435443",
	["lucide-mail-question"] = "rbxassetid://10723435515",
	["lucide-mail-search"] = "rbxassetid://10734884739",
	["lucide-mail-warning"] = "rbxassetid://10734885015",
	["lucide-mail-x"] = "rbxassetid://10734885247",
	["lucide-mails"] = "rbxassetid://10734885614",
	["lucide-map"] = "rbxassetid://10734886202",
	["lucide-map-pin"] = "rbxassetid://10734886004",
	["lucide-map-pin-off"] = "rbxassetid://10734885803",
	["lucide-maximize"] = "rbxassetid://10734886735",
	["lucide-maximize-2"] = "rbxassetid://10734886496",
	["lucide-medal"] = "rbxassetid://10734887072",
	["lucide-megaphone"] = "rbxassetid://10734887454",
	["lucide-megaphone-off"] = "rbxassetid://10734887311",
	["lucide-meh"] = "rbxassetid://10734887603",
	["lucide-menu"] = "rbxassetid://10734887784",
	["lucide-message-circle"] = "rbxassetid://10734888000",
	["lucide-message-square"] = "rbxassetid://10734888228",
	["lucide-mic"] = "rbxassetid://10734888864",
	["lucide-mic-2"] = "rbxassetid://10734888430",
	["lucide-mic-off"] = "rbxassetid://10734888646",
	["lucide-microscope"] = "rbxassetid://10734889106",
	["lucide-microwave"] = "rbxassetid://10734895076",
	["lucide-milestone"] = "rbxassetid://10734895310",
	["lucide-minimize"] = "rbxassetid://10734895698",
	["lucide-minimize-2"] = "rbxassetid://10734895530",
	["lucide-minus"] = "rbxassetid://10734896206",
	["lucide-minus-circle"] = "rbxassetid://10734895856",
	["lucide-minus-square"] = "rbxassetid://10734896029",
	["lucide-monitor"] = "rbxassetid://10734896881",
	["lucide-monitor-off"] = "rbxassetid://10734896360",
	["lucide-monitor-speaker"] = "rbxassetid://10734896512",
	["lucide-moon"] = "rbxassetid://10734897102",
	["lucide-more-horizontal"] = "rbxassetid://10734897250",
	["lucide-more-vertical"] = "rbxassetid://10734897387",
	["lucide-mountain"] = "rbxassetid://10734897956",
	["lucide-mountain-snow"] = "rbxassetid://10734897665",
	["lucide-mouse"] = "rbxassetid://10734898592",
	["lucide-mouse-pointer"] = "rbxassetid://10734898476",
	["lucide-mouse-pointer-2"] = "rbxassetid://10734898194",
	["lucide-mouse-pointer-click"] = "rbxassetid://10734898355",
	["lucide-move"] = "rbxassetid://10734900011",
	["lucide-move-3d"] = "rbxassetid://10734898756",
	["lucide-move-diagonal"] = "rbxassetid://10734899164",
	["lucide-move-diagonal-2"] = "rbxassetid://10734898934",
	["lucide-move-horizontal"] = "rbxassetid://10734899414",
	["lucide-move-vertical"] = "rbxassetid://10734899821",
	["lucide-music"] = "rbxassetid://10734905958",
	["lucide-music-2"] = "rbxassetid://10734900215",
	["lucide-music-3"] = "rbxassetid://10734905665",
	["lucide-music-4"] = "rbxassetid://10734905823",
	["lucide-navigation"] = "rbxassetid://10734906744",
	["lucide-navigation-2"] = "rbxassetid://10734906332",
	["lucide-navigation-2-off"] = "rbxassetid://10734906144",
	["lucide-navigation-off"] = "rbxassetid://10734906580",
	["lucide-network"] = "rbxassetid://10734906975",
	["lucide-newspaper"] = "rbxassetid://10734907168",
	["lucide-octagon"] = "rbxassetid://10734907361",
	["lucide-option"] = "rbxassetid://10734907649",
	["lucide-outdent"] = "rbxassetid://10734907933",
	["lucide-package"] = "rbxassetid://10734909540",
	["lucide-package-2"] = "rbxassetid://10734908151",
	["lucide-package-check"] = "rbxassetid://10734908384",
	["lucide-package-minus"] = "rbxassetid://10734908626",
	["lucide-package-open"] = "rbxassetid://10734908793",
	["lucide-package-plus"] = "rbxassetid://10734909016",
	["lucide-package-search"] = "rbxassetid://10734909196",
	["lucide-package-x"] = "rbxassetid://10734909375",
	["lucide-paint-bucket"] = "rbxassetid://10734909847",
	["lucide-paintbrush"] = "rbxassetid://10734910187",
	["lucide-paintbrush-2"] = "rbxassetid://10734910030",
	["lucide-palette"] = "rbxassetid://10734910430",
	["lucide-palmtree"] = "rbxassetid://10734910680",
	["lucide-paperclip"] = "rbxassetid://10734910927",
	["lucide-party-popper"] = "rbxassetid://10734918735",
	["lucide-pause"] = "rbxassetid://10734919336",
	["lucide-pause-circle"] = "rbxassetid://10735024209",
	["lucide-pause-octagon"] = "rbxassetid://10734919143",
	["lucide-pen-tool"] = "rbxassetid://10734919503",
	["lucide-pencil"] = "rbxassetid://10734919691",
	["lucide-percent"] = "rbxassetid://10734919919",
	["lucide-person-standing"] = "rbxassetid://10734920149",
	["lucide-phone"] = "rbxassetid://10734921524",
	["lucide-phone-call"] = "rbxassetid://10734920305",
	["lucide-phone-forwarded"] = "rbxassetid://10734920508",
	["lucide-phone-incoming"] = "rbxassetid://10734920694",
	["lucide-phone-missed"] = "rbxassetid://10734920845",
	["lucide-phone-off"] = "rbxassetid://10734921077",
	["lucide-phone-outgoing"] = "rbxassetid://10734921288",
	["lucide-pie-chart"] = "rbxassetid://10734921727",
	["lucide-piggy-bank"] = "rbxassetid://10734921935",
	["lucide-pin"] = "rbxassetid://10734922324",
	["lucide-pin-off"] = "rbxassetid://10734922180",
	["lucide-pipette"] = "rbxassetid://10734922497",
	["lucide-pizza"] = "rbxassetid://10734922774",
	["lucide-plane"] = "rbxassetid://10734922971",
	["lucide-plane-landing"] = "rbxassetid://17376029914",
	["lucide-play"] = "rbxassetid://10734923549",
	["lucide-play-circle"] = "rbxassetid://10734923214",
	["lucide-plus"] = "rbxassetid://10734924532",
	["lucide-plus-circle"] = "rbxassetid://10734923868",
	["lucide-plus-square"] = "rbxassetid://10734924219",
	["lucide-podcast"] = "rbxassetid://10734929553",
	["lucide-pointer"] = "rbxassetid://10734929723",
	["lucide-pound-sterling"] = "rbxassetid://10734929981",
	["lucide-power"] = "rbxassetid://10734930466",
	["lucide-power-off"] = "rbxassetid://10734930257",
	["lucide-printer"] = "rbxassetid://10734930632",
	["lucide-puzzle"] = "rbxassetid://10734930886",
	["lucide-quote"] = "rbxassetid://10734931234",
	["lucide-radio"] = "rbxassetid://10734931596",
	["lucide-radio-receiver"] = "rbxassetid://10734931402",
	["lucide-rectangle-horizontal"] = "rbxassetid://10734931777",
	["lucide-rectangle-vertical"] = "rbxassetid://10734932081",
	["lucide-recycle"] = "rbxassetid://10734932295",
	["lucide-redo"] = "rbxassetid://10734932822",
	["lucide-redo-2"] = "rbxassetid://10734932586",
	["lucide-refresh-ccw"] = "rbxassetid://10734933056",
	["lucide-refresh-cw"] = "rbxassetid://10734933222",
	["lucide-refrigerator"] = "rbxassetid://10734933465",
	["lucide-regex"] = "rbxassetid://10734933655",
	["lucide-repeat"] = "rbxassetid://10734933966",
	["lucide-repeat-1"] = "rbxassetid://10734933826",
	["lucide-reply"] = "rbxassetid://10734934252",
	["lucide-reply-all"] = "rbxassetid://10734934132",
	["lucide-rewind"] = "rbxassetid://10734934347",
	["lucide-rocket"] = "rbxassetid://10734934585",
	["lucide-rocking-chair"] = "rbxassetid://10734939942",
	["lucide-rotate-3d"] = "rbxassetid://10734940107",
	["lucide-rotate-ccw"] = "rbxassetid://10734940376",
	["lucide-rotate-cw"] = "rbxassetid://10734940654",
	["lucide-rss"] = "rbxassetid://10734940825",
	["lucide-ruler"] = "rbxassetid://10734941018",
	["lucide-russian-ruble"] = "rbxassetid://10734941199",
	["lucide-sailboat"] = "rbxassetid://10734941354",
	["lucide-save"] = "rbxassetid://10734941499",
	["lucide-scale"] = "rbxassetid://10734941912",
	["lucide-scale-3d"] = "rbxassetid://10734941739",
	["lucide-scaling"] = "rbxassetid://10734942072",
	["lucide-scan"] = "rbxassetid://10734942565",
	["lucide-scan-face"] = "rbxassetid://10734942198",
	["lucide-scan-line"] = "rbxassetid://10734942351",
	["lucide-scissors"] = "rbxassetid://10734942778",
	["lucide-screen-share"] = "rbxassetid://10734943193",
	["lucide-screen-share-off"] = "rbxassetid://10734942967",
	["lucide-scroll"] = "rbxassetid://10734943448",
	["lucide-search"] = "rbxassetid://10734943674",
	["lucide-send"] = "rbxassetid://10734943902",
	["lucide-separator-horizontal"] = "rbxassetid://10734944115",
	["lucide-separator-vertical"] = "rbxassetid://10734944326",
	["lucide-server"] = "rbxassetid://10734949856",
	["lucide-server-cog"] = "rbxassetid://10734944444",
	["lucide-server-crash"] = "rbxassetid://10734944554",
	["lucide-server-off"] = "rbxassetid://10734944668",
	["lucide-settings"] = "rbxassetid://10734950309",
	["lucide-settings-2"] = "rbxassetid://10734950020",
	["lucide-share"] = "rbxassetid://10734950813",
	["lucide-share-2"] = "rbxassetid://10734950553",
	["lucide-sheet"] = "rbxassetid://10734951038",
	["lucide-shield"] = "rbxassetid://10734951847",
	["lucide-shield-alert"] = "rbxassetid://10734951173",
	["lucide-shield-check"] = "rbxassetid://10734951367",
	["lucide-shield-close"] = "rbxassetid://10734951535",
	["lucide-shield-off"] = "rbxassetid://10734951684",
	["lucide-shirt"] = "rbxassetid://10734952036",
	["lucide-shopping-bag"] = "rbxassetid://10734952273",
	["lucide-shopping-cart"] = "rbxassetid://10734952479",
	["lucide-shovel"] = "rbxassetid://10734952773",
	["lucide-shower-head"] = "rbxassetid://10734952942",
	["lucide-shrink"] = "rbxassetid://10734953073",
	["lucide-shrub"] = "rbxassetid://10734953241",
	["lucide-shuffle"] = "rbxassetid://10734953451",
	["lucide-sidebar"] = "rbxassetid://10734954301",
	["lucide-sidebar-close"] = "rbxassetid://10734953715",
	["lucide-sidebar-open"] = "rbxassetid://10734954000",
	["lucide-sigma"] = "rbxassetid://10734954538",
	["lucide-signal"] = "rbxassetid://10734961133",
	["lucide-signal-high"] = "rbxassetid://10734954807",
	["lucide-signal-low"] = "rbxassetid://10734955080",
	["lucide-signal-medium"] = "rbxassetid://10734955336",
	["lucide-signal-zero"] = "rbxassetid://10734960878",
	["lucide-siren"] = "rbxassetid://10734961284",
	["lucide-skip-back"] = "rbxassetid://10734961526",
	["lucide-skip-forward"] = "rbxassetid://10734961809",
	["lucide-skull"] = "rbxassetid://10734962068",
	["lucide-slack"] = "rbxassetid://10734962339",
	["lucide-slash"] = "rbxassetid://10734962600",
	["lucide-slice"] = "rbxassetid://10734963024",
	["lucide-sliders"] = "rbxassetid://10734963400",
	["lucide-sliders-horizontal"] = "rbxassetid://10734963191",
	["lucide-smartphone"] = "rbxassetid://10734963940",
	["lucide-smartphone-charging"] = "rbxassetid://10734963671",
	["lucide-smile"] = "rbxassetid://10734964441",
	["lucide-smile-plus"] = "rbxassetid://10734964188",
	["lucide-snowflake"] = "rbxassetid://10734964600",
	["lucide-sofa"] = "rbxassetid://10734964852",
	["lucide-sort-asc"] = "rbxassetid://10734965115",
	["lucide-sort-desc"] = "rbxassetid://10734965287",
	["lucide-speaker"] = "rbxassetid://10734965419",
	["lucide-sprout"] = "rbxassetid://10734965572",
	["lucide-square"] = "rbxassetid://10734965702",
	["lucide-star"] = "rbxassetid://10734966248",
	["lucide-star-half"] = "rbxassetid://10734965897",
	["lucide-star-off"] = "rbxassetid://10734966097",
	["lucide-stethoscope"] = "rbxassetid://10734966384",
	["lucide-sticker"] = "rbxassetid://10734972234",
	["lucide-sticky-note"] = "rbxassetid://10734972463",
	["lucide-stop-circle"] = "rbxassetid://10734972621",
	["lucide-stretch-horizontal"] = "rbxassetid://10734972862",
	["lucide-stretch-vertical"] = "rbxassetid://10734973130",
	["lucide-strikethrough"] = "rbxassetid://10734973290",
	["lucide-subscript"] = "rbxassetid://10734973457",
	["lucide-sun"] = "rbxassetid://10734974297",
	["lucide-sun-dim"] = "rbxassetid://10734973645",
	["lucide-sun-medium"] = "rbxassetid://10734973778",
	["lucide-sun-moon"] = "rbxassetid://10734973999",
	["lucide-sun-snow"] = "rbxassetid://10734974130",
	["lucide-sunrise"] = "rbxassetid://10734974522",
	["lucide-sunset"] = "rbxassetid://10734974689",
	["lucide-superscript"] = "rbxassetid://10734974850",
	["lucide-swiss-franc"] = "rbxassetid://10734975024",
	["lucide-switch-camera"] = "rbxassetid://10734975214",
	["lucide-sword"] = "rbxassetid://10734975486",
	["lucide-swords"] = "rbxassetid://10734975692",
	["lucide-syringe"] = "rbxassetid://10734975932",
	["lucide-table"] = "rbxassetid://10734976230",
	["lucide-table-2"] = "rbxassetid://10734976097",
	["lucide-tablet"] = "rbxassetid://10734976394",
	["lucide-tag"] = "rbxassetid://10734976528",
	["lucide-tags"] = "rbxassetid://10734976739",
	["lucide-target"] = "rbxassetid://10734977012",
	["lucide-tent"] = "rbxassetid://10734981750",
	["lucide-terminal"] = "rbxassetid://10734982144",
	["lucide-terminal-square"] = "rbxassetid://10734981995",
	["lucide-text-cursor"] = "rbxassetid://10734982395",
	["lucide-text-cursor-input"] = "rbxassetid://10734982297",
	["lucide-thermometer"] = "rbxassetid://10734983134",
	["lucide-thermometer-snowflake"] = "rbxassetid://10734982571",
	["lucide-thermometer-sun"] = "rbxassetid://10734982771",
	["lucide-thumbs-down"] = "rbxassetid://10734983359",
	["lucide-thumbs-up"] = "rbxassetid://10734983629",
	["lucide-ticket"] = "rbxassetid://10734983868",
	["lucide-timer"] = "rbxassetid://10734984606",
	["lucide-timer-off"] = "rbxassetid://10734984138",
	["lucide-timer-reset"] = "rbxassetid://10734984355",
	["lucide-toggle-left"] = "rbxassetid://10734984834",
	["lucide-toggle-right"] = "rbxassetid://10734985040",
	["lucide-tornado"] = "rbxassetid://10734985247",
	["lucide-toy-brick"] = "rbxassetid://10747361919",
	["lucide-train"] = "rbxassetid://10747362105",
	["lucide-trash"] = "rbxassetid://10747362393",
	["lucide-trash-2"] = "rbxassetid://10747362241",
	["lucide-tree-deciduous"] = "rbxassetid://10747362534",
	["lucide-tree-pine"] = "rbxassetid://10747362748",
	["lucide-trees"] = "rbxassetid://10747363016",
	["lucide-trending-down"] = "rbxassetid://10747363205",
	["lucide-trending-up"] = "rbxassetid://10747363465",
	["lucide-triangle"] = "rbxassetid://10747363621",
	["lucide-trophy"] = "rbxassetid://10747363809",
	["lucide-truck"] = "rbxassetid://10747364031",
	["lucide-tv"] = "rbxassetid://10747364593",
	["lucide-tv-2"] = "rbxassetid://10747364302",
	["lucide-type"] = "rbxassetid://10747364761",
	["lucide-umbrella"] = "rbxassetid://10747364971",
	["lucide-underline"] = "rbxassetid://10747365191",
	["lucide-undo"] = "rbxassetid://10747365484",
	["lucide-undo-2"] = "rbxassetid://10747365359",
	["lucide-unlink"] = "rbxassetid://10747365771",
	["lucide-unlink-2"] = "rbxassetid://10747397871",
	["lucide-unlock"] = "rbxassetid://10747366027",
	["lucide-upload"] = "rbxassetid://10747366434",
	["lucide-upload-cloud"] = "rbxassetid://10747366266",
	["lucide-usb"] = "rbxassetid://10747366606",
	["lucide-user"] = "rbxassetid://10747373176",
	["lucide-user-check"] = "rbxassetid://10747371901",
	["lucide-user-cog"] = "rbxassetid://10747372167",
	["lucide-user-minus"] = "rbxassetid://10747372346",
	["lucide-user-plus"] = "rbxassetid://10747372702",
	["lucide-user-x"] = "rbxassetid://10747372992",
	["lucide-users"] = "rbxassetid://10747373426",
	["lucide-utensils"] = "rbxassetid://10747373821",
	["lucide-utensils-crossed"] = "rbxassetid://10747373629",
	["lucide-venetian-mask"] = "rbxassetid://10747374003",
	["lucide-verified"] = "rbxassetid://10747374131",
	["lucide-vibrate"] = "rbxassetid://10747374489",
	["lucide-vibrate-off"] = "rbxassetid://10747374269",
	["lucide-video"] = "rbxassetid://10747374938",
	["lucide-video-off"] = "rbxassetid://10747374721",
	["lucide-view"] = "rbxassetid://10747375132",
	["lucide-voicemail"] = "rbxassetid://10747375281",
	["lucide-volume"] = "rbxassetid://10747376008",
	["lucide-volume-1"] = "rbxassetid://10747375450",
	["lucide-volume-2"] = "rbxassetid://10747375679",
	["lucide-volume-x"] = "rbxassetid://10747375880",
	["lucide-wheat"] = "rbxassetid://80877624162595",
	["lucide-wallet"] = "rbxassetid://10747376205",
	["lucide-wand"] = "rbxassetid://10747376565",
	["lucide-wand-2"] = "rbxassetid://10747376349",
	["lucide-watch"] = "rbxassetid://10747376722",
	["lucide-waves"] = "rbxassetid://10747376931",
	["lucide-webcam"] = "rbxassetid://10747381992",
	["lucide-wifi"] = "rbxassetid://10747382504",
	["lucide-wifi-off"] = "rbxassetid://10747382268",
	["lucide-wind"] = "rbxassetid://10747382750",
	["lucide-wrap-text"] = "rbxassetid://10747383065",
	["lucide-wrench"] = "rbxassetid://10747383470",
	["lucide-x"] = "rbxassetid://10747384394",
	["lucide-x-circle"] = "rbxassetid://10747383819",
	["lucide-x-octagon"] = "rbxassetid://10747384037",
	["lucide-x-square"] = "rbxassetid://10747384217",
	["lucide-zoom-in"] = "rbxassetid://10747384552",
	["lucide-zoom-out"] = "rbxassetid://10747384679",
	["lucide-cat"] = "rbxassetid://16935650691",
	["lucide-message-circle-question"] = "rbxassetid://16970049192",
	["lucide-webhook"] = "rbxassetid://17320556264",
	["lucide-dumbbell"] = "rbxassetid://18273453053"
}

function Library:GetIcon(Name)
	if Name ~= nil and Icons["lucide-" .. Name] then
		return Icons["lucide-" .. Name]
	end
	return nil
end

local Elements = {}
Elements.__index = Elements
Elements.__namecall = function(Table, Key, ...)
	return Elements[Key](...)
end

for _, ElementComponent in pairs(ElementsTable) do
	Elements["Add" .. ElementComponent.__type] = function(self, Idx, Config)
		local target = self
		if self.Type == "Tab" and self._activeSection then
			target = self._activeSection
		end
		local cfgObj = Config
		local idxArg = Idx
		if type(Idx) == "table" and Config == nil then
			cfgObj = Idx
		end
		if type(cfgObj) == "table" then
			target._nextOrder = (target._nextOrder or 0) + 1
			cfgObj.LayoutOrder = cfgObj.LayoutOrder or target._nextOrder
			cfgObj._owner = target
			local tabRef = target._tab or (target.Type == "Tab" and target or nil)
			cfgObj._context = {
				tabIndex = tabRef and tabRef._tabIndex or target._tabIndex,
				tabName = tabRef and tabRef.Name or target._tabName or "",
				sectionObj = (target.Type == "Section") and target._sectionObj or nil,
				sectionTitle = (target.Type == "Section") and target.Title or "",
			}
		end
		ElementComponent.Container = target.Container
		ElementComponent.Type = target.Type
		ElementComponent.ScrollFrame = target.ScrollFrame
		ElementComponent.Library = Library

		return ElementComponent:New(Idx, Config)
	end
end

Library.Elements = Elements

if RunService:IsStudio() then
	makefolder = function(...) return ... end;
	makefile = function(...) return ... end;
	isfile = function(...) return ... end;
	isfolder = function(...) return ... end;
	readfile = function(...) return ... end;
	writefile = function(...) return ... end;
	listfiles = function (...) return {...} end;
end

local SaveManager = {} do



	SaveManager.Folder = "FluentSettings"


	SaveManager.Ignore = {}


	SaveManager.Parser = {


		Toggle = {


			Save = function(idx, object) 


				return { type = "Toggle", idx = idx, value = object.Value } 


			end,


			Load = function(idx, data)


				if SaveManager.Options[idx] then 


					SaveManager.Options[idx]:SetValue(data.value)


				end


			end,


		},


		Slider = {


			Save = function(idx, object)


				return { type = "Slider", idx = idx, value = tostring(object.Value) }


			end,


			Load = function(idx, data)


				if SaveManager.Options[idx] then 


					SaveManager.Options[idx]:SetValue(data.value)


				end


			end,


		},


		Dropdown = {


			Save = function(idx, object)


				return { type = "Dropdown", idx = idx, value = object.Value, mutli = object.Multi }


			end,


			Load = function(idx, data)


				if SaveManager.Options[idx] then 


					SaveManager.Options[idx]:SetValue(data.value)


				end


			end,


		},


		Colorpicker = {


			Save = function(idx, object)


				return { type = "Colorpicker", idx = idx, value = object.Value:ToHex(), transparency = object.Transparency }


			end,


			Load = function(idx, data)


				if SaveManager.Options[idx] then 


					SaveManager.Options[idx]:SetValueRGB(Color3.fromHex(data.value), data.transparency)


				end


			end,


		},


		Keybind = {


			Save = function(idx, object)


				return { type = "Keybind", idx = idx, mode = object.Mode, key = object.Value }


			end,


			Load = function(idx, data)


				if SaveManager.Options[idx] then 


					SaveManager.Options[idx]:SetValue(data.key, data.mode)


				end


			end,


		},





		Input = {


			Save = function(idx, object)


				return { type = "Input", idx = idx, text = object.Value }


			end,


			Load = function(idx, data)


				if SaveManager.Options[idx] and type(data.text) == "string" then


					SaveManager.Options[idx]:SetValue(data.text)


				end


			end,


		},


	}





	function SaveManager:SetIgnoreIndexes(list)


		for _, key in next, list do


			self.Ignore[key] = true


		end


	end


	function SaveManager:SetFolder(folder)


		self.Folder = folder;


		self:BuildFolderTree()


	end





	function SaveManager:SanitizeName(name)
		if type(name) ~= "string" then
			return nil
		end
		local cleaned = name:gsub("^%s+", ""):gsub("%s+$", "")
		cleaned = cleaned:gsub("[\\/:*?\"<>|%c]+", "_")
		cleaned = cleaned:gsub("_+", "_"):gsub("[%.%s]+$", "")
		if cleaned == "" then
			return nil
		end
		return cleaned
	end

	function SaveManager:Save(name)
		if (not name) then
			return false, "no config file is selected"
		end

		local cleanName = self:SanitizeName(name)
		if not cleanName then
			return false, "invalid config name"
		end

		self:BuildFolderTree()

		local fullPath = self.Folder .. "/" .. cleanName .. ".json"
		local data = {
			objects = {}
		}

		for idx, option in next, SaveManager.Options do
			if self.Parser[option.Type] and not self.Ignore[idx] then
				table.insert(data.objects, self.Parser[option.Type].Save(idx, option))
			end
		end

		local success, encoded = pcall(httpService.JSONEncode, httpService, data)
		if not success then
			return false, "failed to encode data"
		end

		local okWrite, writeErr = pcall(writefile, fullPath, encoded)
		if not okWrite and cleanName:find("[^%z\1-\127]") then
			local asciiName = cleanName:gsub("[^%w%-%._ ]", "_"):gsub("%s+", "_"):gsub("_+", "_"):gsub("^[_%.]+", ""):gsub("[_%.]+$", "")
			if asciiName == "" then
				asciiName = "config"
			end
			local asciiPath = self.Folder .. "/" .. asciiName .. ".json"
			local okAscii, asciiErr = pcall(writefile, asciiPath, encoded)
			if okAscii then
				return true, asciiName
			end
			writeErr = asciiErr
		end
		if not okWrite then
			return false, "unable to write config file: " .. tostring(writeErr)
		end

		return true, cleanName
	end





	if not RunService:IsStudio() then


		function SaveManager:Load(name)
			if (not name) or type(name) ~= "string" then
				return false, "no config file is selected"
			end

			local trimmed = name:gsub("^%s+", ""):gsub("%s+$", "")
			if trimmed == "" then
				return false, "no config file is selected"
			end

			local file = self.Folder .. "/" .. trimmed .. ".json"
			local okEx, exists = pcall(isfile, file)
			if not okEx or not exists then
				local cleanName = self:SanitizeName(trimmed)
				if cleanName then
					local altFile = self.Folder .. "/" .. cleanName .. ".json"
					local okAlt, altExists = pcall(isfile, altFile)
					if okAlt and altExists then
						file = altFile
						exists = true
					end
				end
			end
			if not exists then return false, "Create Config Save File" end

			local okRd, raw = pcall(readfile, file)
			if not okRd or type(raw) ~= "string" then
				return false, "unable to read config file"
			end

			local success, decoded = pcall(httpService.JSONDecode, httpService, raw)
			if not success or type(decoded) ~= "table" or type(decoded.objects) ~= "table" then return false, "decode error" end





			for _, option in next, decoded.objects do


				if self.Parser[option.type] and not self.Ignore[option.idx] then


					task.spawn(function() self.Parser[option.type].Load(option.idx, option) end)


				end


			end





			Fluent.SettingLoaded = true





			return true, decoded


		end


	end





	SaveManager.IgnoreThemeSettings = function(self)


		self:SetIgnoreIndexes({ 


			"InterfaceTheme", "AcrylicToggle", "TransparentToggle", "MenuKeybind"


		})


	end





	function SaveManager:BuildFolderTree()
		local folderStr = tostring(self.Folder or "FluentSettings"):gsub("\\", "/"):gsub("^/+", ""):gsub("/+$", "")
		if folderStr == "" then return end
		local parts = folderStr:split("/")
		local cur = ""
		for i = 1, #parts do
			local seg = parts[i]
			if seg ~= "" then
				cur = (cur == "") and seg or (cur .. "/" .. seg)
				local okChk, exists = pcall(isfolder, cur)
				if not okChk or not exists then
					pcall(makefolder, cur)
				end
			end
		end
	end

	function SaveManager:RefreshConfigList()
		self:BuildFolderTree()
		local okList, list = pcall(listfiles, self.Folder)
		if not okList or type(list) ~= "table" then
			okList, list = pcall(listfiles, self.Folder .. "/")
		end
		if not okList or type(list) ~= "table" then
			return {}
		end

		local out = {}
		for i = 1, #list do
			local file = list[i]
			if type(file) == "string" and file:sub(-5) == ".json" then
				local pos = file:find(".json", 1, true)
				local start = pos
				local char = file:sub(pos, pos)
				while char ~= "/" and char ~= "\\" and char ~= "" do
					pos = pos - 1
					char = file:sub(pos, pos)
				end
				if char == "/" or char == "\\" then
					local name = file:sub(pos + 1, start - 1)
					if name ~= "options" then
						table.insert(out, name)
					end
				end
			end
		end

		return out
	end





	function SaveManager:SetLibrary(library)


		self.Library = library


		self.Options = library.Options


	end





	if not RunService:IsStudio() then


		function SaveManager:LoadAutoloadConfig()
			local autoPath = self.Folder .. "/autoload.txt"
			local okEx, exists = pcall(isfile, autoPath)
			if okEx and exists then
				local okRd, name = pcall(readfile, autoPath)
				if not okRd or type(name) ~= "string" then
					return
				end
				name = name:gsub("^%s+", ""):gsub("%s+$", "")
				if name == "" then
					return
				end

				local success, err = self:Load(name)


				if not success then


					return self.Library:Notify({


						Title = "Interface",


						Content = "Config loader",


						SubContent = "Failed to load autoload config: " .. err,


						Duration = 7


					})


				end





				self.Library:Notify({


					Title = "Interface",


					Content = "Config loader",


					SubContent = string.format("Auto loaded config %q", name),


					Duration = 7


				})


			end


		end


	end





	function SaveManager:BuildConfigSection(tab)


		assert(self.Library, "Must set SaveManager.Library")





		local section = tab:AddSection("Configuration", "settings")





		section:AddInput("SaveManager_ConfigName",    { Title = "Config name" })


		section:AddDropdown("SaveManager_ConfigList", { Title = "Config list", Values = self:RefreshConfigList(), AllowNull = true })





		section:AddButton({


			Title = "Create config",


			Callback = function()


				local name = SaveManager.Options.SaveManager_ConfigName.Value





				if name:gsub(" ", "") == "" then 


					return self.Library:Notify({


						Title = "Interface",


						Content = "Config loader",


						SubContent = "Invalid config name (empty)",


						Duration = 7


					})


				end





				local success, errOrName = self:Save(name)


				if not success then


					return self.Library:Notify({


						Title = "Interface",


						Content = "Config loader",


						SubContent = "Failed to save config: " .. tostring(errOrName),


						Duration = 7


					})


				end





				self.Library:Notify({


					Title = "Interface",


					Content = "Config loader",


					SubContent = string.format("Created config %q", tostring(errOrName or name)),


					Duration = 7


				})





				SaveManager.Options.SaveManager_ConfigList:SetValues(self:RefreshConfigList())


				SaveManager.Options.SaveManager_ConfigList:SetValue(nil)


			end


		})





		section:AddButton({Title = "Load config", Callback = function()


			local name = SaveManager.Options.SaveManager_ConfigList.Value





			local success, err = self:Load(name)


			if not success then


				return self.Library:Notify({


					Title = "Interface",


					Content = "Config loader",


					SubContent = "Failed to load config: " .. err,


					Duration = 7


				})


			end





			self.Library:Notify({


				Title = "Interface",


				Content = "Config loader",


				SubContent = string.format("Loaded config %q", name),


				Duration = 7


			})


		end})





		section:AddButton({Title = "Save config", Callback = function()


			local name = SaveManager.Options.SaveManager_ConfigList.Value





			local success, errOrName = self:Save(name)


			if not success then


				return self.Library:Notify({


					Title = "Interface",


					Content = "Config loader",


					SubContent = "Failed to overwrite config: " .. tostring(errOrName),


					Duration = 7


				})


			end





			self.Library:Notify({


				Title = "Interface",


				Content = "Config loader",


				SubContent = string.format("Overwrote config %q", tostring(errOrName or name)),


				Duration = 7


			})


		end})





		section:AddButton({Title = "Refresh list", Callback = function()


			SaveManager.Options.SaveManager_ConfigList:SetValues(self:RefreshConfigList())


			SaveManager.Options.SaveManager_ConfigList:SetValue(nil)


		end})





		local AutoloadButton


		AutoloadButton = section:AddButton({Title = "Set as autoload", Description = "Current autoload config: none", Callback = function()
			local name = SaveManager.Options.SaveManager_ConfigList.Value
			if type(name) ~= "string" or name:gsub("%s+", "") == "" then
				return self.Library:Notify({
					Title = "Interface",
					Content = "Config loader",
					SubContent = "No config selected",
					Duration = 5
				})
			end
			self:BuildFolderTree()
			local okWr, wrErr = pcall(writefile, self.Folder .. "/autoload.txt", name)
			if not okWr then
				return self.Library:Notify({
					Title = "Interface",
					Content = "Config loader",
					SubContent = "Failed to set autoload: " .. tostring(wrErr),
					Duration = 7
				})
			end
			AutoloadButton:SetDesc("Current autoload config: " .. name)
			self.Library:Notify({
				Title = "Interface",
				Content = "Config loader",
				SubContent = string.format("Set %q to auto load", name),
				Duration = 7
			})
		end})

		local okAuto, autoExists = pcall(isfile, self.Folder .. "/autoload.txt")
		if okAuto and autoExists then
			local okName, name = pcall(readfile, self.Folder .. "/autoload.txt")
			if okName and type(name) == "string" and name ~= "" then
				AutoloadButton:SetDesc("Current autoload config: " .. name)
			end
		end





		SaveManager:SetIgnoreIndexes({ "SaveManager_ConfigList", "SaveManager_ConfigName" })


	end





	if not RunService:IsStudio() then


		SaveManager:BuildFolderTree()


	end


end





local InterfaceManager = {} do


	InterfaceManager.Folder = "FluentSettings"


	InterfaceManager.Settings = {
		Theme = "Beecon",
		UIScale = "Auto",
		Language = "English",
		Acrylic = false,
		Transparency = true,
		MenuKeybind = "M"
	}





	function InterfaceManager:SetTheme(name)


		InterfaceManager.Settings.Theme = name


	end





	function InterfaceManager:SetFolder(folder)


		self.Folder = folder;


		self:BuildFolderTree()


	end





	function InterfaceManager:SetLibrary(library)


		self.Library = library


	end





	function InterfaceManager:BuildFolderTree()
		local folderStr = tostring(self.Folder or "FluentSettings"):gsub("\\", "/"):gsub("^/+", ""):gsub("/+$", "")
		if folderStr == "" then return end
		local parts = folderStr:split("/")
		local cur = ""
		for idx = 1, #parts do
			local seg = parts[idx]
			if seg ~= "" then
				cur = (cur == "") and seg or (cur .. "/" .. seg)
				local okChk, exists = pcall(isfolder, cur)
				if not okChk or not exists then
					pcall(makefolder, cur)
				end
			end
		end
	end

	function InterfaceManager:SaveSettings()
		self:BuildFolderTree()
		local okEnc, encoded = pcall(httpService.JSONEncode, httpService, InterfaceManager.Settings)
		if okEnc and type(encoded) == "string" then
			pcall(writefile, self.Folder .. "/options.json", encoded)
		end
	end

	function InterfaceManager:LoadSettings()
		local path = self.Folder .. "/options.json"
		local okEx, exists = pcall(isfile, path)
		if okEx and exists then
			local okRd, data = pcall(readfile, path)
			if not okRd or type(data) ~= "string" then return end
			local success, decoded = false, nil
			if not RunService:IsStudio() then
				success, decoded = pcall(httpService.JSONDecode, httpService, data)
			end
			if success and type(decoded) == "table" then
				for i, v in next, decoded do
					InterfaceManager.Settings[i] = v
				end
			end
		end
	end


	function InterfaceManager:BuildInterfaceSection(tab)


		assert(self.Library, "Must set InterfaceManager.Library")


		local Library = self.Library


		local Settings = InterfaceManager.Settings





		InterfaceManager:LoadSettings()





		local section = tab:AddSection("Interface", "monitor")


		local InterfaceTheme = section:AddDropdown("InterfaceTheme", {


			Title = "Theme",


			Description = "Changes the interface theme.",


			Values = Library.Themes,


			Default = self.Library.Theme,


			Callback = function(Value)


				Library:SetTheme(Value)


				Settings.Theme = Value


				InterfaceManager:SaveSettings()


			end


		})





		if type(Settings.Theme) == "string" and table.find(Library.Themes, Settings.Theme) then
			InterfaceTheme:SetValue(Settings.Theme)
		end

		local UIScaleChoices = { "Auto", "65%", "75%", "85%", "95%", "100%", "110%" }
		local InterfaceUIScale = section:AddDropdown("InterfaceUIScale", {
			Title = "UI Scale",
			Description = "Auto-fits small/mobile screens or sets a custom window scale.",
			Values = UIScaleChoices,
			Default = Settings.UIScale or "Auto",
			Callback = function(Value)
				Library:SetUIScale(Value)
				Settings.UIScale = Value
				InterfaceManager:SaveSettings()
			end
		})
		if Settings.UIScale ~= nil and table.find(UIScaleChoices, Settings.UIScale) then
			InterfaceUIScale:SetValue(Settings.UIScale)
		end

		local LanguageChoices = Library.Languages or { "English" }
		local InterfaceLanguage = section:AddDropdown("InterfaceLanguage", {
			Title = "Language",
			Description = "Changes the display language of the interface.",
			Values = LanguageChoices,
			Default = Settings.Language or "English",
			Callback = function(Value)
				if Library._settingLanguage then
					local _, dispName = Library:NormalizeLanguage(Value)
					Settings.Language = dispName
					InterfaceManager:SaveSettings()
					return
				end
				local _, dispName = Library:SetLanguage(Value)
				Settings.Language = dispName
				InterfaceManager:SaveSettings()
			end
		})
		if Library.OnLanguageChanged then
			Library:OnLanguageChanged(function(code, _, dispName)
				Settings.Language = dispName
				if InterfaceLanguage and InterfaceLanguage.Value ~= dispName and table.find(LanguageChoices, dispName) then
					pcall(function() InterfaceLanguage:SetValue(dispName) end)
				end
			end)
		end
		if Settings.Language ~= nil then
			local _, initDisp = Library:NormalizeLanguage(Settings.Language)
			if table.find(LanguageChoices, initDisp) then
				InterfaceLanguage:SetValue(initDisp)
			end
		end

		if Settings.AutoTranslate == nil then
			Settings.AutoTranslate = true
		end
		Library.AutoTranslate = (Settings.AutoTranslate ~= false)

		section:AddToggle("InterfaceAutoTranslate", {
			Title = "Auto Translate",
			Description = "Automatically translates unknown text via Google Translate and caches it locally.",
			Default = (Settings.AutoTranslate ~= false),
			Callback = function(Value)
				Library.AutoTranslate = (Value == true)
				Settings.AutoTranslate = (Value == true)
				InterfaceManager:SaveSettings()
				if Value == true and (Library.LanguageCode or "en") ~= "en" then
					Library._translateCache = {}
					Library._translateCacheCount = 0
					refreshAllTranslatables()
				end
			end
		})





		if Library.UseAcrylic and not Mobile then


			section:AddToggle("AcrylicToggle", {


				Title = "Acrylic",


				Description = "The blurred background requires graphic quality 8+",


				Default = Settings.Acrylic,


				Callback = function(Value)


					Library:ToggleAcrylic(Value)


					Settings.Acrylic = Value


					InterfaceManager:SaveSettings()


				end


			})


		elseif Mobile then


			Settings.Acrylic = false


		end





		section:AddSlider("WindowTransparency", {


			Title = "Window Transparency",


			Description = "Adjusts the window transparency.",


			Default = 1,


			Min = 0,


			Max = 3,


			Rounding = 1,


			Callback = function(Value)


				Library:SetWindowTransparency(Value)


			end


		})








		local MenuKeybind = section:AddKeybind("MenuKeybind", { Title = "Minimize Bind", Default = Library.MinimizeKey.Name or Settings.MenuKeybind })


		MenuKeybind:OnChanged(function()


			Settings.MenuKeybind = MenuKeybind.Value


			InterfaceManager:SaveSettings()


		end)


		Library.MinimizeKeybind = MenuKeybind


	end


end





Library.CreateWindow = function(self, Config)


	assert(Config.Title, "Window - Missing Title")





	if Library.Window then


		print("You cannot create more than one window.")


		return


	end





	Library.MinimizeKey = Config.MinimizeKey or Enum.KeyCode.LeftControl


	Library.UseAcrylic = Config.Acrylic or false


	Library.Acrylic = Config.Acrylic or false


	Library.Theme = Config.Theme or "Beecon"

	if Config.BackgroundTransparency == nil then
		Config.BackgroundTransparency = 0.04
	end





	if Config.Acrylic then


		Acrylic.init()


	end





	local Icon = Config.Icon


	if not fischbypass then 


		if Library:GetIcon(Icon) then


			Icon = Library:GetIcon(Icon)


		end





		if Icon == "" or Icon == nil then


			Icon = nil


		end


	end





	local Window = Components.Window({


		Parent = GUI,


		Size = Config.Size,


		Title = Config.Title,


		Icon = Icon,


		Image = Config.Image,


		BackgroundImage = Config.BackgroundImage,


		BackgroundTransparency = Config.BackgroundTransparency,


		BackgroundImageTransparency = Config.BackgroundImageTransparency,


		SubTitle = Config.SubTitle,


		TabWidth = Config.TabWidth,

		DropdownsOutsideWindow = Config.DropdownsOutsideWindow,


		Search = Config.Search,


		UserInfoTitle = Config.UserInfoTitle,


		UserInfo = Config.UserInfo,


		UserInfoTop = Config.UserInfoTop,


		UserInfoSubtitle = Config.UserInfoSubtitle,


		UserInfoSubtitleColor = Config.UserInfoSubtitleColor,


	})





	Library.Window = Window


	table.insert(Library.Windows, Window)


	InterfaceManager:SetTheme(Config.Theme)


	Library:SetTheme(Config.Theme)





	return Window


end





function Library:CreateMinimizer(Config)


	Config = Config or {}


	if self.Minimizer and self.Minimizer.Parent then


		return self.Minimizer


	end





	local parentGui = Library.GUI or GUI


	if parentGui then parentGui.DisplayOrder = 1000 end


	local isMobile = Mobile and true or false





	local iconAsset = "rbxassetid://10734897102"


	if type(Config.Icon) == "string" and Config.Icon ~= "" then


		pcall(function()


			local resolved = Library:GetIcon(Config.Icon)


			if resolved then


				iconAsset = resolved


			elseif string.match(Config.Icon, "^rbxassetid://%d+$") then


				iconAsset = Config.Icon


			end


		end)


	end





	local useAcrylic = (Config.Acrylic == true)





	local cornerRadius = tonumber(Config.Corner)


	local backgroundTransparency = (typeof(Config.Transparency) == "number") and math.clamp(Config.Transparency, 0, 1) or 0


	local draggableWhole = (Config.Draggable == true)





	local holder


	local function createButton(isDesktop)


		return New("TextButton", {


			Name = "MinimizeButton",


			Size = UDim2.new(1, 0, 1, 0),


			BorderSizePixel = 0,


			BackgroundTransparency = backgroundTransparency or 0,


			AutoButtonColor = true,


			ThemeTag = {


				BackgroundColor3 = "Element",


			},


		}, {


			New("UICorner", { CornerRadius = UDim.new(0, cornerRadius or (isDesktop and 14 or 12)) }),


			New("UIStroke", {


				ApplyStrokeMode = Enum.ApplyStrokeMode.Border,


				Transparency = isDesktop and 0.6 or 0.7,


				Thickness = isDesktop and 2 or 1.5,


				ThemeTag = {


					Color = "ElementBorder",


				},


			}),


			New("ImageLabel", {


				Name = "Icon",


				Image = iconAsset,


				Size = UDim2.new(0.8, 0, 0.8, 0),


				Position = UDim2.new(0.5, 0, 0.5, 0),


				AnchorPoint = Vector2.new(0.5, 0.5),


				BackgroundTransparency = 1,


				ThemeTag = {


					ImageColor3 = "Text",


				},


			}, {


				New("UIAspectRatioConstraint", { AspectRatio = 1, AspectType = Enum.AspectType.FitWithinMaxSize }),


				New("UICorner", { CornerRadius = UDim.new(0, 0) })


			}),





		})


	end





	if isMobile then


		holder = New("Frame", {


			Name = "FluentMinimizer",


			Parent = parentGui,


			Size = Config.Size or UDim2.fromOffset(36, 36),


			Position = Config.Position or UDim2.new(0.45, 0, 0.025, 0),


			BackgroundTransparency = 1,


			ZIndex = 999999999,


			Visible = (Config.Visible ~= false),


		})


	else


		holder = New("Frame", {


			Name = "FluentMinimizer",


			Parent = parentGui,


			Size = Config.Size or UDim2.fromOffset(36, 36),


			Position = Config.Position or UDim2.new(0, 300, 0, 20),


			BackgroundTransparency = 1,


			ZIndex = 999999999,


			Visible = (Config.Visible ~= false),


		})


	end





	if useAcrylic then


		local miniAcrylic = Acrylic.AcrylicPaint()


		miniAcrylic.Frame.Parent = holder


		miniAcrylic.Frame.Size = UDim2.fromScale(1, 1)


		pcall(function() miniAcrylic.AddParent(holder) end)





		local desiredCorner = UDim.new(0, cornerRadius or 0)


		pcall(function()


			for _, descendant in ipairs(miniAcrylic.Frame:GetDescendants()) do


				if descendant.ClassName == "UICorner" then


					descendant.CornerRadius = desiredCorner


				elseif descendant.ClassName == "ImageLabel" then


					descendant.Size = UDim2.fromScale(1, 1)


					descendant.Position = UDim2.new(0.5, 0, 0.5, 0)


					descendant.AnchorPoint = Vector2.new(0.5, 0.5)


				end


			end


		end)


		self.MinimizerAcrylic = miniAcrylic


	end





	local btnInstance = createButton(not isMobile)


	btnInstance.Parent = holder


	btnInstance.ZIndex = (holder.ZIndex or 0) + 1





	local button = holder:FindFirstChildOfClass("TextButton")


	if button then


		local isDragging = false


		local dragStart, dragOffset





		if draggableWhole then


			Creator.AddSignal(button.InputBegan, function(Input)


				if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then


					isDragging = true


					local pos = Input.Position


					dragStart = Vector2.new(pos.X, pos.Y)


					dragOffset = holder.Position


					local conn


					conn = Input.Changed:Connect(function()


						if Input.UserInputState == Enum.UserInputState.End then


							isDragging = false


							dragStart = nil


							dragOffset = nil


							conn:Disconnect()


						end


					end)


				end


			end)





			Creator.AddSignal(RunService.Heartbeat, function()


				if isDragging and dragStart and dragOffset and holder and holder.Parent then


					local mouse = LocalPlayer:GetMouse()


					local current = Vector2.new(mouse.X, mouse.Y)


					local delta = current - dragStart


					local newX = dragOffset.X.Offset + delta.X


					local newY = dragOffset.Y.Offset + delta.Y


					local viewport = workspace.Camera.ViewportSize


					local size = holder.AbsoluteSize


					if newX < 0 then newX = 0 end


					if newY < 0 then newY = 0 end


					if newX > viewport.X - size.X then newX = viewport.X - size.X end


					if newY > viewport.Y - size.Y then newY = viewport.Y - size.Y end


					holder.Position = UDim2.new(0, newX, 0, newY)


				end


			end)


		end





		AddSignal(button.MouseButton1Click, function()


			task.wait(0.1)


			if not isDragging and Library.Window then


				Library.Window:Minimize()


			end


		end)


	end











	self.Minimizer = holder


	return holder


end





function Library:SetTheme(Value)


	if Library.Window and table.find(Library.Themes, Value) then


		Library.Theme = Value


		Creator.UpdateTheme()





		if Value == "Glass" then


			Library:SetWindowTransparency(0.9)


		end


	end


end





function Library:Destroy()


	if Library.Window then


		Library.Unloaded = true


		if Library.UseAcrylic and Library.Window.AcrylicPaint and Library.Window.AcrylicPaint.Model then
			pcall(function() Library.Window.AcrylicPaint.Model:Destroy() end)
		end


		Creator.Disconnect()


		Library.GUI:Destroy()


	end


end





function Library:ToggleAcrylic(Value)


	if Library.Window then


		if Library.UseAcrylic then


			Library.Acrylic = Value


			if Library.Window.AcrylicPaint and Library.Window.AcrylicPaint.Model then


				Library.Window.AcrylicPaint.Model.Transparency = Value and 0.95 or 1


			end


		end


	end


end





function Library:ToggleTransparency(Value)


	if Library.Window then


		Library.Window.AcrylicPaint.Frame.Background.BackgroundTransparency = Value and 0.35 or 0


	end


end


function Library:SetWindowTransparency(Value)
	if Library.Window then
		Value = math.clamp(Value, 0, 3)
		local bgFrame = Library.Window.AcrylicPaint and Library.Window.AcrylicPaint.Frame
		if bgFrame and bgFrame:FindFirstChild("Background") then
			bgFrame.Background.BackgroundTransparency = math.clamp(Value * 0.25, 0, 0.9)
		end
		if Library.UseAcrylic and Library.Window.AcrylicPaint and Library.Window.AcrylicPaint.Model then
			if Library.Theme == "Glass" then
				local glassTransparency = 0.8 + (Value * 0.05)
				if Value > 1 then
					glassTransparency = 0.85 + ((Value - 1) * 0.04)
				end
				if Value > 2 then
					glassTransparency = 0.93 + ((Value - 2) * 0.04)
				end
				Library.Window.AcrylicPaint.Model.Transparency = math.min(glassTransparency, 0.99)
				local backgroundTransparency = 0.7 + (Value * 0.08)
				if Value > 1 then
					backgroundTransparency = 0.78 + ((Value - 1) * 0.07)
				end
				if Value > 2 then
					backgroundTransparency = 0.85 + ((Value - 2) * 0.1)
				end
				bgFrame.Background.BackgroundTransparency = math.min(backgroundTransparency, 0.99)
				Library.NotificationTransparency = Value
				for _, notification in pairs(Library.ActiveNotifications or {}) do
					if notification and notification.ApplyTransparency then
						notification:ApplyTransparency()
					end
				end
			else
				Library.Window.AcrylicPaint.Model.Transparency = 0.98
				bgFrame.Background.BackgroundTransparency = Value * 0.3
			end
		end
	end
end





function Library:Notify(Config)
	if type(Config) == "table" and Library.Translate then
		local copyCfg = {}
		for k, v in pairs(Config) do
			copyCfg[k] = v
		end
		if copyCfg.Title ~= nil then
			copyCfg.Title = Library:Translate(copyCfg.Title)
		end
		if copyCfg.Content ~= nil then
			copyCfg.Content = Library:Translate(copyCfg.Content)
		end
		if copyCfg.SubContent ~= nil then
			copyCfg.SubContent = Library:Translate(copyCfg.SubContent)
		end
		return NotificationModule:New(copyCfg)
	end
	return NotificationModule:New(Config)
end





if getgenv then
	getgenv().Fluent = Library
	getgenv().BeeconUI = Library
else
	Fluent = Library
	BeeconUI = Library
end





local MinimizeButton = New("TextButton", {


	BackgroundColor3 = Color3.fromRGB(25, 25, 30),


	Size = UDim2.new(1, 0, 1, 0),


	BorderSizePixel = 0,


	BackgroundTransparency = 0.05, 


}, {


	New("UICorner", {


		CornerRadius = UDim.new(0, 14),


	}),


	New("UIGradient", {


		Color = ColorSequence.new{


			ColorSequenceKeypoint.new(0, Color3.fromRGB(40, 40, 50)),


			ColorSequenceKeypoint.new(1, Color3.fromRGB(20, 20, 25))


		},


		Rotation = 45,


	}),


	New("UIStroke", {


		ApplyStrokeMode = Enum.ApplyStrokeMode.Border,


		Color = Color3.fromRGB(100, 150, 255),


		Transparency = 0.6,


		Thickness = 2,


	}),


	New("Frame", {


		BackgroundColor3 = Color3.fromRGB(100, 150, 255),


		BackgroundTransparency = 0.9,


		Size = UDim2.new(1, -6, 1, -6),


		Position = UDim2.new(0, 3, 0, 3),


		BorderSizePixel = 0,


	}, {


		New("UICorner", {


			CornerRadius = UDim.new(0, 11),


		}),


	}),


	New("Frame", {


		BackgroundColor3 = Color3.fromRGB(255, 255, 255),


		BackgroundTransparency = 0.94,


		Size = UDim2.new(0.7, 0, 0.3, 0),


		Position = UDim2.new(0.15, 0, 0.1, 0),


		BorderSizePixel = 0,


	}, {


		New("UICorner", {


			CornerRadius = UDim.new(0, 8),


		}),


	}),


	New("ImageLabel", {


		Image = "rbxassetid://10734897102",


		Size = UDim2.new(0.8, 0, 0.8, 0),


		Position = UDim2.new(0.5, 0, 0.5, 0),


		AnchorPoint = Vector2.new(0.5, 0.5),


		BackgroundTransparency = 1,


		ImageColor3 = Color3.fromRGB(255, 255, 255),


		ImageTransparency = 0.1,


	}, {


		New("UIAspectRatioConstraint", {


			AspectRatio = 1,


			AspectType = Enum.AspectType.FitWithinMaxSize,


		})


	})


})





local MobileMinimizeButton = New("TextButton", {


	BackgroundColor3 = Color3.fromRGB(25, 25, 30),


	Size = UDim2.new(1, 0, 1, 0),


	BorderSizePixel = 0,


	BackgroundTransparency = 0.05,


}, {


	New("UICorner", {


		CornerRadius = UDim.new(0, 12),


	}),


	New("UIGradient", {


		Color = ColorSequence.new{


			ColorSequenceKeypoint.new(0, Color3.fromRGB(40, 40, 50)),


			ColorSequenceKeypoint.new(1, Color3.fromRGB(20, 20, 25))


		},


		Rotation = 45,


	}),


	New("UIStroke", {


		ApplyStrokeMode = Enum.ApplyStrokeMode.Border,


		Color = Color3.fromRGB(100, 150, 255),


		Transparency = 0.7,


		Thickness = 1.5,


	}),


	New("Frame", {


		BackgroundColor3 = Color3.fromRGB(100, 150, 255),


		BackgroundTransparency = 0.92,


		Size = UDim2.new(1, -4, 1, -4),


		Position = UDim2.new(0, 2, 0, 2),


		BorderSizePixel = 0,


	}, {


		New("UICorner", {


			CornerRadius = UDim.new(0, 10),


		}),


	}),


	New("ImageLabel", {


		Image = "rbxassetid://10734897102",


		Size = UDim2.new(0.8, 0, 0.8, 0),


		Position = UDim2.new(0.5, 0, 0.5, 0),


		AnchorPoint = Vector2.new(0.5, 0.5),


		BackgroundTransparency = 1,


		ImageColor3 = Color3.fromRGB(255, 255, 255),


		ImageTransparency = 0.1,


	}, {


		New("UIAspectRatioConstraint", {


			AspectRatio = 1,


			AspectType = Enum.AspectType.FitWithinMaxSize,


		})


	})


})





local Minimizer





local isDragging = false


local dragStart = nil


local dragOffset = nil





Creator.AddSignal(MinimizeButton.InputBegan, function(Input)


	if Input.UserInputType == Enum.UserInputType.MouseButton1 then


		isDragging = true


		dragStart = Vector2.new(Input.Position.X, Input.Position.Y)


		dragOffset = (Library.Minimizer or Minimizer).Position





		local connection


		connection = Input.Changed:Connect(function()


			if Input.UserInputState == Enum.UserInputState.End then


				isDragging = false


				dragStart = nil


				dragOffset = nil


				connection:Disconnect()


			end


		end)


	end


end)





Creator.AddSignal(MobileMinimizeButton.InputBegan, function(Input)


	if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then


		isDragging = true


		dragStart = Vector2.new(Input.Position.X, Input.Position.Y)


		dragOffset = (Library.Minimizer or Minimizer).Position


		local connection


		connection = Input.Changed:Connect(function()


			if Input.UserInputState == Enum.UserInputState.End then


				isDragging = false


				dragStart = nil


				dragOffset = nil


				connection:Disconnect()


			end


		end)


	end


end)





local debugCount = 0


Creator.AddSignal(RunService.Heartbeat, function()


	local activeMin = Library.Minimizer or Minimizer


	if isDragging and dragStart and dragOffset and activeMin and activeMin.Parent then


		debugCount = debugCount + 1


		if debugCount % 30 == 1 then


		end


		local Mouse = game:GetService("Players").LocalPlayer:GetMouse()


		local currentMousePos = Vector2.new(Mouse.X, Mouse.Y)


		local delta = currentMousePos - dragStart


		local newX = dragOffset.X.Offset + delta.X


		local newY = dragOffset.Y.Offset + delta.Y


		local viewportSize = workspace.Camera.ViewportSize


		local minimizerSize = activeMin.AbsoluteSize





		if newX < 0 then newX = 0 end


		if newY < 0 then newY = 0 end


		if newX > viewportSize.X - minimizerSize.X then 


			newX = viewportSize.X - minimizerSize.X 


		end


		if newY > viewportSize.Y - minimizerSize.Y then 


			newY = viewportSize.Y - minimizerSize.Y 


		end


		activeMin.Position = UDim2.new(0, newX, 0, newY)


	end


end)





AddSignal(MinimizeButton.MouseButton1Click, function()


	task.wait(0.1)


	if not isDragging then


		Library.Window:Minimize()


	end


end)





AddSignal(MobileMinimizeButton.MouseButton1Click, function()


	task.wait(0.1)


	if not isDragging then


		Library.Window:Minimize()


	end


end)

    

if RunService:IsStudio() then task.wait(0.01) end
return Library, SaveManager, InterfaceManager, Mobile
