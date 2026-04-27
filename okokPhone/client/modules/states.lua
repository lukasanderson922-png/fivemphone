local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
L0_1 = GetPlayerPed
L1_1 = IsPedInAnyVehicle
L2_1 = PlayerPedId
L3_1 = GetEntityCoords
L4_1 = GetEntityForwardVector
L5_1 = GetActivePlayers
L6_1 = GetPlayerServerId
L7_1 = DrawLightWithRange
L8_1 = ipairs
L9_1 = {}
function L10_1(A0_2, A1_2, A2_2)
  local L3_2
  L3_2 = A1_2 * A2_2
  L3_2 = A0_2 + L3_2
  return L3_2
end
function L11_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L0_2 = {}
  L1_2 = L8_1
  L2_2 = L5_1
  L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2 = L2_2()
  L1_2, L2_2, L3_2, L4_2 = L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  for L5_2, L6_2 in L1_2, L2_2, L3_2, L4_2 do
    L7_2 = L6_1
    L8_2 = L6_2
    L7_2 = L7_2(L8_2)
    L8_2 = Player
    L9_2 = L7_2
    L8_2 = L8_2(L9_2)
    L8_2 = L8_2.state
    L8_2 = L8_2["okokPhone:flashlight:state"]
    if not L8_2 then
      L8_2 = false
    end
    L9_2 = Player
    L10_2 = L7_2
    L9_2 = L9_2(L10_2)
    L9_2 = L9_2.state
    L9_2 = L9_2["okokPhone:flashlight:color"]
    if not L9_2 then
      L9_2 = {}
      L9_2.r = 255
      L9_2.g = 255
      L9_2.b = 255
    end
    if L8_2 then
      L10_2 = #L0_2
      L10_2 = L10_2 + 1
      L11_2 = {}
      L11_2.id = L6_2
      L11_2.rgb = L9_2
      L0_2[L10_2] = L11_2
    end
  end
  L9_1 = L0_2
end
L12_1 = RegisterNuiCallback
L13_1 = "toggleFlashLight"
function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = LocalPlayer
  L2_2 = L2_2.state
  L2_2 = L2_2["okokPhone:flashlight:state"]
  L2_2 = true ~= L2_2
  L3_2 = L1_1
  L4_2 = L2_1
  L4_2 = L4_2()
  L5_2 = false
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 and L2_2 then
    L3_2 = A1_2
    L4_2 = false
    return L3_2(L4_2)
  end
  L3_2 = LocalPlayer
  L3_2 = L3_2.state
  L4_2 = L3_2
  L3_2 = L3_2.set
  L5_2 = "okokPhone:flashlight:state"
  L6_2 = L2_2
  L7_2 = true
  L3_2(L4_2, L5_2, L6_2, L7_2)
  L3_2 = A1_2
  L4_2 = L2_2
  L3_2(L4_2)
end
L12_1(L13_1, L14_1)
L12_1 = RegisterNuiCallback
L13_1 = "forceCloseFlashlight"
function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = LocalPlayer
  L2_2 = L2_2.state
  L3_2 = L2_2
  L2_2 = L2_2.set
  L4_2 = "okokPhone:flashlight:state"
  L5_2 = false
  L6_2 = true
  L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = A1_2
  L3_2 = false
  L2_2(L3_2)
end
L12_1(L13_1, L14_1)
L12_1 = RegisterNuiCallback
L13_1 = "setFlashLightRGB"
function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = LocalPlayer
  L2_2 = L2_2.state
  L3_2 = L2_2
  L2_2 = L2_2.set
  L4_2 = "okokPhone:flashlight:color"
  L5_2 = A0_2
  L6_2 = true
  L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = TriggerServerEvent
  L3_2 = "okokPhone:Server:setFlashLightRGB"
  L4_2 = A0_2
  L2_2(L3_2, L4_2)
  L2_2 = A1_2
  L3_2 = true
  L2_2(L3_2)
end
L12_1(L13_1, L14_1)
L12_1 = RegisterNuiCallback
L13_1 = "previewFlashlightColor"
function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = PlayerId
  L2_2 = L2_2()
  L3_2 = L8_1
  L4_2 = L9_1
  L3_2, L4_2, L5_2, L6_2 = L3_2(L4_2)
  for L7_2, L8_2 in L3_2, L4_2, L5_2, L6_2 do
    L9_2 = L8_2.id
    if L9_2 == L2_2 then
      L8_2.rgb = A0_2
      break
    end
  end
  L3_2 = A1_2
  L4_2 = true
  L3_2(L4_2)
