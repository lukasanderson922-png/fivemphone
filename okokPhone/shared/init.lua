local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = {}
L1_1 = {}
L0_1.Config = L1_1
L1_1 = {}
L0_1.Utils = L1_1
L1_1 = {}
L0_1.Framework = L1_1
L1_1 = {}
L2_1 = {}
L1_1.results = L2_1
L1_1.passed = 0
L1_1.failed = 0
L0_1.Testing = L1_1
L1_1 = {}
L0_1.Debug = L1_1
OkPhone = L0_1
L0_1 = GetCurrentResourceName
L0_1 = L0_1()
ResourceName = L0_1
L0_1 = GetResourceMetadata
L1_1 = ResourceName
L2_1 = "luxu_dev"
L3_1 = 0
L0_1 = L0_1(L1_1, L2_1, L3_1)
L0_1 = "true" == L0_1
IsDev = L0_1
L0_1 = IsDuplicityVersion
L0_1 = L0_1()
if L0_1 then
  L0_1 = "server"
  if L0_1 then
    goto lbl_46
  end
end
L0_1 = "client"
::lbl_46::
function L1_1()
  local L0_2, L1_2
end
noop = L1_1
L1_1 = OkPhone
L1_1 = L1_1.Testing
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = xpcall
  L3_2 = A1_2
  L4_2 = debug
  L4_2 = L4_2.traceback
  L2_2, L3_2 = L2_2(L3_2, L4_2)
  L4_2 = L2_2 or L4_2
  L4_2 = L2_2 and false ~= L3_2
  L5_2 = OkPhone
  L5_2 = L5_2.Testing
  L5_2 = L5_2.results
  L5_2[A0_2] = L4_2
  if L4_2 then
    L5_2 = OkPhone
    L5_2 = L5_2.Testing
    L6_2 = OkPhone
    L6_2 = L6_2.Testing
    L6_2 = L6_2.passed
    L6_2 = L6_2 + 1
    L5_2.passed = L6_2
  else
    L5_2 = OkPhone
    L5_2 = L5_2.Testing
    L6_2 = OkPhone
    L6_2 = L6_2.Testing
    L6_2 = L6_2.failed
    L6_2 = L6_2 + 1
    L5_2.failed = L6_2
  end
  return L4_2
