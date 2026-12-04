--------------------------------------------------------------------------------
-- local_config.example.lua  (Korean version: local_config.example.ko.lua)
--
-- Copy this file to local_config.lua and edit it for your environment.
--   cp local_config.example.lua local_config.lua
-- local_config.lua is listed in .gitignore and is never committed.
--
-- Top-level keys are per-feature (module) namespaces. Keys for features you
-- don't use can be removed or left empty — only that module stays inactive.
--   inputSource     : used by modules/input_source.lua
--   appInputSource  : used by modules/app_input_source.lua
--   places          : used by modules/audio_by_location.lua
--   audioByLocation : used by modules/audio_by_location.lua
--   bluetooth       : used by modules/bluetooth_device.lua
-- Omitted keys fall back to the defaults written in each module.
--------------------------------------------------------------------------------

return {
  -- Input source switch alert (input_source; the caps lock alert follows it too)
  --   alertMode : "all" | "manual" | "off"   (default "manual")
  --               change at runtime from the console: inputSource.setAlertMode("off")
  inputSource = {
    alertMode = "manual",
  },

  -- Apps that force the English input source when activated (app_input_source)
  --   targetApps : list of bundle IDs. Replaces the module's default list
  --                (look up: hs.application.frontmostApplication():bundleID())
  appInputSource = {
    targetApps = {
      "com.googlecode.iterm2",
      "com.microsoft.VSCode",
    },
  },

  -- Place definitions (audio_by_location)
  -- Place ids (keys) and count are up to you. Per-place policy:
  --   ssids         : SSIDs that identify this place
  --   fallback      : if true, used when connected to an unregistered SSID
  --                   (define only one. Wired / disconnected still means no place)
  --   name          : name shown in the alert (defaults to the place id)
  --   audio         : default audio state { muted, volume }
  --   remember      : if true, save the state when leaving and restore it on return
  --                   (audio is then only the initial default before anything is saved)
  --   speakerOnly   : if true, apply only to speakers (leave earbuds and other
  --                   personal devices alone)
  --   enforceOnWake : if true, force re-apply on wake from sleep
  places = {
    office = {
      ssids = { "MyOfficeWifi" },
      name  = "Office",
      audio = { muted = true },
      remember = false,
      speakerOnly   = true,
      enforceOnWake = true,
    },
    home = {
      ssids = { "MyHomeWifi", "MyHomeWifi_5G" },
      name  = "Home",
      audio = { muted = false, volume = 50 },
      remember = true,
    },
    -- Add as many as you need:
    -- cafe = {
    --   ssids = { "StarbucksWifi" },
    --   name  = "Cafe",
    --   audio = { muted = true },
    --   speakerOnly = true,
    -- },
    -- For unregistered SSIDs (keep public places silent):
    -- outside = {
    --   fallback = true,
    --   name  = "Outside",
    --   audio = { muted = true },
    --   speakerOnly   = true,
    --   enforceOnWake = true,
    -- },
  },

  -- Place switch alert (audio_by_location)
  --   notify : if false, no alert is shown on place switch (default true)
  audioByLocation = {
    notify = true,
  },

  -- Bluetooth device definitions (bluetooth_device; requires blueutil)
  -- Device ids (keys) and count are up to you. Per-device settings:
  --   name          : device name as shown by the system (used for connection
  --                   detection; exactly as in System Settings → Bluetooth)
  --   mac           : device MAC address (find it with `blueutil --paired`)
  --   hotkey        : connect/disconnect toggle hotkey { mods, key } (optional)
  --   autoReconnect : if true, reconnect automatically when you left wearing it
  --                   (link lost by distance) and come back (BLE advertisement
  --                   proximity detection; requires building helpers/ble-adv-watch,
  --                   see the module header. A device disconnected via the hotkey
  --                   stays out of automation until you connect it again)
  bluetooth = {
    devices = {
      -- earbuds = {
      --   name   = "AirPods Pro",
      --   mac    = "00:00:00:00:00:00",
      --   hotkey = { { "cmd", "alt", "ctrl" }, "B" },
      --   autoReconnect = true,
      -- },
    },
  },
}
