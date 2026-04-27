local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1
L0_1 = Ok
L0_1 = L0_1.require
L1_1 = "client.open.events"
L0_1(L1_1)
L0_1 = Ok
L0_1 = L0_1.require
L1_1 = "client.open.garage"
L0_1(L1_1)
L0_1 = Ok
L0_1 = L0_1.require
L1_1 = "client.open.death_screen"
L0_1(L1_1)
L0_1 = Ok
L0_1 = L0_1.require
L1_1 = "client.open.keybinds"
L0_1(L1_1)
L0_1 = Ok
L0_1 = L0_1.require
L1_1 = "client.open.functions"
L0_1 = L0_1(L1_1)
L1_1 = GetNameOfZone
L2_1 = GetZoneScumminess
L3_1 = GetZoneAtCoords
L4_1 = GetEntityCoords
L5_1 = IsPedSwimming
L6_1 = PlayerPedId
function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = ipairs
  L2_2 = A0_2
  L1_2, L2_2, L3_2, L4_2 = L1_2(L2_2)
  for L5_2, L6_2 in L1_2, L2_2, L3_2, L4_2 do
    L7_2 = DisableControlAction
    L8_2 = 0
    L9_2 = L6_2
    L10_2 = true
    L7_2(L8_2, L9_2, L10_2)
  end
end
isDead = nil
zoneSignal = 0
L8_1 = {}
L8_1.imei = nil
L8_1.unlocked = false
L8_1.cameraMode = false
phoneState = L8_1
function L8_1()
  local L0_2, L1_2
  L0_2 = true
  return L0_2
end
hasPhone = L8_1
L8_1 = Config
L8_1 = L8_1.Phone
L8_1 = L8_1.item
L8_1 = L8_1.enabled
if L8_1 then
  function L8_1()
    local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
    L0_2 = L0_1
    L1_2 = L0_2
    L0_2 = L0_2.getItems
    L0_2 = L0_2(L1_2)
    if not L0_2 then
      L1_2 = false
      return L1_2
    end
    L1_2 = phoneState
    L1_2 = L1_2.imei
    L2_2 = Config
    L2_2 = L2_2.Phone
    L2_2 = L2_2.item
    L2_2 = L2_2.name
    L3_2 = pairs
    L4_2 = L0_2
    L3_2, L4_2, L5_2, L6_2 = L3_2(L4_2)
    for L7_2, L8_2 in L3_2, L4_2, L5_2, L6_2 do
      L9_2 = L8_2.name
      if L9_2 == L2_2 then
        if L1_2 then
          L9_2 = L8_2.metadata
          if L9_2 then
            L9_2 = L9_2.imei
          end
          if L9_2 ~= L1_2 then
            L9_2 = L8_2.info
            if L9_2 then
              L9_2 = L9_2.imei
            end
            if L9_2 ~= L1_2 then
              goto lbl_37
            end
          end
        end
        L9_2 = true
        do return L9_2 end
        ::lbl_37::
        L9_2 = true
        return L9_2
      end
    end
    L3_2 = false
    return L3_2
  end
  hasPhone = L8_1
end
function L8_1()
  local L0_2, L1_2
  L0_2 = {}
  L0_2.imei = nil
  L0_2.unlocked = false
  L0_2.cameraMode = false
  phoneState = L0_2
end
function L9_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = type
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  if "string" == L1_2 then
    L1_2 = L9_1
    L2_2 = json
    L2_2 = L2_2.decode
    L3_2 = A0_2
    L2_2, L3_2 = L2_2(L3_2)
    return L1_2(L2_2, L3_2)
  end
  return A0_2
end
function L10_1()
  local L0_2, L1_2
  L0_2 = CreateThread
  function L1_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
    L0_3 = GetGameTimer
    L0_3 = L0_3()
    while true do
      L1_3 = GetGameTimer
      L1_3 = L1_3()
      L1_3 = L1_3 - L0_3
      L2_3 = 1000
      if L1_3 > L2_3 then
        L1_3 = true
        return L1_3
      end
      L1_3 = L7_1
      L2_3 = {}
      L3_3 = 1
      L4_3 = 2
      L5_3 = 24
      L6_3 = 25
      L7_3 = 44
      L2_3[1] = L3_3
      L2_3[2] = L4_3
      L2_3[3] = L5_3
      L2_3[4] = L6_3
      L2_3[5] = L7_3
      L1_3(L2_3)
      L1_3 = Wait
      L2_3 = 0
      L1_3(L2_3)
    end
  end
  L0_2(L1_2)