end
L1_1.test = L2_1
L1_1 = OkPhone
L1_1 = L1_1.Testing
function L2_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L0_2 = IsDev
  if not L0_2 then
    L0_2 = Config
    if L0_2 then
      L0_2 = L0_2.DEBUG
    end
    if not L0_2 then
      return
    end
  end
  L0_2 = print
  L1_2 = "=== OkPhone Testing Results ==="
  L0_2(L1_2)
  L0_2 = pairs
  L1_2 = OkPhone
  L1_2 = L1_2.Testing
  L1_2 = L1_2.results
  L0_2, L1_2, L2_2, L3_2 = L0_2(L1_2)
  for L4_2, L5_2 in L0_2, L1_2, L2_2, L3_2 do
    if L5_2 then
      L6_2 = "^2"
      if L6_2 then
        goto lbl_26
      end
    end
    L6_2 = "^1"
    ::lbl_26::
    if L5_2 then
      L7_2 = "PASS"
      if L7_2 then
        goto lbl_32
      end
    end
    L7_2 = "FAIL"
    ::lbl_32::
    L8_2 = print
    L9_2 = string
    L9_2 = L9_2.format
    L10_2 = "%s[%s] %s"
    L11_2 = L6_2
    L12_2 = L7_2
    L13_2 = L4_2
    L9_2, L10_2, L11_2, L12_2, L13_2 = L9_2(L10_2, L11_2, L12_2, L13_2)
    L8_2(L9_2, L10_2, L11_2, L12_2, L13_2)
  end
  L0_2 = print
  L1_2 = string
  L1_2 = L1_2.format
  L2_2 = "Summary: %d passed, %d failed"
  L3_2 = OkPhone
  L3_2 = L3_2.Testing
  L3_2 = L3_2.passed
  L4_2 = OkPhone
  L4_2 = L4_2.Testing
  L4_2 = L4_2.failed
  L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2 = L1_2(L2_2, L3_2, L4_2)
  L0_2(L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  L0_2 = print
  L1_2 = "=============================="
  L0_2(L1_2)
end
L1_1.printResults = L2_1
L1_1 = OkPhone
L1_1 = L1_1.Debug
function L2_1(...)
  local L0_2, L1_2, L2_2
  L0_2 = IsDev
  if not L0_2 then
    return
  end
  L0_2 = print
  L1_2 = "Dev Mode:"
  L2_2 = ...
  L0_2(L1_2, L2_2)
end
L1_1.log = L2_1
L1_1 = IsDev
if L1_1 then
  L1_1 = OkPhone
  L1_1 = L1_1.Debug
  L1_1 = L1_1.log
  L2_1 = "Dev Mode Enabled"
  L1_1(L2_1)
end
L1_1 = OkPhone
L1_1 = L1_1.Testing
L1_1 = L1_1.test
L2_1 = "Load main config"
function L3_1()
  local L0_2, L1_2
  L0_2 = Ok
  L0_2 = L0_2.require
  L1_2 = "config.config"
  L0_2 = L0_2(L1_2)
  Config = L0_2
  L0_2 = Config
  L0_2 = nil ~= L0_2
  return L0_2
end
L1_1(L2_1, L3_1)
L1_1 = Config
L2_1 = Config
L2_1 = L2_1.Inventory
L3_1 = L2_1
L2_1 = L2_1.lower
L2_1 = L2_1(L3_1)
L1_1.Inventory = L2_1
L1_1 = OkPhone
L1_1 = L1_1.Testing
L1_1 = L1_1.test
L2_1 = "Load apps config"
function L3_1()
  local L0_2, L1_2, L2_2
  L0_2 = Config
  L1_2 = LoadJson
  L2_2 = "config.apps"
  L1_2 = L1_2(L2_2)
  L0_2.apps = L1_2
  L0_2 = Config
  L0_2 = L0_2.apps
  L0_2 = nil ~= L0_2
  return L0_2
end
L1_1(L2_1, L3_1)
L1_1 = OkPhone
L1_1 = L1_1.Testing
L1_1 = L1_1.test
L2_1 = "Load app configurations"
function L3_1()
  local L0_2, L1_2, L2_2, L3_2
  L0_2 = {}
  L0_2.Browser = "browser"
  L0_2.Cupid = "cupid"
  L0_2.Email = "email"
  L0_2.Garage = "garage"
  L0_2.News = "news"
  L0_2.Radio = "radio"
  L0_2.Racing = "racing"
  L0_2.Tasty = "tasty"
  L0_2.Wallet = "wallet"
  L0_2.Work = "work"
  L0_2.Cex = "cex"
  L0_2.Music = "music"
  L0_2.Services = "services"
  L0_2.V = "v"
  L0_2.VehicleLookup = "vehicle_lookup"
  L0_2.Weather = "weather"
  L1_2 = xpcall
  function L2_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3
    L0_3 = pairs
    L1_3 = L0_2
    L0_3, L1_3, L2_3, L3_3 = L0_3(L1_3)
    for L4_3, L5_3 in L0_3, L1_3, L2_3, L3_3 do
      L6_3 = Config
      L7_3 = Ok
      L7_3 = L7_3.require
      L8_3 = "config.apps."
      L9_3 = L5_3
      L8_3 = L8_3 .. L9_3
      L7_3 = L7_3(L8_3)
      L6_3[L4_3] = L7_3
    end
  end
  function L3_2(A0_3)
    local L1_3, L2_3
    L1_3 = Ok
    if L1_3 then
      L1_3 = Ok
      L1_3 = L1_3.print
      if L1_3 then
        L1_3 = Ok
        L1_3 = L1_3.print
        L1_3 = L1_3.error
        if L1_3 then
          L1_3 = Ok
          L1_3 = L1_3.print
          L1_3 = L1_3.error
          L2_3 = "Error Loading App Config Files"
          L1_3(L2_3)
          L1_3 = Ok
          L1_3 = L1_3.print
          L1_3 = L1_3.error
          L2_3 = A0_3
          L1_3(L2_3)
      end
    end
    else
      L1_3 = print
      L2_3 = "Error Loading App Config Files"
      L1_3(L2_3)
      L1_3 = print
      L2_3 = A0_3
      L1_3(L2_3)
    end
    L1_3 = false
    return L1_3
  end
  L1_2 = L1_2(L2_2, L3_2)
  return L1_2
end
L1_1(L2_1, L3_1)
L1_1 = exports
L2_1 = "getConfig"
function L3_1()
  local L0_2, L1_2
  L0_2 = Config
  return L0_2
end
L1_1(L2_1, L3_1)
function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = xpcall
  function L3_2()
    local L0_3, L1_3
    L0_3 = exports
    L1_3 = A0_2
    L0_3 = L0_3[L1_3]
    L1_3 = A1_2
    L0_3 = L0_3[L1_3]
    L0_3 = nil ~= L0_3
    return L0_3
  end
  function L4_2()
    local L0_3, L1_3
  end
  return L2_2(L3_2, L4_2)
end
hasExports = L1_1
function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = Config
  L2_2 = L2_2.DEBUG
  if not L2_2 then
    return
  end
  L2_2 = print
  L3_2 = "OKOK_PHONE_DEBUG:START %s"
  L4_2 = L3_2
  L3_2 = L3_2.format
  L5_2 = A1_2 or L5_2
  if not A1_2 then
    L5_2 = ""
  end
  L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = type
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  if "table" == L2_2 then
    L2_2 = print
    L3_2 = json
    L3_2 = L3_2.encode
    L4_2 = A0_2
    L5_2 = {}
    L5_2.indent = true
    L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
    L2_2(L3_2, L4_2, L5_2)
  else
    L2_2 = print
    L3_2 = A0_2
    L2_2(L3_2)
  end
  L2_2 = print
  L3_2 = "OKOK_PHONE_DEBUG:END %s"
  L4_2 = L3_2
  L3_2 = L3_2.format
  L5_2 = A1_2 or L5_2
  if not A1_2 then
    L5_2 = ""
  end
  L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
  L2_2(L3_2, L4_2, L5_2)
end
okDebug = L1_1
function L1_1(...)
  local L0_2, L1_2, L2_2
  L0_2 = Config
  L0_2 = L0_2.DEBUG
  if not L0_2 then
    return
  end
  L0_2 = print
  L1_2 = "*OK*"
  L2_2 = ...
  L0_2(L1_2, L2_2)
end
okPrint = L1_1
function L1_1(A0_2)
  local L1_2, L2_2
  L1_2 = GetResourceState
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  L1_2 = "started" == L1_2
  return L1_2
end
isResourceRunning = L1_1
function L1_1()
  local L0_2, L1_2
  L0_2 = exports
  L1_2 = ResourceName
  L0_2 = L0_2[L1_2]
  L1_2 = L0_2
  L0_2 = L0_2.genNanoId
  return L0_2(L1_2)
end
genUUID = L1_1
function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = AddEventHandler
  L4_2 = "__cfx_export_%s_%s"
  L5_2 = L4_2
  L4_2 = L4_2.format
  L6_2 = A0_2
  L7_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end
exportProvider = L1_1
function L1_1()
  local L0_2, L1_2, L2_2, L3_2
  L0_2 = Ok
  L0_2 = L0_2.require
  L1_2 = "shared.framework"
  L0_2 = L0_2(L1_2)
  L1_2 = L0_2.name
  CurrentFramework = L1_2
  L1_2 = L0_2.funcs
  Framework = L1_2
  L1_2 = OkPhone
  L1_2 = L1_2.Testing
  L1_2 = L1_2.test
  L2_2 = "Framework loaded"
  function L3_2()
    local L0_3, L1_3
    L0_3 = CurrentFramework
    L0_3 = nil ~= L0_3
    return L0_3
  end
  L1_2(L2_2, L3_2)
end
getFramework = L1_1
L1_1 = {}
L1_1.ox_inventory = "ox"
L1_1["qs-inventory"] = "qs"
L1_1["codem-inventory"] = "codem"
L1_1.core_inventory = "core"
L1_1.origen_inventory = "origen"
L1_1["tgiann-inventory"] = "tgiann"
L1_1["ps-inventory"] = "qb"
L1_1["lj-inventory"] = "qb"
L1_1["qb-inventory"] = "qb"
L1_1.ak47_inventory = "ak47"
L1_1.ak47_qb_inventory = "ak47"
L2_1 = Config
L2_1 = L2_1.Inventory
if "auto" == L2_1 then
  L2_1 = AddEventHandler
  L3_1 = "onResourceStart"
  function L4_1(A0_2)
    local L1_2, L2_2, L3_2
    L1_2 = L1_1
    L1_2 = L1_2[A0_2]
    if L1_2 then
      L1_2 = Config
      L2_2 = L1_1
      L2_2 = L2_2[A0_2]
      L1_2.Inventory = L2_2
      L1_2 = OkPhone
      L1_2 = L1_2.Debug
      L1_2 = L1_2.log
      L2_2 = "Detected inventory:"
      L3_2 = Config
      L3_2 = L3_2.Inventory
      L1_2(L2_2, L3_2)
    end
  end
  L2_1(L3_1, L4_1)
  L2_1 = OkPhone
  L2_1 = L2_1.Testing
  L2_1 = L2_1.test
  L3_1 = "Auto-detect inventory"
  function L4_1()
    local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
    L0_2 = false
    L1_2 = pairs
    L2_2 = L1_1
    L1_2, L2_2, L3_2, L4_2 = L1_2(L2_2)
    for L5_2, L6_2 in L1_2, L2_2, L3_2, L4_2 do
      L7_2 = GetResourceState
      L8_2 = L5_2
      L7_2 = L7_2(L8_2)
      if "started" == L7_2 then
        L7_2 = Config
        L7_2.Inventory = L6_2
        L0_2 = true
        break
      end
    end
    if not L0_2 then
      L1_2 = Config
      L1_2 = L1_2.Phone
      L1_2 = L1_2.item
      L1_2.unique_phones = false
      L1_2 = Ok
      L1_2 = L1_2.print
      L1_2 = L1_2.warning
      L2_2 = "No compatible inventory found, disabling unique phones"
      L1_2(L2_2)
    end
    L1_2 = true
    return L1_2
  end
  L2_1(L3_1, L4_1)
else
  L2_1 = Config
  L2_1 = L2_1.Inventory
  if "ps" == L2_1 then
    L2_1 = Config
    L2_1.Inventory = "qb"
  else
    L2_1 = Config
    L2_1 = L2_1.Inventory
    if "lj" == L2_1 then
      L2_1 = Config
      L2_1.Inventory = "qb"
    end
  end
end
L2_1 = OkPhone
L2_1 = L2_1.Testing
L2_1 = L2_1.test
L3_1 = "Load locales"
function L4_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2
  L0_2 = LoadJson
  L1_2 = "locales.%s"
  L2_2 = L1_2
  L1_2 = L1_2.format
  L3_2 = Config
  L3_2 = L3_2.locale
  L1_2, L2_2, L3_2, L4_2 = L1_2(L2_2, L3_2)
  L0_2 = L0_2(L1_2, L2_2, L3_2, L4_2)
  L1_2 = setmetatable
  L2_2 = L0_2
  L3_2 = {}
  function L4_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
    L2_3 = rawset
    L3_3 = A0_3
    L4_3 = A1_3
    L5_3 = "key '%s' not found"
    L6_3 = L5_3
    L5_3 = L5_3.format
    L7_3 = A1_3
    L5_3, L6_3, L7_3 = L5_3(L6_3, L7_3)
    L2_3(L3_3, L4_3, L5_3, L6_3, L7_3)
    L2_3 = A0_3[A1_3]
    return L2_3
  end
  L3_2.__index = L4_2
  L1_2 = L1_2(L2_2, L3_2)
  Locales = L1_2
  L1_2 = Locales
  L1_2 = nil ~= L1_2
  return L1_2
end
L2_1(L3_1, L4_1)
L2_1 = table
function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = 0
  L2_2 = pairs
  L3_2 = A0_2
  L2_2, L3_2, L4_2, L5_2 = L2_2(L3_2)
  for L6_2 in L2_2, L3_2, L4_2, L5_2 do
    L1_2 = L1_2 + 1
  end
  return L1_2
end
L2_1.lenght = L3_1
function L2_1()
  local L0_2, L1_2, L2_2
  L0_2 = L0_1
  if "client" == L0_2 then
    L0_2 = OkPhone
    L0_2 = L0_2.Testing
    L0_2 = L0_2.test
    L1_2 = "Load client utilities"
    function L2_2()
      local L0_3, L1_3
      L0_3 = Ok
      L0_3 = L0_3.require
      L1_3 = "client.open.voice"
      L0_3 = L0_3(L1_3)
      voiceHandler = L0_3
      L0_3 = Ok
      L0_3 = L0_3.require
      L1_3 = "client.open.notify"
      L0_3(L1_3)
      L0_3 = Ok
      L0_3 = L0_3.require
      L1_3 = "bridge.client.notify"
      L0_3(L1_3)
      L0_3 = true
      return L0_3
    end
    L0_2(L1_2, L2_2)
  else
    L0_2 = OkPhone
    L0_2 = L0_2.Testing
    L0_2 = L0_2.test
    L1_2 = "Load server utilities"
    function L2_2()
      local L0_3, L1_3, L2_3, L3_3
      L0_3 = Ok
      L0_3 = L0_3.require
      L1_3 = "server.open.functions"
      L0_3 = L0_3(L1_3)
      Utils = L0_3
      function L0_3(A0_4, ...)
        local L1_4, L2_4, L3_4, L4_4, L5_4
        L1_4 = xpcall
        L2_4 = Utils
        L2_4 = L2_4[A0_4]
        function L3_4(A0_5)
          local L1_5, L2_5, L3_5
          L1_5 = print
          L2_5 = "ERROR During internal exports call"
          L3_5 = A0_4
          L1_5(L2_5, L3_5)
          L1_5 = print
          L2_5 = A0_5
          L1_5(L2_5)
        end
        L4_4 = Utils
        L5_4 = ...
        L1_4, L2_4 = L1_4(L2_4, L3_4, L4_4, L5_4)
        if L1_4 then
          return L2_4
        end
        L3_4 = nil
        return L3_4
      end
      L1_3 = exports
      L2_3 = "utilsCaller"
      L3_3 = L0_3
      L1_3(L2_3, L3_3)
      function L1_3(A0_4, A1_4)
        local L2_4, L3_4, L4_4, L5_4
        L2_4 = TriggerClientEvent
        L3_4 = "okokPhone:Client:NotifyDI"
        L4_4 = A0_4
        L5_4 = A1_4
        L2_4(L3_4, L4_4, L5_4)
      end
      notifyDI = L1_3
      L1_3 = exports
      L2_3 = "notifyDI"
      L3_3 = notifyDI
      L1_3(L2_3, L3_3)
      L1_3 = GetConvar
      L2_3 = "onesync"
      L3_3 = "false"
      L1_3 = L1_3(L2_3, L3_3)
      if "on" ~= L1_3 then
        L1_3 = Ok
        if L1_3 then
          L1_3 = Ok
          L1_3 = L1_3.print
          if L1_3 then
            L1_3 = Ok
            L1_3 = L1_3.print
            L1_3 = L1_3.error
            if L1_3 then
              L1_3 = Ok
              L1_3 = L1_3.print
              L1_3 = L1_3.error
              L2_3 = "Onesync Infinity not active, please enable it in order to use this script. (set onesync on)"
              L1_3(L2_3)
          end
        end
        else
          L1_3 = print
          L2_3 = "ERROR: Onesync Infinity not active, please enable it in order to use this script. (set onesync on)"
          L1_3(L2_3)
        end
      end
      L1_3 = GetResourceState
      L2_3 = "okokBilling"
      L1_3 = L1_3(L2_3)
      if "started" == L1_3 then
        L1_3 = hasExports
        L2_3 = "okokBilling"
        L3_3 = "getConfig"
        L1_3 = L1_3(L2_3, L3_3)
        if not L1_3 then
          L1_3 = Ok
          if L1_3 then
            L1_3 = Ok
            L1_3 = L1_3.print
            if L1_3 then
              L1_3 = Ok
              L1_3 = L1_3.print
              L1_3 = L1_3.error
              if L1_3 then
                L1_3 = Ok
                L1_3 = L1_3.print
                L1_3 = L1_3.error
                L2_3 = "okokBilling export not found, please update the resource to the latest version!"
                L1_3(L2_3)
            end
          end
          else
            L1_3 = print
            L2_3 = "ERROR: okokBilling export not found, please update the resource to the latest version!"
            L1_3(L2_3)
          end
        end
      end
      L1_3 = GetResourceState
      L2_3 = "okokGarage"
      L1_3 = L1_3(L2_3)
      if "started" == L1_3 then
        L1_3 = hasExports
        L2_3 = "okokGarage"
        L3_3 = "getConfig"
        L1_3 = L1_3(L2_3, L3_3)
        if not L1_3 then
          L1_3 = Ok
          if L1_3 then
            L1_3 = Ok
            L1_3 = L1_3.print
            if L1_3 then
              L1_3 = Ok
              L1_3 = L1_3.print
              L1_3 = L1_3.error
              if L1_3 then
                L1_3 = Ok
                L1_3 = L1_3.print
                L1_3 = L1_3.error
                L2_3 = "okokGarages export not found, please update the resource to the latest version!"
                L1_3(L2_3)
            end
          end
          else
            L1_3 = print
            L2_3 = "ERROR: okokGarages export not found, please update the resource to the latest version!"
            L1_3(L2_3)
          end
        end
      end
      L1_3 = true
      return L1_3
    end
    L0_2(L1_2, L2_2)
  end
end
function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L2_2 = A0_2
  L1_2 = A0_2.sub
  L3_2 = 1
  L4_2 = 1
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  L2_2 = L1_2
  L1_2 = L1_2.upper
  L1_2 = L1_2(L2_2)
  L3_2 = A0_2
  L2_2 = A0_2.sub
  L4_2 = 2
  L2_2 = L2_2(L3_2, L4_2)
  L1_2 = L1_2 .. L2_2
  return L1_2
end
capitalizeString = L3_1
L3_1 = OkPhone
L3_1 = L3_1.Testing
L3_1 = L3_1.test
L4_1 = "Framework initialization"
function L5_1()
  local L0_2, L1_2
  L0_2 = getFramework
  L0_2()
  L0_2 = CurrentFramework
  L0_2 = nil ~= L0_2
  return L0_2
end
L3_1(L4_1, L5_1)
L3_1 = OkPhone
L3_1 = L3_1.Testing
L3_1 = L3_1.test
L4_1 = "Utils initialization"
function L5_1()
  local L0_2, L1_2
  L0_2 = L2_1
  L0_2()
  L0_2 = true
  return L0_2
end
L3_1(L4_1, L5_1)
if "client" == L0_1 then
  L3_1 = OkPhone
  L3_1 = L3_1.Testing
  L3_1 = L3_1.test
  L4_1 = "Load client bridges"
  function L5_1()
    local L0_2, L1_2, L2_2
    L0_2 = CurrentFramework
    if "esx" == L0_2 then
      L0_2 = GetResourceState
      L1_2 = "okokBossMenu"
      L0_2 = L0_2(L1_2)
      if "started" == L0_2 then
        L0_2 = Config
        L0_2 = L0_2.Work
        L1_2 = exports
        L1_2 = L1_2.okokBossMenu
        L2_2 = L1_2
        L1_2 = L1_2.getBossGrades
        L1_2 = L1_2(L2_2)
        L0_2.bossGrades = L1_2
      end
      L0_2 = AddEventHandler
      L1_2 = "onResourceStart"
      function L2_2(A0_3)
        local L1_3, L2_3, L3_3
        if "okokBossMenu" == A0_3 then
          L1_3 = Config
          L1_3 = L1_3.Work
          L2_3 = exports
          L2_3 = L2_3.okokBossMenu
          L3_3 = L2_3
          L2_3 = L2_3.getBossGrades
          L2_3 = L2_3(L3_3)
          L1_3.bossGrades = L2_3
        end
      end
      L0_2(L1_2, L2_2)
    end
    L0_2 = true
    return L0_2
  end
  L3_1(L4_1, L5_1)
elseif "server" == L0_1 then
  L3_1 = OkPhone
  L3_1 = L3_1.Testing
  L3_1 = L3_1.test
  L4_1 = "Load server bridges"
  function L5_1()
    local L0_2, L1_2
    L0_2 = pcall
    function L1_2()
      local L0_3, L1_3
      L0_3 = Ok
      L0_3 = L0_3.require
      L1_3 = "bridge.server.garage.main"
      L0_3(L1_3)
    end
    L0_2 = L0_2(L1_2)
    return L0_2
  end
  L3_1(L4_1, L5_1)
end
L3_1 = IsDev
if L3_1 then
  L3_1 = OkPhone
  L3_1 = L3_1.Testing
  L3_1 = L3_1.printResults
  L3_1()
end
