--依旧外国佬做的

local player = game.Players.LocalPlayer
local UIS = game:GetService("UserInputService")

-- GUI
local gui = Instance.new("ScreenGui", game.CoreGui)
gui.Name = "传送GUI"

local main = Instance.new("Frame", gui)
main.Size = UDim2.fromOffset(400, 350)
main.Position = UDim2.fromScale(0.3, 0.25)
main.BackgroundColor3 = Color3.fromRGB(0, 180, 0) -- HIJAU
main.Active = true
main.Draggable = true

-- Title
local title = Instance.new("TextLabel", main)
title.Size = UDim2.new(1,0,0,40)
title.Text = "传送脚本"
title.TextColor3 = Color3.new(1,1,1)
title.BackgroundTransparency = 1
title.Font = Enum.Font.GothamBold
title.TextSize = 18

-- Minimize
local min = Instance.new("TextButton", main)
min.Size = UDim2.fromOffset(40,30)
min.Position = UDim2.new(1,-90,0,5)
min.Text = "-"
min.BackgroundColor3 = Color3.fromRGB(255,200,0)

-- Close
local close = Instance.new("TextButton", main)
close.Size = UDim2.fromOffset(40,30)
close.Position = UDim2.new(1,-45,0,5)
close.Text = "X"
close.BackgroundColor3 = Color3.fromRGB(200,0,0)

-- List
local list = Instance.new("ScrollingFrame", main)
list.Position = UDim2.fromOffset(10,50)
list.Size = UDim2.fromOffset(380,200)
list.CanvasSize = UDim2.new(0,0,0,0)
list.ScrollBarImageTransparency = 0.2
list.BackgroundColor3 = Color3.fromRGB(30,30,30)

local layout = Instance.new("UIListLayout", list)
layout.Padding = UDim.new(0,5)

-- Buttons
local add = Instance.new("TextButton", main)
add.Size = UDim2.fromOffset(180,40)
add.Position = UDim2.fromOffset(10,270)
add.Text = "添加传送点"
add.BackgroundColor3 = Color3.fromRGB(0,120,255)
add.TextColor3 = Color3.new(1,1,1)

local tp = Instance.new("TextButton", main)
tp.Size = UDim2.fromOffset(180,40)
tp.Position = UDim2.fromOffset(210,270)
tp.Text = "传送到你选取的传送点"
tp.BackgroundColor3 = Color3.fromRGB(0,200,120)
tp.TextColor3 = Color3.new(1,1,1)

-- DATA
local teleports = {}
local selected = nil

-- UPDATE CANVAS
local function update()
	list.CanvasSize = UDim2.new(0,0,0,layout.AbsoluteContentSize.Y + 10)
end
layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(update)

-- ADD TELEPORT
add.MouseButton1Click:Connect(function()
	local char = player.Character
	if not char or not char:FindFirstChild("HumanoidRootPart") then return end

	local pos = char.HumanoidRootPart.Position
	local btn = Instance.new("TextButton", list)
	btn.Size = UDim2.new(1,-10,0,40)
	btn.Text = "传送点 "..(#teleports + 1)
	btn.BackgroundColor3 = Color3.fromRGB(60,60,60)
	btn.TextColor3 = Color3.new(1,1,1)

	table.insert(teleports, pos)

	btn.MouseButton1Click:Connect(function()
		selected = pos
		for _,v in pairs(list:GetChildren()) do
			if v:IsA("TextButton") then
				v.BackgroundColor3 = Color3.fromRGB(60,60,60)
			end
		end
		btn.BackgroundColor3 = Color3.fromRGB(0,200,0)
	end)
end)

-- TELEPORT
tp.MouseButton1Click:Connect(function()
	if selected and player.Character then
		player.Character.HumanoidRootPart.CFrame = CFrame.new(selected + Vector3.new(0,3,0))
	end
end)

-- MINIMIZE
local minimized = false
min.MouseButton1Click:Connect(function()
	minimized = not minimized
	list.Visible = not minimized
	add.Visible = not minimized
	tp.Visible = not minimized
	main.Size = minimized and UDim2.fromOffset(400,40) or UDim2.fromOffset(400,350)
end)

-- CLOSE CONFIRM
close.MouseButton1Click:Connect(function()
	local confirm = Instance.new("Frame", gui)
	confirm.Size = UDim2.fromOffset(250,120)
	confirm.Position = UDim2.fromScale(0.4,0.4)
	confirm.BackgroundColor3 = Color3.fromRGB(20,20,20)

	local txt = Instance.new("TextLabel", confirm)
	txt.Size = UDim2.new(1,0,0,60)
	txt.Text = "你确定要关闭这个脚本吗?"
	txt.TextColor3 = Color3.new(1,1,1)
	txt.BackgroundTransparency = 1
	txt.TextWrapped = true

	local yes = Instance.new("TextButton", confirm)
	yes.Size = UDim2.fromOffset(100,30)
	yes.Position = UDim2.fromOffset(20,70)
	yes.Text = "那是当然😏"
	yes.BackgroundColor3 = Color3.fromRGB(200,0,0)

	local no = Instance.new("TextButton", confirm)
	no.Size = UDim2.fromOffset(100,30)
	no.Position = UDim2.fromOffset(130,70)
	no.Text = "不要"
	no.BackgroundColor3 = Color3.fromRGB(0,200,0)

	yes.MouseButton1Click:Connect(function()
		gui:Destroy()
	end)
	no.MouseButton1Click:Connect(function()
		confirm:Destroy()
	end)
end)