end
function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = LocalPlayer
  L1_2 = L1_2.state
  L1_2 = L1_2["okokPhone:isDisabled"]
  if L1_2 then
    return
  end
  L1_2 = L0_1
  L2_2 = L1_2
  L1_2 = L1_2.isDead
  L1_2 = L1_2(L2_2)
  if L1_2 then
    return
  end
  L1_2 = GetPhoneState
  L1_2 = L1_2()
  if L1_2 then
    L1_2 = closePhone
    L1_2()
    return
  else
    L1_2 = L10_1
    L1_2()
    L1_2 = phoneState
    L1_2 = L1_2.imei
    L2_2 = A0_2.phoneData
    L2_2 = L2_2.imei
    if L1_2 ~= L2_2 then
      L1_2 = L8_1
      L1_2()
    end
    L1_2 = phoneState
    L2_2 = A0_2.phoneData
    L2_2 = L2_2.imei
    L1_2.imei = L2_2
    L1_2 = phoneState
    L2_2 = A0_2.isOwner
    L1_2.unlocked = L2_2
    L1_2 = SetNuiFocus
    L2_2 = true
    L3_2 = true
    L1_2(L2_2, L3_2)
    L1_2 = SetNuiFocusKeepInput
    L2_2 = true
    L1_2(L2_2)
    L1_2 = fetchNUI
    L2_2 = "openPhone"
    L3_2 = {}
    L4_2 = phoneState
    L4_2 = L4_2.unlocked
    L3_2.unlocked = L4_2
    L4_2 = A0_2.phoneData
    L3_2.phoneData = L4_2
    L1_2(L2_2, L3_2)
  end
  L1_2 = SetPhoneState
  L2_2 = true
  L1_2(L2_2)
end
function L12_1()
  local L0_2, L1_2, L2_2, L3_2
  L0_2 = SetInterval
  function L1_2()
    local L0_3, L1_3
    L0_3 = DisableFrontendThisFrame
    L0_3()
  end
  L0_2 = L0_2(L1_2)
  L1_2 = SetNuiFocus
  L2_2 = false
  L3_2 = false
  L1_2(L2_2, L3_2)
  L1_2 = SetNuiFocusKeepInput
  L2_2 = false
  L1_2(L2_2)
  L1_2 = fetchNUI
  L2_2 = "hidePhone"
  L1_2(L2_2)
  L1_2 = SetPhoneState
  L2_2 = false
  L1_2(L2_2)
  L1_2 = animations
  L2_2 = L1_2
  L1_2 = L1_2.clearProp
  L1_2(L2_2)
  L1_2 = SetTimeout
  L2_2 = 1000
  function L3_2()
    local L0_3, L1_3
    L0_3 = ClearInterval
    L1_3 = L0_2
    L0_3(L1_3)
  end
  L1_2(L2_2, L3_2)
end
closePhone = L12_1
L12_1 = exports
L13_1 = "closePhone"
L14_1 = closePhone
L12_1(L13_1, L14_1)
L12_1 = RegisterNUIServer
L13_1 = "os:saveStorage"
L12_1(L13_1)
L12_1 = RegisterNUIServer
L13_1 = "qrCodeScanned"
L12_1(L13_1)
L12_1 = RegisterNUIServer
L13_1 = "notifications:delete"
L12_1(L13_1)
L12_1 = RegisterNUIServer
L13_1 = "notifications:deleteAll"
L12_1(L13_1)
L12_1 = RegisterNUIServer
L13_1 = "notifications:toggleDisabled"
L12_1(L13_1)
L12_1 = RegisterNUIServerCallback
L13_1 = "notifications:get"
L12_1(L13_1)
L12_1 = RegisterNUIServerCallback
L13_1 = "notifications:getDisabled"
L12_1(L13_1)
L12_1 = RegisterNUIServerCallback
L13_1 = "getTurnServerSettings"
L12_1(L13_1)
L12_1 = RegisterNetEventOK
L13_1 = "NotifyDynamicIsland"
L14_1 = notifyDI
L12_1(L13_1, L14_1)
L12_1 = RegisterNetEventOK
L13_1 = "UsePhone"
function L14_1(A0_2)
  local L1_2, L2_2
  L1_2 = source
  if nil == L1_2 then
    return
  end
  L1_2 = L11_1
  L2_2 = A0_2
  L1_2(L2_2)