end
L12_1(L13_1, L14_1)
L12_1 = RegisterNuiCallback
L13_1 = "getStates"
function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2
  L3_2 = {}
  L4_2 = LocalPlayer
  L4_2 = L4_2.state
  L4_2 = L4_2["okokPhone:flashlight:color"]
  L4_2 = true == L4_2
  L3_2.flashlight = L4_2
  L4_2 = LocalPlayer
  L4_2 = L4_2.state
  L4_2 = L4_2["okokPhone:airplaneMode"]
  L4_2 = true == L4_2
  L3_2.airplaneMode = L4_2
  L4_2 = LocalPlayer
  L4_2 = L4_2.state
  L4_2 = L4_2["okokPhone:bluetooth"]
  L4_2 = true == L4_2
  L3_2.bluetoothDisabled = L4_2
  L4_2 = LocalPlayer
  L4_2 = L4_2.state
  L4_2 = L4_2["okokPhone:canReceiveWorkCalls"]
  L4_2 = true == L4_2
  L3_2.workCalls = L4_2
  L2_2(L3_2)
end
L12_1(L13_1, L14_1)
L12_1 = RegisterNuiCallback
L13_1 = "toggleAirplaneMode"
function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = LocalPlayer
  L2_2 = L2_2.state
  L2_2 = L2_2["okokPhone:airplaneMode"]
  L2_2 = true ~= L2_2
  L3_2 = LocalPlayer
  L3_2 = L3_2.state
  L4_2 = L3_2
  L3_2 = L3_2.set
  L5_2 = "okokPhone:airplaneMode"
  L6_2 = L2_2
  L7_2 = true
  L3_2(L4_2, L5_2, L6_2, L7_2)
  L3_2 = SetResourceKvp
  L4_2 = "state:airplaneMode"
  if L2_2 then
    L5_2 = "true"
    if L5_2 then
      goto lbl_23
    end
  end
  L5_2 = "false"
  ::lbl_23::
  L3_2(L4_2, L5_2)
  L3_2 = A1_2
  L4_2 = L2_2
  L3_2(L4_2)
end
L12_1(L13_1, L14_1)
L12_1 = RegisterNuiCallback
L13_1 = "toggleBluetooth"
function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = LocalPlayer
  L2_2 = L2_2.state
  L2_2 = L2_2["okokPhone:bluetoothDisabled"]
  L2_2 = true ~= L2_2
  L3_2 = LocalPlayer
  L3_2 = L3_2.state
  L4_2 = L3_2
  L3_2 = L3_2.set
  L5_2 = "okokPhone:bluetoothDisabled"
  L6_2 = L2_2
  L7_2 = true
  L3_2(L4_2, L5_2, L6_2, L7_2)
  L3_2 = SetResourceKvp
  L4_2 = "state:bluetoothDisabled"
  if L2_2 then
    L5_2 = "true"
    if L5_2 then
      goto lbl_23
    end
  end
  L5_2 = "false"
  ::lbl_23::
  L3_2(L4_2, L5_2)
  L3_2 = A1_2
  L4_2 = L2_2
  L3_2(L4_2)
end
L12_1(L13_1, L14_1)
L12_1 = RegisterNuiCallback
L13_1 = "toggleWorkCalls"
function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = LocalPlayer
  L2_2 = L2_2.state
  L2_2 = L2_2["okokPhone:canReceiveWorkCalls"]
  L2_2 = true ~= L2_2
  L3_2 = LocalPlayer
  L3_2 = L3_2.state
  L4_2 = L3_2
  L3_2 = L3_2.set
  L5_2 = "okokPhone:canReceiveWorkCalls"
  L6_2 = L2_2
  L7_2 = true
  L3_2(L4_2, L5_2, L6_2, L7_2)
  L3_2 = SetResourceKvp
  L4_2 = "state:canReceiveWorkCalls"
  if L2_2 then
    L5_2 = "true"
    if L5_2 then
      goto lbl_23
    end
  end
  L5_2 = "false"
  ::lbl_23::
  L3_2(L4_2, L5_2)
  L3_2 = A1_2
  L4_2 = L2_2
  L3_2(L4_2)
end
L12_1(L13_1, L14_1)
L12_1 = AddStateBagChangeHandler
L13_1 = "okokPhone:flashlight:state"
L14_1 = nil
function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = GetPlayerFromStateBagName
  L4_2 = A0_2
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L4_2 = L6_1
    L5_2 = L3_2
    L4_2 = L4_2(L5_2)
    if L4_2 then
      goto lbl_12
    end
  end
  L4_2 = nil
  ::lbl_12::
  if not L4_2 then
    return
  end
  L5_2 = {}
  if A2_2 then
    L6_2 = Player
    L7_2 = L4_2
    L6_2 = L6_2(L7_2)
    L6_2 = L6_2.state
    L6_2 = L6_2["okokPhone:flashlight:color"]
    if not L6_2 then
      L6_2 = {}
      L6_2.r = 255
      L6_2.g = 255
      L6_2.b = 255
    end
    L7_2 = #L5_2
    L7_2 = L7_2 + 1
    L8_2 = {}
    L8_2.id = L3_2
    L8_2.rgb = L6_2
    L5_2[L7_2] = L8_2
  end
  L6_2 = L8_1
  L7_2 = L9_1
  L6_2, L7_2, L8_2, L9_2 = L6_2(L7_2)
  for L10_2, L11_2 in L6_2, L7_2, L8_2, L9_2 do
    L12_2 = L11_2.id
    if L12_2 ~= L3_2 then
      L12_2 = #L5_2
      L12_2 = L12_2 + 1
      L5_2[L12_2] = L11_2
    end
  end
  L9_1 = L5_2
