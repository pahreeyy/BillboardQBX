local spawnedProps = {}
local isDuiCreated = false
local duiObj = nil
local txdName = "mlm_dict"
local txnName = "mlm_tex"
local renderTargetId = -1

local function loadModel(model)
    local hash = GetHashKey(model)
    if not IsModelInCdimage(hash) then return false end
    RequestModel(hash)
    local timeout = 0
    while not HasModelLoaded(hash) do
        Wait(10)
        timeout = timeout + 10
        if timeout > 5000 then return false end
    end
    return hash
end

local function setupDUI()
    if isDuiCreated then return end
    isDuiCreated = true

    duiObj = CreateDui(Config.BillboardURL, Config.Resolution.width, Config.Resolution.height)
    local duiHandle = GetDuiHandle(duiObj)

    local txd = CreateRuntimeTxd(txdName)
    CreateRuntimeTextureFromDuiHandle(txd, txnName, duiHandle)

    local modelHash = GetHashKey(Config.PropModel)
    RegisterNamedRendertarget(Config.RenderTargetName, false)
    LinkNamedRendertarget(modelHash)
    renderTargetId = GetNamedRendertargetRenderId(Config.RenderTargetName)
end

local function cleanupDUI()
    if not isDuiCreated then return end
    
    local hasActiveProps = false
    for _, prop in pairs(spawnedProps) do
        if prop and DoesEntityExist(prop) then
            hasActiveProps = true
            break
        end
    end

    if not hasActiveProps then
        if duiObj then
            DestroyDui(duiObj)
            duiObj = nil
        end
        ReleaseNamedRendertarget(Config.RenderTargetName)
        renderTargetId = -1
        isDuiCreated = false
    end
end

for id, bb in ipairs(Config.Billboards) do
    local point = lib.points.new({
        coords = bb.coords,
        distance = bb.radius,
        id = id,
        bbData = bb,
        currentVolume = -1
    })

    function point:onEnter()
        local data = self.bbData
        setupDUI()

        local modelHash = loadModel(Config.PropModel)
        if modelHash then
            local prop = CreateObject(modelHash, data.coords.x, data.coords.y, data.coords.z, false, false, false)
            SetEntityRotation(prop, data.rotation.x, data.rotation.y, data.rotation.z, 2, true)
            FreezeEntityPosition(prop, true)
            spawnedProps[self.id] = prop
        end
    end

    function point:nearby()
        if not isDuiCreated or renderTargetId == -1 then return end

        -- 1. Proyeksi Gambar
        SetTextRenderId(renderTargetId)
        SetScriptGfxDrawOrder(4)
        SetScriptGfxDrawBehindPausemenu(1)
        DrawSprite(txdName, txnName, 0.5, 0.5, 1.0, 1.0, 0.0, 255, 255, 255, 255)
        SetTextRenderId(GetDefaultScriptRendertargetRenderId())
        SetScriptGfxDrawBehindPausemenu(0)

        -- 2. Kalkulasi Radar 3D Sound
        local playerCoords = GetEntityCoords(cache.ped or PlayerPedId())
        local distance = #(playerCoords - self.coords)
        
        -- MEMBACA SETTINGAN DARI CONFIG
        -- Jika lupa mengisi audioRadius di config, otomatis pakai radius visual
        local maxAudioDistance = self.bbData.audioRadius or self.distance 
        
        local targetVolume = 0
        if distance <= maxAudioDistance then
            -- mengecilkan suara berdasarkan jarak khusus audio
            targetVolume = math.floor((1.0 - (distance / maxAudioDistance)) * 100)
            if targetVolume < 0 then targetVolume = 0 end
        end

        -- 3. Kirim Sinyal ke Website Motion Line Media
        if self.currentVolume ~= targetVolume then
            self.currentVolume = targetVolume
            if duiObj then
                SendDuiMessage(duiObj, json.encode({
                    type = 'updateVolume',
                    volume = targetVolume
                }))
            end
        end
    end

    function point:onExit()
        local prop = spawnedProps[self.id]
        if prop and DoesEntityExist(prop) then
            DeleteObject(prop)
            spawnedProps[self.id] = nil
        end
        self.currentVolume = -1
        cleanupDUI()
    end
end

AddEventHandler('onResourceStop', function(resourceName)
    if GetCurrentResourceName() ~= resourceName then return end
    for _, prop in pairs(spawnedProps) do
        if prop and DoesEntityExist(prop) then
            DeleteObject(prop)
        end
    end
    if duiObj then DestroyDui(duiObj) end
end)