local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Window = Rayfield:CreateWindow({
   Name = "🧬 Ký Sinh Trùng | Blox Fruit",
   LoadingTitle = "Loading...",
   LoadingUser = "Dũng DZ Mod",
   KeySystem = false
})

local LuaChonVuKhi = "Cận Chiến (Melee)"
local CheDoFarm = "Cấp Độ (Level)"
local AutoFarmMain = false
local AutoNhanNhiemVu = false
local AutoQuaiGanNhat = false
local AutoSaberQuest = false
local AutoThuThapRuong = false
local AutoThuThapTraiCay = false

local TabTrangThai = Window:CreateTab("📊 Trạng Thái & Máy Chủ", 83755009367820)
local TabCuaHang   = Window:CreateTab("🛒 Cửa Hàng", 83755009367820)
local TabNongTrai  = Window:CreateTab("🌾 Nông Trại (Farm)", 83755009367820)
local TabSeaEvent  = Window:CreateTab("🌊 Sự Kiện Biển", 83755009367820)
local TabChiSoEsp  = Window:CreateTab("👁️ Chỉ Số & ESP", 83755009367820)
local TabDichChuyen= Window:CreateTab("📍 Dịch Chuyển", 83755009367820)
local TabGiamLag   = Window:CreateTab("⚡ Giảm Lag & FPS", 83755009367820)

-- =======================================================
-- 📊 TÁP: TRẠNG THÁI & MÁY CHỦ (SERVER INFO)
-- =======================================================
TabTrangThai:CreateSection("Thông Tin Máy Chủ")

-- Chức năng tính thời gian máy chủ đã mở (Treo được bao lâu)
local ThoiGianMoServer = math.floor(workspace.DistributedGameTime)
local Gio = math.floor(ThoiGianMoServer / 3600)
local Phut = math.floor((ThoiGianMoServer % 3600) / 60)
TabTrangThai:CreateLabel("Thời gian Server đã chạy: " .. Gio .. " Giờ " .. Phut .. " Phút")

TabTrangThai:CreateButton({
   Name = "Đổi Sang Máy Chủ Khác (Server Hop)",
   Callback = function()
      local HttpService = game:GetService("HttpService")
      local TeleportService = game:GetService("TeleportService")
      local Servers = HttpService:JSONDecode(game:HttpGet("https://games.roblox.com/v1/games/" .. game.PlaceId .. "/servers/Public?sortOrder=Asc&limit=100"))
      for _, v in pairs(Servers.data) do
         if v.playing < v.maxPlayers and v.id ~= game.JobId then
            TeleportService:TeleportToPlaceInstance(game.PlaceId, v.id, game.Players.LocalPlayer)
            break
         end
      end
   end,
})

-- =======================================================
-- 🛒 TÁP: CỬA HÀNG (SHOP BYPASS & VÕ V2)
-- =======================================================
TabCuaHang:CreateSection("Đổi Tộc (Bypass NPC)")

TabCuaHang:CreateButton({
   Name = "Đổi Tộc Sang: Ghoul (Tộc Quỷ)",
   Callback = function()
      game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("Ectoplasm", "Change", 4)
   end,
})

TabCuaHang:CreateButton({
   Name = "Đổi Tộc Sang: Cyborg (Người Máy)",
   Callback = function()
      game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("CyborgCreator", "Interact")
   end,
})

TabCuaHang:CreateButton({
   Name = "Reset Lại Chỉ Số (Hoàn Chỉ Số)",
   Callback = function()
      game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("BlackbeardReward", "Refund", "1")
   end,
})

TabCuaHang:CreateSection("Học Võ Từ Xa (Yêu Cầu Đủ Điểm & Beli)")

TabCuaHang:CreateButton({
   Name = "Học Hắc Cước V2 (Death Step)",
   Callback = function()
      game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("BuyDeathStep")
   end,
})

TabCuaHang:CreateButton({
   Name = "Học Lôi Trảo V2 (Electric Claw)",
   Callback = function()
      game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("BuyElectricClaw")
   end,
})

TabCuaHang:CreateButton({
   Name = "Học Dragon Talon (Vuốt Rồng V2)",
   Callback = function()
      game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("BuyDragonTalon")
   end,
})

TabCuaHang:CreateButton({
   Name = "Học Karate Cá Mập V2 (Sharkman Karate)",
   Callback = function()
      game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("BuySharkmanKarate")
   end,
})

TabCuaHang:CreateButton({
   Name = "Học Siêu Nhân V2 (Godhuman)",
   Callback = function()
      game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("BuyGodhuman")
   end,
})

-- =======================================================
-- 🌾 TÁP: NÔNG TRẠI (FARM MAIN)
-- =======================================================
TabNongTrai:CreateSection("Tự Động Nông Trại Cốt Lõi")