end
L12_1(L13_1, L14_1)
L12_1 = RegisterNetEventOK
L13_1 = "resetPhone"
function L14_1()
  local L0_2, L1_2
  L0_2 = closePhone
  L0_2()
  L0_2 = L8_1
  L0_2()
  L0_2 = fetchNUI
  L1_2 = "resetPhone"
  L0_2(L1_2)
end
L12_1(L13_1, L14_1)
L12_1 = RegisterNetEventOK
L13_1 = "fixPhone"
function L14_1()
  local L0_2, L1_2
  L0_2 = closePhone
  L0_2()
end
L12_1(L13_1, L14_1)
L12_1 = RegisterNetEventOK
L13_1 = "NotifyNewContactReceived"
function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = {}
  L3_2 = A0_2.name
  L2_2.title = L3_2
  L2_2.text = "Was added to your contacts"
  L3_2 = A0_2.avatar
  L2_2.icon = L3_2
  L2_2.duration = 5000
  L3_2 = notifyDI
  L4_2 = L2_2
  L3_2(L4_2)
  L3_2 = fetchNUI
  L4_2 = "refreshContacts"
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
end
L12_1(L13_1, L14_1)
L12_1 = RegisterNetEventOK
L13_1 = "receivePushNotification"
function L14_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = fetchNUI
  L2_2 = "pushNotification"
  L3_2 = A0_2
  L1_2(L2_2, L3_2)
end
L12_1(L13_1, L14_1)
L12_1 = RegisterNetEventOK
L13_1 = "ClosePhone"
function L14_1()
  local L0_2, L1_2
  L0_2 = closePhone
  L0_2()
end
L12_1(L13_1, L14_1)
L12_1 = RegisterNetEventOK
L13_1 = "SetupPhone"
function L14_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = phoneState
  L1_2.imei = A0_2
  L1_2 = SetPhoneState
  L2_2 = true
  L1_2(L2_2)
  L1_2 = SetNuiFocus
  L2_2 = true
  L3_2 = true
  L1_2(L2_2, L3_2)
  L1_2 = SetNuiFocusKeepInput
  L2_2 = true
  L1_2(L2_2)
  L1_2 = fetchNUI
  L2_2 = "setupPhone"
  L1_2(L2_2)
  L1_2 = SetPhoneState
  L2_2 = true
  L1_2(L2_2)
end
L12_1(L13_1, L14_1)
L12_1 = RegisterNetEventOK
L13_1 = "setClipBoard"
function L14_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = type
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  if "string" == L1_2 then
    L1_2 = SetNuiFocus
    L2_2 = true
    L3_2 = false
    L1_2(L2_2, L3_2)
    L1_2 = fetchNUI
    L2_2 = "setClipBoard"
    L3_2 = A0_2
    L1_2(L2_2, L3_2)
    L1_2 = Wait
    L2_2 = 250
    L1_2(L2_2)
    L1_2 = SetNuiFocus
    L2_2 = false
    L3_2 = false
    L1_2(L2_2, L3_2)
  end
end
L12_1(L13_1, L14_1)
L12_1 = RegisterNetEventOK
L13_1 = "equipPhone"
function L14_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = source
  if "" ~= L1_2 then
    L1_2 = phoneState
    L2_2 = A0_2.imei
    L1_2.imei = L2_2
    L1_2 = fetchNUI
    L2_2 = "setPhoneData"
    L3_2 = A0_2
    L1_2(L2_2, L3_2)
  end