end
L12_1(L13_1, L14_1, L15_1)
L12_1 = CreateThread
function L13_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L0_2 = LocalPlayer
  L0_2 = L0_2.state
  L1_2 = L0_2
  L0_2 = L0_2.set
  L2_2 = "okokPhone:airplaneMode"
  L3_2 = GetResourceKvpString
  L4_2 = "state:airplaneMode"
  L3_2 = L3_2(L4_2)
  L3_2 = "true" == L3_2
  L4_2 = true
  L0_2(L1_2, L2_2, L3_2, L4_2)
  L0_2 = LocalPlayer
  L0_2 = L0_2.state
  L1_2 = L0_2
  L0_2 = L0_2.set
  L2_2 = "okokPhone:bluetoothDisabled"
  L3_2 = GetResourceKvpString
  L4_2 = "state:bluetoothDisabled"
  L3_2 = L3_2(L4_2)
  L3_2 = "true" == L3_2
  L4_2 = true
  L0_2(L1_2, L2_2, L3_2, L4_2)
  L0_2 = GetResourceKvpString
  L1_2 = "state:canReceiveWorkCalls"
  L0_2 = L0_2(L1_2)
  L1_2 = "true" == L0_2 or nil == L0_2
  L2_2 = LocalPlayer
  L2_2 = L2_2.state
  L3_2 = L2_2
  L2_2 = L2_2.set
  L4_2 = "okokPhone:canReceiveWorkCalls"
  L5_2 = L1_2
  L6_2 = true
  L2_2(L3_2, L4_2, L5_2, L6_2)
  if nil == L0_2 then
    L2_2 = print
    L3_2 = "[okokPhone] Work calls are enabled by default. You can disable them in Settings > Work Calls."
    L2_2(L3_2)
  end
  L2_2 = SetInterval
  L3_2 = L11_1
  L4_2 = 10000
  L2_2(L3_2, L4_2)
  L2_2 = SetInterval
  function L3_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3, L17_3, L18_3, L19_3
    L0_3 = L9_1
    L0_3 = #L0_3
    if 0 == L0_3 then
      L0_3 = Wait
      L1_3 = 500
      L0_3(L1_3)
      return
    end
    L0_3 = L1_1
    L1_3 = L2_1
    L1_3 = L1_3()
    L2_3 = false
    L0_3 = L0_3(L1_3, L2_3)
    if L0_3 then
      L0_3 = LocalPlayer
      L0_3 = L0_3.state
      L1_3 = L0_3
      L0_3 = L0_3.set
      L2_3 = "okokPhone:flashlight:state"
      L3_3 = false
      L4_3 = true
      L0_3(L1_3, L2_3, L3_3, L4_3)
    end
    L0_3 = {}
    L1_3 = L8_1
    L2_3 = L9_1
    L1_3, L2_3, L3_3, L4_3 = L1_3(L2_3)
    for L5_3, L6_3 in L1_3, L2_3, L3_3, L4_3 do
      L7_3 = L0_1
      L8_3 = L6_3.id
      L7_3 = L7_3(L8_3)
      if 0 ~= L7_3 then
        L8_3 = L3_1
        L9_3 = L7_3
        L8_3 = L8_3(L9_3)
        L9_3 = L4_1
        L10_3 = L7_3
        L9_3 = L9_3(L10_3)
        L10_3 = L10_1
        L11_3 = L8_3
        L12_3 = L9_3
        L13_3 = 2.0
        L10_3 = L10_3(L11_3, L12_3, L13_3)
        L11_3 = L7_1
        L12_3 = L10_3.x
        L13_3 = L10_3.y
        L14_3 = L10_3.z
        L15_3 = L6_3.rgb
        L15_3 = L15_3.r
        L16_3 = L6_3.rgb
        L16_3 = L16_3.g
        L17_3 = L6_3.rgb
        L17_3 = L17_3.b
        L18_3 = 2.5
        L19_3 = 5.0
        L11_3(L12_3, L13_3, L14_3, L15_3, L16_3, L17_3, L18_3, L19_3)
        L11_3 = #L0_3
        L11_3 = L11_3 + 1
        L0_3[L11_3] = L6_3
      end
    end
    L9_1 = L0_3
  end
  L2_2(L3_2)
end
L12_1(L13_1)
