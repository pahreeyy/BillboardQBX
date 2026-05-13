Config = {}
Config.BillboardURL = "https://www.motionlinemedia.my.id/billboardpublic"
Config.Resolution = { width = 1920, height = 1080 }
Config.PropModel = "vw_prop_vw_cinema_tv_01" -- GANTI PROP MODEL SESUAI BILLBOARD MEDIA DI IME
Config.RenderTargetName = "tvscreen"

Config.Billboards = {
    {
        coords = vec3(-1016.9865, -2696.4551, 13.9770), 
        rotation = vec3(0.0, 0.0, -30.0),    
        
        -- JARAK VISUAL: Jarak kapan layar TV dimunculkan
        radius = 300.0,

        -- JARAK AUDIO (3D SOUND): Jarak kapan suara mulai terdengar & mengecil
        audioRadius = 25.0,
    },

    {
        coords = vec3(-1710.5377, -1123.0492, 13.1545), 
        rotation = vec3(0.0, 0.0, -30.0),    
        
        -- JARAK VISUAL: Jarak kapan layar TV dimunculkan
        radius = 300.0,

        -- JARAK AUDIO (3D SOUND): Jarak kapan suara mulai terdengar & mengecil
        audioRadius = 25.0,
    }
}