end
L12_1(L13_1, L14_1)
L12_1 = RegisterNUIServerCallback
L13_1 = "finishPhoneSetup"
L12_1(L13_1)
L12_1 = RegisterNUIServer
L13_1 = "updateNotifications"
L12_1(L13_1)
L12_1 = RegisterNUIServer
L13_1 = "clock:updateClock"
L12_1(L13_1)
L12_1 = Config
L12_1 = L12_1.ServerSideUploads
if false == L12_1 then
  L12_1 = RegisterNUIServerCallback
  L13_1 = "getApiKeys"
  L12_1(L13_1)
end
L12_1 = RegisterNuiCallback
L13_1 = "getConfig"
function L14_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2
  L3_2 = Config
  L2_2(L3_2)
end
L12_1(L13_1, L14_1)
L12_1 = RegisterNuiCallback
L13_1 = "getLocales"
function L14_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2
  L3_2 = Locales
  L2_2(L3_2)
end
L12_1(L13_1, L14_1)
L12_1 = RegisterNuiCallback
L13_1 = "isInVehicle"
function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2
  L3_2 = IsPedInAnyVehicle
  L4_2 = L6_1
  L4_2 = L4_2()
  L5_2 = false
  L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
  return L2_2(L3_2, L4_2, L5_2)
end
L12_1(L13_1, L14_1)
L12_1 = RegisterNuiCallback
L13_1 = "unlockPhone"
function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = triggerServerCallback
  L3_2 = "unlockPhone"
  L4_2 = A0_2.pincode
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A1_2
  L4_2 = L2_2
  L3_2(L4_2)
end
L12_1(L13_1, L14_1)
L12_1 = RegisterNuiCallback
L13_1 = "isUnlocked"
function L14_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2
  L3_2 = phoneState
  L3_2 = L3_2.unlocked
  L2_2(L3_2)
end
L12_1(L13_1, L14_1)
L12_1 = RegisterNuiCallback
L13_1 = "getServerIpAndResourceName"
function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = GetCurrentServerEndpoint
  L2_2 = L2_2()
  L3_2 = "https://"
  L4_2 = triggerServerCallback
  L5_2 = "GetServerWebURL"
  L4_2 = L4_2(L5_2)
  L3_2 = L3_2 .. L4_2
  L4_2 = GetCurrentResourceName
  L4_2 = L4_2()
  L5_2 = A1_2
  L6_2 = {}
  L6_2.ip = L2_2
  L6_2.resourceName = L4_2
  L6_2.webUrl = L3_2
  L5_2(L6_2)
end
L12_1(L13_1, L14_1)
L12_1 = RegisterNuiCallback
L13_1 = "closePhone"
function L14_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = closePhone
  L2_2()
  L2_2 = A1_2
  L3_2 = true
  L2_2(L3_2)
end
L12_1(L13_1, L14_1)
L12_1 = RegisterNuiCallback
L13_1 = "getCurrentCoords"
function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L4_1
  L3_2 = L6_1
  L3_2, L4_2, L5_2 = L3_2()
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L3_2 = A1_2
  L4_2 = {}
  L5_2 = L2_2.x
  L4_2.x = L5_2
  L5_2 = L2_2.y
  L4_2.y = L5_2
  L5_2 = L2_2.z
  L4_2.z = L5_2
  L3_2(L4_2)
end
L12_1(L13_1, L14_1)
L12_1 = RegisterNuiCallback
L13_1 = "getPhoneVersion"
function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = GetResourceMetadata
  L3_2 = GetCurrentResourceName
  L3_2 = L3_2()
  L4_2 = "version"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A1_2
  L4_2 = L2_2
  L3_2(L4_2)
end
L12_1(L13_1, L14_1)
L12_1 = RegisterNUIServer
L13_1 = "setCurrentChat"
L12_1(L13_1)
L12_1 = RegisterNuiCallback
L13_1 = "getCharId"
function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L0_1
  L3_2 = L2_2
  L2_2 = L2_2.getCharId
  L2_2 = L2_2(L3_2)
  L3_2 = A1_2
  L4_2 = L2_2
  L3_2(L4_2)
