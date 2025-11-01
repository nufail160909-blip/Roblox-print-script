--// Print GUI by Hafidh (auto GUI setup)
-- Creates a print GUI that lets you type, print, hide, and reopen.

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "PrintGUI"
screenGui.ResetOnSpawn = false
screenGui.Parent = game.Players.LocalPlayer:WaitForChild("PlayerGui")

local mainFrame = Instance.new("Frame")
mainFrame.Name = "MainFrame"
mainFrame.Size = UDim2.new(0, 400, 0, 250)
mainFrame.Position = UDim2.new(0.3, 0, 0.3, 0)
mainFrame.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
mainFrame.Parent = screenGui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 10)
corner.Parent = mainFrame

local inputBox = Instance.new("TextBox")
inputBox.Name = "InputBox"
inputBox.Size = UDim2.new(0, 300, 0, 40)
inputBox.Position = UDim2.new(0, 50, 0, 20)
inputBox.PlaceholderText = "Type something..."
inputBox.Text = ""
inputBox.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
inputBox.TextColor3 = Color3.fromRGB(255, 255, 255)
inputBox.Parent = mainFrame

local printButton = Instance.new("TextButton")
printButton.Name = "PrintButton"
printButton.Size = UDim2.new(0, 100, 0, 40)
printButton.Position = UDim2.new(0, 150, 0, 70)
printButton.Text = "Print"
printButton.BackgroundColor3 = Color3.fromRGB(90, 90, 90)
printButton.TextColor3 = Color3.fromRGB(255, 255, 255)
printButton.Parent = mainFrame

local outputBox = Instance.new("TextLabel")
outputBox.Name = "OutputBox"
outputBox.Size = UDim2.new(0, 350, 0, 100)
outputBox.Position = UDim2.new(0, 25, 0, 130)
outputBox.TextWrapped = true
outputBox.TextScaled = true
outputBox.Text = "Output will appear here..."
outputBox.BackgroundColor3 = Color3.fromRGB(70, 70, 70)
outputBox.TextColor3 = Color3.fromRGB(255, 255, 255)
outputBox.Parent = mainFrame

local closeButton = Instance.new("TextButton")
closeButton.Name = "CloseButton"
closeButton.Text = "X"
closeButton.Size = UDim2.new(0, 30, 0, 30)
closeButton.Position = UDim2.new(1, -35, 0, 5)
closeButton.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
closeButton.TextColor3 = Color3.fromRGB(255, 255, 255)
closeButton.Parent = mainFrame

local imageBox = Instance.new("ImageButton")
imageBox.Name = "OpenBox"
imageBox.Size = UDim2.new(0, 60, 0, 60)
imageBox.Position = UDim2.new(0.9, -70, 0.8, 0)
imageBox.Image = "rbxassetid://124405275813830"
imageBox.Visible = false
imageBox.BackgroundTransparency = 1
imageBox.Parent = screenGui

printButton.MouseButton1Click:Connect(function()
	local text = inputBox.Text
	if text == "" then
		outputBox.Text = "⚠️ Please type something first!"
	else
		outputBox.Text = "🖨️ " .. text
		print("Player printed: " .. text)
	end
end)

closeButton.MouseButton1Click:Connect(function()
	mainFrame.Visible = false
	imageBox.Visible = true
end)

imageBox.MouseButton1Click:Connect(function()
	mainFrame.Visible = true
	imageBox.Visible = false
end)

print("✅ Print GUI loaded successfully!")
