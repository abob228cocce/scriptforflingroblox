local frame = script.Parent
local playerList = frame:WaitForChild("PlayerList")
local flingButton = frame:WaitForChild("FlingButton")

local playersService = game:GetService("Players")
local localPlayer = playersService.LocalPlayer
local selectedPlayer = nil

-- Функція для оновлення списку гравців
local function updatePlayerList()
	-- Очищення старого списку
	for _, child in ipairs(playerList:GetChildren()) do
		if child:IsA("TextButton") then
			child:Destroy()
		end
	end
	
	-- Додавання UI-сітки, якщо її немає (для зручного сортування)
	if not playerList:FindFirstChildOfClass("UIListLayout") then
		local layout = Instance.new("UIListLayout")
		layout.Parent = playerList
		layout.SortOrder = Enum.SortOrder.LayoutOrder
	end

	-- Створення кнопки для кожного гравця
	for _, player in ipairs(playersService:GetPlayers()) do
		if player ~= localPlayer then -- Не додаємо себе
			local btn = Instance.new("TextButton")
			btn.Size = UDim2.new(1, 0, 0, 30)
			btn.Text = player.DisplayName .. " (@" .. player.Name .. ")"
			btn.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
			btn.TextColor3 = Color3.fromRGB(255, 255, 255)
			btn.Parent = playerList

			-- Вибір гравця зі списку
			btn.MouseButton1Click:Connect(function()
				selectedPlayer = player
				flingButton.Text = "Флінганути: " .. player.Name
			end)
		end
	end
end

-- Слідкуємо за входом/виходом гравців для оновлення списку
playersService.PlayerAdded:Connect(updatePlayerList)
playersService.PlayerRemoving:Connect(updatePlayerList)
updatePlayerList()

-- Логіка невізуального флінгу
flingButton.MouseButton1Click:Connect(function()
	if selectedPlayer and selectedPlayer.Character then
		local hrp = selectedPlayer.Character:FindFirstChild("HumanoidRootPart")
		if hrp then
			-- Застосування сильного імпульсу вгору
			hrp.Velocity = hrp.Velocity + Vector3.new(0, 25000, 0)
		end
	else
		flingButton.Text = "Спочатку виберіть гравця!"
		task.wait(1.5)
		flingButton.Text = selectedPlayer and ("Флінганути: " .. selectedPlayer.Name) or "Флінганути"
	end
end)
