local L0_1, L1_1, L2_1, L3_1
function L0_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = RegisterNuiCallback
  L3_2 = A0_2
  function L4_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3
    L2_3 = ServerCallbackAsync
    L3_3 = "okokPhone:Server:"
    L4_3 = A0_2
    L3_3 = L3_3 .. L4_3
    L4_3 = A1_2
    if not L4_3 then
      L4_3 = false
    end
    function L5_3(A0_4)
      local L1_4, L2_4
      L1_4 = A1_3
      L2_4 = A0_4 or L2_4
      if not A0_4 then
        L2_4 = false
      end
      L1_4(L2_4)
    end
    L6_3 = A0_3
    L2_3(L3_3, L4_3, L5_3, L6_3)
  end
  L2_2(L3_2, L4_2)
end
RegisterNUIServerCallback = L0_1
function L0_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = RegisterNuiCallback
  L2_2 = A0_2
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3
    L2_3 = triggerServerEvent
    L3_3 = A0_2
    L4_3 = A0_3
    L2_3(L3_3, L4_3)
    L2_3 = A1_3
    L3_3 = true
    L2_3(L3_3)
  end
  L1_2(L2_2, L3_2)
end
RegisterNUIServer = L0_1
function L0_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = RegisterNetEvent
  L3_2 = "okokPhone:Client:"
  L4_2 = A0_2
  L3_2 = L3_2 .. L4_2
  function L4_2(...)
    local L0_3, L1_3
    L0_3 = source
    if 65535 ~= L0_3 then
      return
    end
    L0_3 = A1_2
    L1_3 = ...
    L0_3(L1_3)
  end
  L2_2(L3_2, L4_2)
end
RegisterNetEventOK = L0_1
function L0_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = ServerCallbackSync
  L2_2 = "okokPhone:Server:"
  L3_2 = A0_2
  L2_2 = L2_2 .. L3_2
  L3_2 = false
  L4_2 = ...
  return L1_2(L2_2, L3_2, L4_2)
end
triggerServerCallback = L0_1
function L0_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = TriggerServerEvent
  L2_2 = "okokPhone:Server:"
  L3_2 = A0_2
  L2_2 = L2_2 .. L3_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
end
triggerServerEvent = L0_1
function L0_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = SendNUIMessage
  L3_2 = {}
  L3_2.action = A0_2
  L3_2.data = A1_2
  L2_2(L3_2)
end
fetchNUI = L0_1
function L0_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = Citizen
  L1_2 = L1_2.InvokeNative
  L2_2 = 2635073306796480568
  L3_2 = A0_2
  return L1_2(L2_2, L3_2)
end
CellFrontCamActivate = L0_1
function L0_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = promise
  L2_2 = L1_2
  L1_2 = L1_2.new
  L1_2 = L1_2(L2_2)
  L2_2 = CurrentFramework
  if "esx" ~= L2_2 then
    L2_2 = CurrentFramework
    if "qb" ~= L2_2 then
      L2_2 = CurrentFramework
      if "qbx" ~= L2_2 then
        goto lbl_20
      end
    end
  end
  L2_2 = Framework
  L2_2 = L2_2.TriggerServerCallback
  L3_2 = A0_2
  function L4_2(...)
    local L0_3, L1_3, L2_3
    L0_3 = L1_2
    L1_3 = L0_3
    L0_3 = L0_3.resolve
    L2_3 = ...
    L0_3(L1_3, L2_3)
  end
  L5_2 = ...
  L2_2(L3_2, L4_2, L5_2)
  ::lbl_20::
  L2_2 = Citizen
  L2_2 = L2_2.Await
  L3_2 = L1_2
  return L2_2(L3_2)
end
TriggerFrameworkServerCallback = L0_1
function L0_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = AddStateBagChangeHandler
  L2_2 = "okokPhone:isOpen"
  L3_2 = nil
  function L4_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3, L5_3
    L3_3 = GetPlayerFromStateBagName
    L4_3 = A0_3
    L3_3 = L3_3(L4_3)
    L4_3 = PlayerId
    L4_3 = L4_3()
    if L4_3 ~= L3_3 or nil == A2_3 then
      return
    end
    L4_3 = A0_2
    L5_3 = A2_3
    L4_3(L5_3)
  end
  return L1_2(L2_2, L3_2, L4_2)
end
PhoneStateHandler = L0_1
function L0_1()
  local L0_2, L1_2
  L0_2 = LocalPlayer
  L0_2 = L0_2.state
  L0_2 = L0_2["okokPhone:isOpen"]
  if not L0_2 then
    L0_2 = false
  end
  return L0_2
end
GetPhoneState = L0_1
function L0_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = LocalPlayer
  L1_2 = L1_2.state
  L2_2 = L1_2
  L1_2 = L1_2.set
  L3_2 = "okokPhone:isOpen"
  L4_2 = A0_2
  L5_2 = true
  L1_2(L2_2, L3_2, L4_2, L5_2)
end
SetPhoneState = L0_1
L0_1 = {}
L1_1 = PlayerId
L1_1 = L1_1()
L0_1.playerId = L1_1
L1_1 = PlayerPedId
L1_1 = L1_1()
L0_1.playerPed = L1_1
L1_1 = GetVehiclePedIsIn
L2_1 = PlayerPedId
L2_1 = L2_1()
L3_1 = false
L1_1 = L1_1(L2_1, L3_1)
L0_1.vehicle = L1_1
Cache = L0_1
L0_1 = SetInterval
function L1_1()
  local L0_2, L1_2, L2_2, L3_2
  L0_2 = PlayerPedId
  L0_2 = L0_2()
  L1_2 = GetVehiclePedIsIn
  L2_2 = L0_2
  L3_2 = false
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = Cache
  if 0 == L1_2 then
  end
  L2_2.vehicle = L1_2
  L2_2 = Cache
  L2_2.playerPed = L0_2
end
L2_1 = 300
L0_1(L1_1, L2_1)
