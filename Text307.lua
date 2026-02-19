local Workspace = game:GetService("Workspace")
local HumFolder = Workspace:WaitForChild("Hum")

-- Función para procesar un modelo ManAN1
local function handleManAN1(model)
	if model:GetAttribute("Done") == false then
		-- Esperar hasta que Done sea true
		local connection
		connection = model:GetAttributeChangedSignal("Done"):Connect(function()
			if model:GetAttribute("Done") == true then
				connection:Disconnect() -- desconectar el evento
				print(model.Name.." ahora tiene Done=true. Esperando 5 segundos para destruir...")
				task.wait(5)
				if model.Parent then -- asegurarse que sigue en el juego
					model:Destroy()
					print(model.Name.." destruido.")
				end
			end
		end)
	end
end

-- Revisar modelos que ya existen
for _, model in pairs(HumFolder:GetChildren()) do
	if model:IsA("Model") and model.Name == "ManAN1" then
		handleManAN1(model)
	end
end

-- Detectar nuevos modelos que aparezcan
HumFolder.ChildAdded:Connect(function(model)
	if model:IsA("Model") and model.Name == "ManAN1" then
		task.wait(0.2) -- esperar a que se carguen los atributos
		handleManAN1(model)
	end
end)