TabNongTrai:CreateDropdown({
   Name = "Chọn Vũ Khí",
   Options = {"Cận Chiến (Melee)", "Kiếm (Sword)", "Trái Ác Quỷ (Fruit)", "Súng (Gun)"},
   CurrentOption = "Cận Chiến (Melee)",
   MultipleOptions = false,
   Callback = function(Option)
      LuaChonVuKhi = Option
   end,
})

TabNongTrai:CreateDropdown({
   Name = "Chọn Chế Độ Nông Trại",
   Options = {"Cấp Độ (Level)", "Thông Thạo (Mastery)", "Bounty"},
   CurrentOption = "Cấp Độ (Level)",
   MultipleOptions = false,
   Callback = function(Option)
      CheDoFarm = Option
   end,
})

TabNongTrai:CreateToggle({
   Name = "Bắt Đầu Nông Trại (Start Farm)",
   CurrentValue = false,
   Callback = function(Value)
      AutoFarmMain = Value
      task.spawn(function()
         while AutoFarmMain do
            task.wait(0.1)
            pcall(function()
                for _, v in pairs(game.Workspace.Enemies:GetChildren()) do
                    if v:FindFirstChild("HumanoidRootPart") and v.Humanoid.Health > 0 then
                        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = v.HumanoidRootPart.CFrame * CFrame.new(0, 5, 0)
                        game:GetService("VirtualUser"):ClickButton1(Vector2.new(0,0))
                    end
                end
            end)
         end
      end)
   end,
})

TabNongTrai:CreateToggle({
   Name = "Tự Động Nhận Nhiệm Vụ",
   CurrentValue = false,
   Callback = function(Value)
      AutoNhanNhiemVu = Value
   end,
})

TabNongTrai:CreateSection("Khác")

TabNongTrai:CreateToggle({
   Name = "Tiêu Diệt Quái Gần Nhất (Kill Mobs Nearest)",
   CurrentValue = false,
   Callback = function(Value)
      AutoQuaiGanNhat = Value
   end,
})

TabNongTrai:CreateToggle({
   Name = "Nhiệm Vụ Saber Expert (Shanks Quest)",
   CurrentValue = false,
   Callback = function(Value)
      AutoSaberQuest = Value
   end,
})

TabNongTrai:CreateSection("Thu Thập")

TabNongTrai:CreateToggle({
   Name = "Tự Động Thu Thập Rương (Auto Chest)",
   CurrentValue = false,
   Callback = function(Value)
      AutoThuThapRuong = Value
      task.spawn(function()
         while AutoThuThapRuong do
            task.wait(0.1)
            pcall(function()
                for _, v in pairs(game.Workspace:GetChildren()) do
                   if v.Name == "Chest1" or v.Name == "Chest2" or v.Name == "Chest3" then
                      if v:FindFirstChild("TouchInterest") then
                         game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = v.CFrame
                         task.wait(0.3)
                      end
                   end
                end
            end)
         end
      end)
   end,
})

-- [ĐÃ THÊM CODE THẬT] Tự động lượm Trái Ác Quỷ tự nhiên rơi hoặc spawn trên bản đồ
TabNongTrai:CreateToggle({
   Name = "Tự Động Thu Thập Trái Cây (Auto Fruit)",
   CurrentValue = false,
   Callback = function(Value)
      AutoThuThapTraiCay = Value
      task.spawn(function()
         while AutoThuThapTraiCay do
            task.wait(0.5)
            pcall(function()
               for _, v in pairs(game.Workspace:GetChildren()) do
                  -- Tìm kiếm các công cụ (Tool) rơi tự do trên map có chữ "Fruit" trong tên
                  if v:IsA("Tool") and (v.Name:match("Fruit") or v.Name:match("Trái")) then
                     if v:FindFirstChild("Handle") then
                        -- Bay thẳng tới tọa độ của Trái Ác Quỷ để chạm vào nhặt
                        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = v.Handle.CFrame
                        task.wait(0.5)
                     end
                  end
               end
            end)
         end
      end)
   end,
})

TabGiamLag:CreateSection("Bộ Tối Ưu Hóa Đồ Họa")

TabGiamLag:CreateButton({
   Name = "Kích Hoạt Chế Độ Siêu Mượt (Xóa Hiệu Ứng)",
   Callback = function()
      game.Lighting.GlobalShadows = false
      for _, v in pairs(game.Workspace:GetDescendants()) do
         if v:IsA("Part") or v:IsA("MeshPart") then
            v.Material = Enum.Material.SmoothPlastic
            v.Reflectance = 0
         elseif v:IsA("ParticleEmitter") or v:IsA("Smoke") then
            v.Enabled = false
         end
      end
   end,
})

Rayfield:Notify({
   Title = "Ký Sinh Trùng Hub",
   Content = "Mọi hệ thống đã được nạp thành công!",
   Duration = 5,
   Image = 83755009367820,
})