end
L12_1(L13_1, L14_1)
L12_1 = RegisterNuiCallback
L13_1 = "setWayPoint"
function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L9_1
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L3_2 = A1_2
    L4_2 = false
    return L3_2(L4_2)
  end
  L3_2 = SetNewWaypoint
  L4_2 = L2_2.x
  L5_2 = L2_2.y
  L3_2(L4_2, L5_2)
  L3_2 = A1_2
  L4_2 = true
  L3_2(L4_2)
end
L12_1(L13_1, L14_1)
L12_1 = {}
L13_1 = exports
L14_1 = "getMedia"
function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = GetPhoneState
  L1_2 = L1_2()
  if not L1_2 then
    L1_2 = ExecuteCommand
    L2_2 = Config
    L2_2 = L2_2.Phone
    L2_2 = L2_2.command
    L2_2 = L2_2.name
    L1_2(L2_2)
  end
  L1_2 = promise
  L2_2 = L1_2
  L1_2 = L1_2.new
  L1_2 = L1_2(L2_2)
  L2_2 = GetGameTimer
  L2_2 = L2_2()
  L3_2 = fetchNUI
  L4_2 = "getMedia"
  L5_2 = {}
  L5_2.filter = A0_2
  L5_2.id = L2_2
  L3_2(L4_2, L5_2)
  L3_2 = L12_1
  L3_2[L2_2] = L1_2
  L3_2 = Citizen
  L3_2 = L3_2.Await
  L4_2 = L1_2
  L3_2 = L3_2(L4_2)
  return L3_2
end
L13_1(L14_1, L15_1)
L13_1 = RegisterNuiCallback
L14_1 = "getMedia:response"
function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2.id
  L2_2 = L12_1
  L2_2 = L2_2[L3_2]
  L3_2 = L2_2
  L2_2 = L2_2.resolve
  L4_2 = A0_2.media
  L2_2(L3_2, L4_2)
  L2_2 = A1_2
  L3_2 = true
  L2_2(L3_2)
end
L13_1(L14_1, L15_1)
L13_1 = Config
L13_1 = L13_1.Phone
L13_1 = L13_1.command
L13_1 = L13_1.keybinding
L13_1 = L13_1.enabled
if L13_1 then
  L13_1 = Ok
  L13_1 = L13_1.addKeybind
  L14_1 = {}
  L15_1 = Config
  L15_1 = L15_1.Phone
  L15_1 = L15_1.command
  L15_1 = L15_1.keybinding
  L15_1 = L15_1.name
  L14_1.name = L15_1
  L14_1.description = "Open OKOK Phone"
  L15_1 = Config
  L15_1 = L15_1.Phone
  L15_1 = L15_1.command
  L15_1 = L15_1.keybinding
  L15_1 = L15_1.key
  L14_1.defaultKey = L15_1
  function L15_1(A0_2)
    local L1_2, L2_2
    L1_2 = IsPedSwimmingUnderWater
    L2_2 = L6_1
    L2_2 = L2_2()
    L1_2 = L1_2(L2_2)
    if L1_2 then
      return
    end
    L1_2 = ExecuteCommand
    L2_2 = Config
    L2_2 = L2_2.Phone
    L2_2 = L2_2.command
    L2_2 = L2_2.name
    L1_2(L2_2)
  end
  L14_1.onPressed = L15_1
  L13_1(L14_1)
  L13_1 = okPrint
  L14_1 = "Keybind Registered"
  L13_1(L14_1)
end
L13_1 = AddEventHandler
L14_1 = "onResourceStop"
function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = GetCurrentResourceName
  L1_2 = L1_2()
  if A0_2 == L1_2 then
    L1_2 = ClearPedTasks
    L2_2 = L6_1
    L2_2, L3_2, L4_2, L5_2, L6_2 = L2_2()
    L1_2(L2_2, L3_2, L4_2, L5_2, L6_2)
    L1_2 = RenderScriptCams
    L2_2 = false
    L3_2 = false
    L4_2 = 0
    L5_2 = true
    L6_2 = true
    L1_2(L2_2, L3_2, L4_2, L5_2, L6_2)
    L1_2 = animations
    L2_2 = L1_2
    L1_2 = L1_2.clearProp
    L1_2(L2_2)
    L1_2 = voiceHandler
    L1_2 = L1_2.setCallChannel
    L2_2 = 0
    L1_2(L2_2)
  end
