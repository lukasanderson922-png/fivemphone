local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1
L0_1 = Config
L0_1 = L0_1.Payphone
L0_1 = L0_1.enabled
if not L0_1 then
  return
end
L0_1 = Ok
L0_1 = L0_1.require
L1_1 = "bridge.client.target"
L0_1 = L0_1(L1_1)
L1_1 = Ok
L1_1 = L1_1.require
L2_1 = "bridge.client.textui"
L1_1 = L1_1(L2_1)
L2_1 = Config
L2_1 = L2_1.Payphone
L2_1 = L2_1.models
L3_1 = {}
L4_1 = ipairs
L5_1 = L2_1
L4_1, L5_1, L6_1, L7_1 = L4_1(L5_1)
for L8_1, L9_1 in L4_1, L5_1, L6_1, L7_1 do
  L10_1 = joaat
  L11_1 = L9_1
  L10_1 = L10_1(L11_1)
  L3_1[L10_1] = true
end
L4_1 = -577281482
L5_1 = "anim@scripted@payphone_hits@male@"
L6_1 = "fxfr_pcn_1_intro_male"
L7_1 = "anim@scripted@payphone_hits@female@"
L8_1 = "exit_left_female"
L9_1 = "anim@scripted@payphone_hits@male@"
L10_1 = "idle_05_male"
L11_1 = 5
L12_1 = 28422
L13_1 = 0
L14_1 = 2.0
L15_1 = nil
function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L1_2 = "oddjobs@assassinate@vice@call"
  L2_2 = "ass_call_vice_p1"
  L3_2 = "ass_call_vice_phone"
  L4_2 = SetEntityAsMissionEntity
  L5_2 = A0_2
  L6_2 = true
  L7_2 = true
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = NetworkGetEntityIsNetworked
  L5_2 = A0_2
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    L4_2 = NetworkRegisterEntityAsNetworked
    L5_2 = A0_2
    L4_2(L5_2)
  else
    L4_2 = NetworkGetEntityOwner
    L5_2 = A0_2
    L4_2 = L4_2(L5_2)
    L5_2 = CachedPlayerId
    if L4_2 ~= L5_2 then
      L4_2 = NetworkRequestControlOfEntity
      L5_2 = A0_2
      L4_2(L5_2)
      repeat
        L4_2 = Wait
        L5_2 = 0
        L4_2(L5_2)
        L4_2 = NetworkGetEntityOwner
        L5_2 = A0_2
        L4_2 = L4_2(L5_2)
        L5_2 = CachedPlayerId
      until L4_2 == L5_2
      L4_2 = SetNetworkIdCanMigrate
      L5_2 = NetworkGetNetworkIdFromEntity
      L6_2 = A0_2
      L5_2 = L5_2(L6_2)
      L6_2 = false
      L4_2(L5_2, L6_2)
    end
  end
  L4_2 = GetEntityCoords
  L5_2 = A0_2
  L4_2 = L4_2(L5_2)
  L5_2 = GetEntityHeading
  L6_2 = A0_2
  L5_2 = L5_2(L6_2)
  L6_2 = Ok
  L6_2 = L6_2.requestAnimDict
  L7_2 = L1_2
  L6_2(L7_2)
  L6_2 = NetworkCreateSynchronisedScene
  L7_2 = L4_2.x
  L8_2 = L4_2.y
  L9_2 = L4_2.z
  L10_2 = 0.0
  L11_2 = 0.0
  L12_2 = L5_2
  L13_2 = 2
  L14_2 = false
  L15_2 = true
  L16_2 = 1.0
  L17_2 = 0.0
  L18_2 = 1.0
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
  L15_1 = L6_2
  L6_2 = NetworkAddPedToSynchronisedScene
  L7_2 = PlayerPedId
  L7_2 = L7_2()
  L8_2 = L15_1
  L9_2 = L1_2
  L10_2 = L2_2
  L11_2 = 1.0
  L12_2 = -4.0
  L13_2 = 74
  L14_2 = 0
  L15_2 = 0
  L16_2 = 0
  L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
  L6_2 = NetworkAddEntityToSynchronisedScene
  L7_2 = A0_2
  L8_2 = L15_1
  L9_2 = L1_2
  L10_2 = L3_2
  L11_2 = 1.0
  L12_2 = -1.0
  L13_2 = 74
  L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  L6_2 = NetworkStartSynchronisedScene
  L7_2 = L15_1
  L6_2(L7_2)
  L6_2 = fetchNUI
  L7_2 = "openPayphone"
  L6_2(L7_2)
  L6_2 = SetNuiFocus
  L7_2 = true
  L8_2 = true
  L6_2(L7_2, L8_2)
