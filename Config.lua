-- ABA CONFIGURAÇÃO - Godzilla Hub
return function(ContentContainer, MainFrame, ScreenGui)
    
    local function createSpacer(height, parent)
        local spacer = Instance.new("Frame")
        spacer.Size = UDim2.new(1, 0, 0, height)
        spacer.BackgroundTransparency = 1
        spacer.Parent = parent
        return spacer
    end
    
    local function createLabel(text, parent, size, bold)
        local label = Instance.new("TextLabel")
        label.Size = UDim2.new(1, -20, 0, size or 20)
        label.BackgroundTransparency = 1
        label.Text = text
        label.TextColor3 = Color3.fromRGB(255, 255, 255)
        label.Font = bold and Enum.Font.GothamBold or Enum.Font.Gotham
        label.TextSize = size or 14
        label.TextXAlignment = Enum.TextXAlignment.Left
        label.TextWrapped = true
        label.Parent = parent
        return label
    end
    
    local function createDropdownButton(text, options, callback, parent)
        local frame = Instance.new("Frame")
        frame.Size = UDim2.new(1, -20, 0, 50)
        frame.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
        frame.BorderSizePixel = 0
        frame.ZIndex = 10
        frame.Parent = parent
        
        local corner = Instance.new("UICorner")
        corner.CornerRadius = UDim.new(0, 8)
        corner.Parent = frame
        
        local label = Instance.new("TextLabel")
        label.Size = UDim2.new(0.85, 0, 1, 0)
        label.Position = UDim2.new(0, 15, 0, 0)
        label.BackgroundTransparency = 1
        label.Text = text
        label.TextColor3 = Color3.fromRGB(255, 255, 255)
        label.Font = Enum.Font.GothamBold
        label.TextSize = 18
        label.TextXAlignment = Enum.TextXAlignment.Left
        label.ZIndex = 11
        label.Parent = frame
        
        local icon = Instance.new("TextLabel")
        icon.Size = UDim2.new(0.15, -15, 1, 0)
        icon.Position = UDim2.new(0.85, 0, 0, 0)
        icon.BackgroundTransparency = 1
        icon.Text = "..."
        icon.TextColor3 = Color3.fromRGB(255, 255, 255)
        icon.Font = Enum.Font.GothamBold
        icon.TextSize = 24
        icon.TextXAlignment = Enum.TextXAlignment.Right
        icon.ZIndex = 11
        icon.Parent = frame
        
        local button = Instance.new("TextButton")
        button.Size = UDim2.new(1, 0, 1, 0)
        button.BackgroundTransparency = 1
        button.Text = ""
        button.ZIndex = 12
        button.Parent = frame
        
        local dropOpen = false
        local dropList = Instance.new("ScrollingFrame")
        dropList.Size = UDim2.new(1, 0, 0, 0)
        dropList.Position = UDim2.new(0, 0, 1, 5)
        dropList.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
        dropList.BorderSizePixel = 0
        dropList.Visible = false
        dropList.ScrollBarThickness = 4
        dropList.CanvasSize = UDim2.new(0, 0, 0, 0)
        dropList.ZIndex = 15
        dropList.Parent = frame
        
        local dropCorner = Instance.new("UICorner")
        dropCorner.CornerRadius = UDim.new(0, 8)
        dropCorner.Parent = dropList
        
        local dropLayout = Instance.new("UIListLayout")
        dropLayout.Padding = UDim.new(0, 2)
        dropLayout.Parent = dropList
        
        button.MouseButton1Click:Connect(function()
            dropOpen = not dropOpen
            if dropOpen then
                for _, child in pairs(dropList:GetChildren()) do
                    if child:IsA("TextButton") then child:Destroy() end
                end
                
                for _, option in ipairs(options) do
                    local optBtn = Instance.new("TextButton")
                    optBtn.Size = UDim2.new(1, -5, 0, 35)
                    optBtn.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
                    optBtn.Text = option
                    optBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
                    optBtn.Font = Enum.Font.Gotham
                    optBtn.TextSize = 14
                    optBtn.ZIndex = 16
                    optBtn.Parent = dropList
                    
                    local btnCorner = Instance.new("UICorner")
                    btnCorner.CornerRadius = UDim.new(0, 5)
                    btnCorner.Parent = optBtn
                    
                    optBtn.MouseEnter:Connect(function()
                        optBtn.BackgroundColor3 = Color3.fromRGB(70, 70, 70)
                    end)
                    
                    optBtn.MouseLeave:Connect(function()
                        optBtn.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
                    end)
                    
                    optBtn.MouseButton1Click:Connect(function()
                        callback(option)
                        dropOpen = false
                        dropList.Visible = false
                        dropList.Size = UDim2.new(1, 0, 0, 0)
                    end)
                end
                
                dropList.CanvasSize = UDim2.new(0, 0, 0, #options * 37)
                dropList.Size = UDim2.new(1, 0, 0, math.min(#options * 37, 150))
                dropList.Visible = true
            else
                dropList.Visible = false
                dropList.Size = UDim2.new(1, 0, 0, 0)
            end
        end)
        
        return frame
    end
    
    local function createToggle(text, defaultState, callback, parent)
        local frame = Instance.new("Frame")
        frame.Size = UDim2.new(1, -20, 0, 50)
        frame.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
        frame.BorderSizePixel = 0
        frame.Parent = parent
        
        local corner = Instance.new("UICorner")
        corner.CornerRadius = UDim.new(0, 8)
        corner.Parent = frame
        
        local label = Instance.new("TextLabel")
        label.Size = UDim2.new(0.7, 0, 1, 0)
        label.Position = UDim2.new(0, 15, 0, 0)
        label.BackgroundTransparency = 1
        label.Text = text
        label.TextColor3 = Color3.fromRGB(255, 255, 255)
        label.Font = Enum.Font.GothamBold
        label.TextSize = 18
        label.TextXAlignment = Enum.TextXAlignment.Left
        label.Parent = frame
        
        local status = Instance.new("TextLabel")
        status.Size = UDim2.new(0.3, -15, 1, 0)
        status.Position = UDim2.new(0.7, 0, 0, 0)
        status.BackgroundTransparency = 1
        status.Text = defaultState and "On" or "Off"
        status.TextColor3 = defaultState and Color3.fromRGB(100, 255, 100) or Color3.fromRGB(255, 100, 100)
        status.Font = Enum.Font.GothamBold
        status.TextSize = 18
        status.TextXAlignment = Enum.TextXAlignment.Right
        status.Parent = frame
        
        local button = Instance.new("TextButton")
        button.Size = UDim2.new(1, 0, 1, 0)
        button.BackgroundTransparency = 1
        button.Text = ""
        button.Parent = frame
        
        button.MouseButton1Click:Connect(function()
            local newState = callback()
            status.Text = newState and "On" or "Off"
            status.TextColor3 = newState and Color3.fromRGB(100, 255, 100) or Color3.fromRGB(255, 100, 100)
        end)
        
        return frame
    end
    
    local function createBigButton(text, callback, parent)
        local button = Instance.new("TextButton")
        button.Size = UDim2.new(1, -20, 0, 50)
        button.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
        button.Text = ""
        button.Parent = parent
        
        local corner = Instance.new("UICorner")
        corner.CornerRadius = UDim.new(0, 8)
        corner.Parent = button
        
        local label = Instance.new("TextLabel")
        label.Size = UDim2.new(0.9, 0, 1, 0)
        label.Position = UDim2.new(0, 15, 0, 0)
        label.BackgroundTransparency = 1
        label.Text = text
        label.TextColor3 = Color3.fromRGB(255, 255, 255)
        label.Font = Enum.Font.GothamBold
        label.TextSize = 18
        label.TextXAlignment = Enum.TextXAlignment.Left
        label.Parent = button
        
        local arrow = Instance.new("TextLabel")
        arrow.Size = UDim2.new(0.1, -15, 1, 0)
        arrow.Position = UDim2.new(0.9, 0, 0, 0)
        arrow.BackgroundTransparency = 1
        arrow.Text = "➜"
        arrow.TextColor3 = Color3.fromRGB(255, 255, 255)
        arrow.Font = Enum.Font.GothamBold
        arrow.TextSize = 24
        arrow.TextXAlignment = Enum.TextXAlignment.Right
        arrow.Parent = button
        
        button.MouseButton1Click:Connect(callback)
        
        button.MouseEnter:Connect(function()
            button.BackgroundColor3 = Color3.fromRGB(70, 70, 70)
        end)
        
        button.MouseLeave:Connect(function()
            button.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
        end)
        
        return button
    end
    
    -- Variáveis de configuração
    local antiAFKEnabled = false
    local antiAFKConnection = nil
    
    -- Título
    createLabel("Configurações:", ContentContainer, 24, true)
    createSpacer(15, ContentContainer)
    
    -- Tema da UI
    createDropdownButton("Tema da UI", {"Dark", "Light", "Neon", "Azul", "Roxo"}, function(theme)
        if theme == "Dark" then
            MainFrame.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
        elseif theme == "Light" then
            MainFrame.BackgroundColor3 = Color3.fromRGB(200, 200, 200)
        elseif theme == "Neon" then
            MainFrame.BackgroundColor3 = Color3.fromRGB(0, 255, 255)
        elseif theme == "Azul" then
            MainFrame.BackgroundColor3 = Color3.fromRGB(0, 100, 255)
        elseif theme == "Roxo" then
            MainFrame.BackgroundColor3 = Color3.fromRGB(128, 0, 255)
        end
        
        game.StarterGui:SetCore("SendNotification", {
            Title = "Godzilla Hub",
            Text = "Tema alterado para " .. theme .. "!",
            Duration = 2
        })
    end, ContentContainer)
    
    createSpacer(15, ContentContainer)
    
    -- Tamanho da UI
    createDropdownButton("Tamanho da UI", {"Pequeno", "Médio", "Grande"}, function(size)
        if size == "Pequeno" then
            MainFrame.Size = UDim2.new(0, 500, 0, 350)
            MainFrame.Position = UDim2.new(0.5, -250, 0.5, -175)
        elseif size == "Médio" then
            MainFrame.Size = UDim2.new(0, 600, 0, 400)
            MainFrame.Position = UDim2.new(0.5, -300, 0.5, -200)
        elseif size == "Grande" then
            MainFrame.Size = UDim2.new(0, 700, 0, 450)
            MainFrame.Position = UDim2.new(0.5, -350, 0.5, -225)
        end
        
        game.StarterGui:SetCore("SendNotification", {
            Title = "Godzilla Hub",
            Text = "Tamanho alterado para " .. size .. "!",
            Duration = 2
        })
    end, ContentContainer)
    
    createSpacer(15, ContentContainer)
    
    -- Posição do menu
    createDropdownButton("Posição do menu na tela", {"Esquerda", "Centro", "Direita"}, function(pos)
        if pos == "Esquerda" then
            MainFrame.Position = UDim2.new(0, 10, 0.5, -200)
        elseif pos == "Centro" then
            MainFrame.Position = UDim2.new(0.5, -300, 0.5, -200)
        elseif pos == "Direita" then
            MainFrame.Position = UDim2.new(1, -610, 0.5, -200)
        end
        
        game.StarterGui:SetCore("SendNotification", {
            Title = "Godzilla Hub",
            Text = "Posição alterada para " .. pos .. "!",
            Duration = 2
        })
    end, ContentContainer)
    
    createSpacer(15, ContentContainer)
    
    -- Anti-AFK
    createToggle("Anti-AFK", false, function()
        antiAFKEnabled = not antiAFKEnabled
        
        if antiAFKEnabled then
            local VirtualUser = game:GetService("VirtualUser")
            antiAFKConnection = game:GetService("Players").LocalPlayer.Idled:Connect(function()
                VirtualUser:CaptureController()
                VirtualUser:ClickButton2(Vector2.new())
            end)
            
            game.StarterGui:SetCore("SendNotification", {
                Title = "Godzilla Hub",
                Text = "Anti-AFK ativado!",
                Duration = 2
            })
        else
            if antiAFKConnection then
                antiAFKConnection:Disconnect()
                antiAFKConnection = nil
            end
            
            game.StarterGui:SetCore("SendNotification", {
                Title = "Godzilla Hub",
                Text = "Anti-AFK desativado!",
                Duration = 2
            })
        end
        
        return antiAFKEnabled
    end, ContentContainer)
    
    createSpacer(15, ContentContainer)
    
    -- Salvar Configurações
    createBigButton("Salvar Configurações", function()
        game.StarterGui:SetCore("SendNotification", {
            Title = "Godzilla Hub",
            Text = "Configurações salvas! (Funcionalidade em desenvolvimento)",
            Duration = 3
        })
    end, ContentContainer)
    
    createSpacer(15, ContentContainer)
    
    -- Resetar Configurações
    createBigButton("Resetar Configurações", function()
        -- Resetar para padrão
        MainFrame.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
        MainFrame.Size = UDim2.new(0, 600, 0, 400)
        MainFrame.Position = UDim2.new(0.5, -300, 0.5, -200)
        
        if antiAFKConnection then
            antiAFKConnection:Disconnect()
            antiAFKConnection = nil
        end
        antiAFKEnabled = false
        
        game.StarterGui:SetCore("SendNotification", {
            Title = "Godzilla Hub",
            Text = "Configurações resetadas!",
            Duration = 2
        })
    end, ContentContainer)
    
    print("Aba Configuração carregada!")
end
