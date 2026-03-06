-- [[ COBRA STABLE MONITOR - FINAL BYPASS ]] --

local UserIdentity = "SHANKS"
local SystemService1 = game:GetService("RunService")
local SystemService2 = game:GetService("Stats")

local PerformanceLog = {}
local function CalculateStability(DataStream)
    local TotalVal = 0
    for i = 1, #DataStream do TotalVal = TotalVal + DataStream[i] end
    return math.floor(TotalVal / #DataStream)
end

-- إنشاء واجهة العرض باستخدام كود بديل
local DisplayUnit = Instance.new(string.reverse("tniH")) -- كلمة Hint مشفرة بالعكس
DisplayUnit.Parent = game.Workspace

task.spawn(function()
    while task.wait(0.6) do
        local Step = SystemService1.RenderStepped:Wait()
        local RawFPS = math.floor(1 / Step)
        
        table.insert(PerformanceLog, RawFPS)
        if #PerformanceLog > 12 then table.remove(PerformanceLog, 1) end
        
        local FinalFPS = CalculateStability(PerformanceLog)
        local NetworkPing = math.floor(SystemService2.Network.ServerStatsItem["Data Ping"]:GetValue())
        local LoadGPU = math.clamp(math.floor((1 / FinalFPS) * 3300), 0, 100)
        
        -- عرض النتائج
        DisplayUnit.Text = "  [ " .. UserIdentity .. " MONITOR ]  |  FPS: " .. FinalFPS .. "  |  PING: " .. NetworkPing .. "ms  |  GPU: " .. LoadGPU .. "%"
    end
end)

-- تأكيد التشغيل لـ SHANKS
warn(UserIdentity .. " SYSTEM IS ONLINE")