end
L17_1 = 0
L18_1 = RegisterNuiCallback
L19_1 = "payphone:call"
function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = triggerServerCallback
  L3_2 = "payphone:call"
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L3_2 = A1_2
    L4_2 = false
    L3_2(L4_2)
    return
  end
  L17_1 = L2_2
  L3_2 = A1_2
  L4_2 = true
  L3_2(L4_2)
end
L18_1(L19_1, L20_1)
L18_1 = RegisterNetEventOK
L19_1 = "payphone:callAccepted"
function L20_1()
  local L0_2, L1_2
  L0_2 = voiceHandler
  L0_2 = L0_2.setCallChannel
  L1_2 = L17_1
  L0_2(L1_2)
  L0_2 = fetchNUI
  L1_2 = "payphone:callAccepted"
  L0_2(L1_2)
end
L18_1(L19_1, L20_1)
L18_1 = RegisterNetEventOK
L19_1 = "payphone:callRejected"
function L20_1()
  local L0_2, L1_2
  L0_2 = L17_1
  if 0 == L0_2 then
    return
  end
  L0_2 = voiceHandler
  L0_2 = L0_2.setCallChannel
  L1_2 = 0
  L0_2(L1_2)
  L0_2 = 0
  L17_1 = L0_2
  L0_2 = fetchNUI
  L1_2 = "payphone:callRejected"
  L0_2(L1_2)
end
L18_1(L19_1, L20_1)
L18_1 = RegisterNetEventOK
L19_1 = "payphone:callEnded"
function L20_1()
  local L0_2, L1_2
  L0_2 = L17_1
  if 0 == L0_2 then
    return
  end
  L0_2 = voiceHandler
  L0_2 = L0_2.setCallChannel
  L1_2 = 0
  L0_2(L1_2)
  L0_2 = 0
  L17_1 = L0_2
  L0_2 = fetchNUI
  L1_2 = "payphone:callEnded"
  L0_2(L1_2)
end
L18_1(L19_1, L20_1)
L18_1 = RegisterNetEventOK
L19_1 = "payphone:forceClose"
function L20_1()
  local L0_2, L1_2
  L0_2 = fetchNUI
  L1_2 = "payphone:forceClose"
  L0_2(L1_2)
end
L18_1(L19_1, L20_1)
L18_1 = RegisterNuiCallback
L19_1 = "closePayphone"
function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = SetNuiFocus
  L3_2 = false
  L4_2 = false
  L2_2(L3_2, L4_2)
  L2_2 = L15_1
  if L2_2 then
    L2_2 = Ok
    L2_2 = L2_2.requestAnimDict
    L3_2 = L7_1
    L2_2(L3_2)
    L2_2 = TaskPlayAnim
    L3_2 = PlayerPedId
    L3_2 = L3_2()
    L4_2 = L7_1
    L5_2 = L8_1
    L6_2 = 8.0
    L7_2 = -8.0
    L8_2 = -1
    L9_2 = 1
    L10_2 = 0
    L11_2 = false
    L12_2 = false
    L13_2 = false
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
    L2_2 = Wait
    L3_2 = 2000
    L2_2(L3_2)
    L2_2 = ClearPedTasks
    L3_2 = PlayerPedId
    L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2 = L3_2()
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
    L2_2 = NetworkStopSynchronisedScene
    L3_2 = L15_1
    L2_2(L3_2)
    L2_2 = nil
    L15_1 = L2_2
  end
  if A0_2 then
    L2_2 = voiceHandler
    L2_2 = L2_2.setCallChannel
    L3_2 = 0
    L2_2(L3_2)
    L2_2 = triggerServerEvent
    L3_2 = "payphone:endCall"
    L4_2 = L17_1
    L2_2(L3_2, L4_2)
    L2_2 = 0
    L17_1 = L2_2
  end
  L2_2 = A1_2
  L3_2 = true
  L2_2(L3_2)