end
L13_1(L14_1, L15_1)
L13_1 = nil
L14_1 = 0
L15_1 = 5000
L16_1 = SetInterval
function L17_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L0_2 = GetGameTimer
  L0_2 = L0_2()
  L1_2 = L6_1
  L1_2 = L1_2()
  L2_2 = L4_1
  L3_2 = L1_2
  L2_2 = L2_2(L3_2)
  L3_2 = L0_1
  L4_2 = L3_2
  L3_2 = L3_2.isDead
  L3_2 = L3_2(L4_2)
  L4_2 = L14_1
  L4_2 = L0_2 - L4_2
  L5_2 = L15_1
  if L4_2 >= L5_2 then
    L14_1 = L0_2
    L4_2 = fetchNUI
    L5_2 = "updateClock"
    L6_2 = {}
    L7_2 = GetClockHours
    L7_2 = L7_2()
    L6_2.hours = L7_2
    L7_2 = GetClockMinutes
    L7_2 = L7_2()
    L6_2.minutes = L7_2
    L4_2(L5_2, L6_2)
  end
  if L3_2 then
    L4_2 = isDead
    if not L4_2 then
      L4_2 = voiceHandler
      L4_2 = L4_2.removePlayerFromRadio
      L4_2()
      L4_2 = fetchNUI
      L5_2 = "closeApp"
      L4_2(L5_2)
    end
  end
  L4_2 = isDead
  if L3_2 ~= L4_2 then
    isDead = L3_2
    L4_2 = TriggerEvent
    L5_2 = "okokPhone:client:deadStateUpdate"
    L6_2 = L3_2
    L4_2(L5_2, L6_2)
    L4_2 = fetchNUI
    L5_2 = "isPlayerDead"
    L6_2 = isDead
    L4_2(L5_2, L6_2)
    L4_2 = LocalPlayer
    L4_2 = L4_2.state
    L5_2 = L4_2
    L4_2 = L4_2.set
    L6_2 = "okokPhone:isDead"
    L7_2 = L3_2
    L8_2 = true
    L4_2(L5_2, L6_2, L7_2, L8_2)
  end
  L4_2 = L5_1
  L5_2 = L1_2
  L4_2 = L4_2(L5_2)
  L5_2 = lastSwimState
  if L5_2 ~= L4_2 then
    lastSwimState = L4_2
    L5_2 = LocalPlayer
    L5_2 = L5_2.state
    L6_2 = L5_2
    L5_2 = L5_2.set
    L7_2 = "okokPhone:isSwiming"
    L8_2 = L4_2
    L9_2 = true
    L5_2(L6_2, L7_2, L8_2, L9_2)
    if L4_2 then
      L5_2 = closePhone
      L5_2()
    end
  end
  L5_2 = L13_1
  if L5_2 then
    L5_2 = L13_1
    L5_2 = L2_2 - L5_2
    L5_2 = #L5_2
    if not (L5_2 > 10.0) then
      goto lbl_121
    end
  end
  L13_1 = L2_2
  L5_2 = L1_1
  L6_2 = L2_2.x
  L7_2 = L2_2.y
  L8_2 = L2_2.z
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = lastZone
  if L5_2 ~= L6_2 then
    lastZone = L5_2
    L6_2 = cachedZones
    L6_2 = L6_2[L5_2]
    L7_2 = Config
    L7_2 = L7_2.CellPhoneDynamicSignal
    if L7_2 then
      L7_2 = L2_1
      L8_2 = L3_1
      L9_2 = L2_2.x
      L10_2 = L2_2.y
      L11_2 = L2_2.z
      L8_2, L9_2, L10_2, L11_2 = L8_2(L9_2, L10_2, L11_2)
      L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2)
      if L7_2 then
        goto lbl_112
      end
    end
    L7_2 = 0
    ::lbl_112::
    zoneSignal = L7_2
    L7_2 = fetchNUI
    L8_2 = "updateZone"
    L9_2 = {}
    L9_2.name = L6_2
    L10_2 = zoneSignal
    L9_2.signal = L10_2
    L7_2(L8_2, L9_2)
  end
  ::lbl_121::
end
L18_1 = 1000
L16_1(L17_1, L18_1)