end
L18_1(L19_1, L20_1)
L18_1 = AddEventHandler
L19_1 = "okokPhone:client:deadStateUpdate"
function L20_1(A0_2)
  local L1_2, L2_2
  if A0_2 then
    L1_2 = L15_1
    if L1_2 then
      L1_2 = fetchNUI
      L2_2 = "payphone:forceClose"
      L1_2(L2_2)
    end
  end
end
L18_1(L19_1, L20_1)
L18_1 = AddEventHandler
L19_1 = "onResourceStop"
function L20_1(A0_2)
  local L1_2, L2_2
  L1_2 = ResourceName
  if A0_2 == L1_2 then
    L1_2 = L0_1.cleanupModels
    L2_2 = L2_1
    L1_2(L2_2)
  end
end
L18_1(L19_1, L20_1)
L18_1 = CreateThread
function L19_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2
  L0_2 = Wait
  L1_2 = 200
  L0_2(L1_2)
  L0_2 = Config
  L0_2 = L0_2.Payphone
  L0_2 = L0_2.textUi
  L0_2 = L0_2.enabled
  if L0_2 then
    L0_2 = false
    L1_2 = Config
    L1_2 = L1_2.Payphone
    L1_2 = L1_2.textUi
    L1_2 = L1_2.keybind
    L2_2 = Ok
    L2_2 = L2_2.addKeybind
    L3_2 = {}
    L3_2.name = "okokphone:usePayphone"
    L3_2.defaultKey = L1_2
    L4_2 = Config
    L4_2 = L4_2.Payphone
    L4_2 = L4_2.label
    L3_2.description = L4_2
    function L4_2()
      local L0_3, L1_3, L2_3, L3_3
      L0_3 = GetEntityCoords
      L1_3 = PlayerPedId
      L1_3, L2_3, L3_3 = L1_3()
      L0_3 = L0_3(L1_3, L2_3, L3_3)
      L1_3 = Ok
      L1_3 = L1_3.getClosestObject
      L2_3 = L0_3
      L3_3 = L14_1
      L1_3 = L1_3(L2_3, L3_3)
      if L1_3 then
        L2_3 = GetEntityModel
        L3_3 = L1_3
        L2_3 = L2_3(L3_3)
        L3_3 = L3_1
        L2_3 = L3_3[L2_3]
        if L2_3 then
          L2_3 = GetEntityCoords
          L3_3 = L1_3
          L2_3 = L2_3(L3_3)
          L2_3 = L2_3 - L0_3
          L2_3 = #L2_3
          L3_3 = L14_1
          if L2_3 <= L3_3 then
            L2_3 = L16_1
            L3_3 = L1_3
            L2_3(L3_3)
          end
        end
      end
    end
    L3_2.onPressed = L4_2
    L2_2(L3_2)
    L2_2 = SetInterval
    function L3_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3
      L0_3 = GetEntityCoords
      L1_3 = PlayerPedId
      L1_3, L2_3, L3_3, L4_3 = L1_3()
      L0_3 = L0_3(L1_3, L2_3, L3_3, L4_3)
      L1_3 = Ok
      L1_3 = L1_3.getClosestObject
      L2_3 = L0_3
      L3_3 = L14_1
      L1_3 = L1_3(L2_3, L3_3)
      L2_3 = IsNuiFocused
      L2_3 = L2_3()
      if not L2_3 and L1_3 then
        L2_3 = GetEntityModel
        L3_3 = L1_3
        L2_3 = L2_3(L3_3)
        L3_3 = L3_1
        L2_3 = L3_3[L2_3]
        if L2_3 then
          goto lbl_31
        end
      end
      L2_3 = L0_2
      if L2_3 then
        L2_3 = false
        L0_2 = L2_3
        L2_3 = L1_1.hide
        L2_3()
        goto lbl_55
      end
      ::lbl_31::
      L2_3 = IsNuiFocused
      L2_3 = L2_3()
      if not L2_3 and L1_3 then
        L2_3 = GetEntityModel
        L3_3 = L1_3
        L2_3 = L2_3(L3_3)
        L3_3 = L3_1
        L2_3 = L3_3[L2_3]
        if L2_3 then
          L2_3 = L0_2
          if not L2_3 then
            L2_3 = true
            L0_2 = L2_3
            L2_3 = L1_1.show
            L3_3 = L1_2
            L4_3 = Config
            L4_3 = L4_3.Payphone
            L4_3 = L4_3.label
            L2_3(L3_3, L4_3)
          end
        end
      end
      ::lbl_55::
    end
    L4_2 = 1000
    L2_2(L3_2, L4_2)
  end
  L0_2 = Config
  L0_2 = L0_2.Payphone
  L0_2 = L0_2.useTarget
  if L0_2 then
    L0_2 = L0_1.addModels
    L1_2 = L2_1
    L2_2 = Config
    L2_2 = L2_2.Payphone
    L2_2 = L2_2.label
    L3_2 = L16_1
    L4_2 = L14_1
    L0_2(L1_2, L2_2, L3_2, L4_2)
  end
end
L18_1(L19_1)
L18_1 = CreateThread
function L19_1()
  local L0_2, L1_2, L2_2, L3_2
  while true do
    L0_2 = NetworkIsInTutorialSession
    L0_2 = L0_2()
    if not L0_2 then
      break
    end
    L0_2 = Wait
    L1_2 = 0
    L0_2(L1_2)
  end
  L0_2 = AddStateBagChangeHandler
  L1_2 = "okokPhone:payphone:entity:heading"
  L2_2 = nil
  function L3_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3, L5_3, L6_3, L7_3
    L3_3 = GetEntityFromStateBagName
    L4_3 = A0_3
    L3_3 = L3_3(L4_3)
    L4_3 = DoesEntityExist
    L5_3 = L3_3
    L4_3 = L4_3(L5_3)
    if L4_3 then
      L4_3 = NetworkGetEntityOwner
      L5_3 = L3_3
      L4_3 = L4_3(L5_3)
      L5_3 = CachedPlayerId
      if L4_3 == L5_3 then
        goto lbl_16
      end
    end
    do return end
    ::lbl_16::
    L4_3 = SetEntityHeading
    L5_3 = L3_3
    L6_3 = A2_3
    L4_3(L5_3, L6_3)
    L4_3 = NetworkGetNetworkIdFromEntity
    L5_3 = L3_3
    L4_3 = L4_3(L5_3)
    if L4_3 then
      L5_3 = SetNetworkIdCanMigrate
      L6_3 = L4_3
      L7_3 = false
      L5_3(L6_3, L7_3)
    end
    L5_3 = Wait
    L6_3 = 200
    L5_3(L6_3)
    L5_3 = SetEntityHeading
    L6_3 = L3_3
    L7_3 = A2_3
    L5_3(L6_3, L7_3)
  end
  L0_2(L1_2, L2_2, L3_2)
end
L18_1(L19_1)
