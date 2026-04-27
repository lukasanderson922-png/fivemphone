local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1
L0_1 = DisableControlAction
L1_1 = IsDisabledControlJustPressed
L2_1 = HideHudAndRadarThisFrame
L3_1 = GetControlNormal
L4_1 = HideHudComponentThisFrame
L5_1 = IsPedStopped
L6_1 = SetEntityHeading
L7_1 = IsControlJustPressed
L8_1 = IsControlJustReleased
L9_1 = Wait
L10_1 = GetEntityHeading
L11_1 = IsPedInAnyVehicle
L12_1 = false
L13_1 = true
L14_1 = false
L15_1 = Config
L15_1 = L15_1.Camera
L15_1 = L15_1.controls
L16_1 = {}
L17_1 = "%s ~%s~"
L18_1 = L17_1
L17_1 = L17_1.format
L19_1 = Locales
L19_1 = L19_1.toggle_mouse
L20_1 = L15_1.Toggle_Mouse
L20_1 = L20_1.label
L17_1 = L17_1(L18_1, L19_1, L20_1)
L16_1.Toggle_Mouse = L17_1
L17_1 = "%s ~%s~"
L18_1 = L17_1
L17_1 = L17_1.format
L19_1 = Locales
L19_1 = L19_1.toggle_front_camera
L20_1 = L15_1.Toggle_Front_Camera
L20_1 = L20_1.label
L17_1 = L17_1(L18_1, L19_1, L20_1)
L16_1.Toggle_Front_Camera = L17_1
L17_1 = "%s ~%s~"
L18_1 = L17_1
L17_1 = L17_1.format
L19_1 = Locales
L19_1 = L19_1.record
L20_1 = L15_1.Record
L20_1 = L20_1.label
L17_1 = L17_1(L18_1, L19_1, L20_1)
L16_1.Record = L17_1
L17_1 = "%s ~%s~"
L18_1 = L17_1
L17_1 = L17_1.format
L19_1 = Locales
L19_1 = L19_1.push_to_talk
L20_1 = "INPUT_PUSH_TO_TALK"
L17_1 = L17_1(L18_1, L19_1, L20_1)
L16_1.Push_To_Talk = L17_1
function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = BeginTextCommandDisplayHelp
  L2_2 = "THREESTRINGS"
  L1_2(L2_2)
  L1_2 = type
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  if "string" == L1_2 then
    L1_2 = AddTextComponentSubstringPlayerName
    L2_2 = A0_2
    L1_2(L2_2)
  else
    L1_2 = 0
    L2_2 = ipairs
    L3_2 = A0_2
    L2_2, L3_2, L4_2, L5_2 = L2_2(L3_2)
    for L6_2, L7_2 in L2_2, L3_2, L4_2, L5_2 do
      if L7_2 then
        L8_2 = AddTextComponentSubstringPlayerName
        L9_2 = L7_2 or L9_2
        if 0 ~= L1_2 or not L7_2 then
          L9_2 = "~n~"
          L10_2 = L7_2
          L9_2 = L9_2 .. L10_2
        end
        L8_2(L9_2)
        L1_2 = L1_2 + 1
      end
    end
  end
  L1_2 = EndTextCommandDisplayHelp
  L2_2 = 0
  L3_2 = false
  L4_2 = true
  L5_2 = 0
  L1_2(L2_2, L3_2, L4_2, L5_2)
end
function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = BeginTextCommandDisplayHelp
  L2_2 = "STRING"
  L1_2(L2_2)
  L1_2 = AddTextComponentSubstringPlayerName
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = EndTextCommandDisplayHelp
  L2_2 = 0
  L3_2 = false
  L4_2 = true
  L5_2 = 0
  L1_2(L2_2, L3_2, L4_2, L5_2)
end
function L19_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2
  L0_2 = L17_1
  L1_2 = {}
  L2_2 = L16_1.Toggle_Mouse
  L3_2 = L16_1.Toggle_Front_Camera
  L4_2 = L16_1.Push_To_Talk
  L1_2[1] = L2_2
  L1_2[2] = L3_2
  L1_2[3] = L4_2
  L0_2(L1_2)
end
function L20_1()
  local L0_2, L1_2
  L0_2 = L2_1
  L0_2()
  L0_2 = L4_1
  L1_2 = 1
  L0_2(L1_2)
  L0_2 = L4_1
  L1_2 = 2
  L0_2(L1_2)
  L0_2 = L4_1
  L1_2 = 3
  L0_2(L1_2)
  L0_2 = L4_1
  L1_2 = 4
  L0_2(L1_2)
  L0_2 = L4_1
  L1_2 = 6
  L0_2(L1_2)
  L0_2 = L4_1
  L1_2 = 7
  L0_2(L1_2)
  L0_2 = L4_1
  L1_2 = 8
  L0_2(L1_2)
  L0_2 = L4_1
  L1_2 = 9
  L0_2(L1_2)
  L0_2 = L4_1
  L1_2 = 13
  L0_2(L1_2)
  L0_2 = L4_1
  L1_2 = 11
  L0_2(L1_2)
  L0_2 = L4_1
  L1_2 = 12
  L0_2(L1_2)
  L0_2 = L4_1
  L1_2 = 15
  L0_2(L1_2)
  L0_2 = L4_1
  L1_2 = 18
  L0_2(L1_2)
  L0_2 = L4_1
  L1_2 = 19
  L0_2(L1_2)
end
function L21_1()
  local L0_2, L1_2
  L0_2 = false
  L12_1 = L0_2
  L0_2 = true
  L13_1 = L0_2
end
function L22_1(A0_2)
  local L1_2, L2_2, L3_2
  if not A0_2 then
    L1_2 = GetVehiclePedIsIn
    L2_2 = PlayerPedId
    L2_2 = L2_2()
    L3_2 = false
    L1_2 = L1_2(L2_2, L3_2)
    A0_2 = L1_2
  end
  L1_2 = nil ~= A0_2
  return L1_2
end
IsDriving = L22_1
L22_1 = 0.0
L23_1 = 0.0
function L24_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L0_2 = L13_1
  if L0_2 then
    return
  end
  L0_2 = PlayerPedId
  L0_2 = L0_2()
  L1_2 = L11_1
  L2_2 = L0_2
  L3_2 = true
  L1_2 = L1_2(L2_2, L3_2)
  if L1_2 then
    return
  end
  L1_2 = L3_1
  L2_2 = 0
  L3_2 = 220
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L3_1
  L3_2 = 0
  L4_2 = 221
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L22_1
  if L1_2 == L3_2 then
    L3_2 = L23_1
    if L2_2 == L3_2 then
      goto lbl_41
    end
  end
  L22_1 = L1_2
  L23_1 = L2_2
  L3_2 = L10_1
  L4_2 = L0_2
  L3_2 = L3_2(L4_2)
  L4_2 = L1_2 * 10.0
  L4_2 = L3_2 + L4_2
  L5_2 = L6_1
  L6_2 = L0_2
  L7_2 = L4_2
  L5_2(L6_2, L7_2)
  ::lbl_41::
end
function L25_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L0_2 = L13_1
  if L0_2 then
    return
  end
  L0_2 = L3_1
  L1_2 = 0
  L2_2 = 220
  L0_2 = L0_2(L1_2, L2_2)
  L1_2 = L3_1
  L2_2 = 0
  L3_2 = 221
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = GetGameplayCamRot
  L3_2 = 2
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2.x
  L4_2 = L1_2 * 2.0
  L3_2 = L3_2 + L4_2
  L4_2 = L2_2.z
  L5_2 = L0_2 * 2.0
  L4_2 = L4_2 + L5_2
  L5_2 = math
  L5_2 = L5_2.max
  L6_2 = -90.0
  L7_2 = math
  L7_2 = L7_2.min
  L8_2 = 90.0
  L9_2 = L3_2
  L7_2, L8_2, L9_2, L10_2 = L7_2(L8_2, L9_2)
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
  L3_2 = L5_2
  L5_2 = math
  L5_2 = L5_2.max
  L6_2 = -180.0
  L7_2 = math
  L7_2 = L7_2.min
  L8_2 = 180.0
  L9_2 = L4_2
  L7_2, L8_2, L9_2, L10_2 = L7_2(L8_2, L9_2)
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
  L4_2 = L5_2
  L5_2 = SetCamRot
  L6_2 = CameraControl
  L6_2 = L6_2.cam
  L7_2 = L3_2
  L8_2 = 0.0
  L9_2 = L4_2
  L10_2 = 2
  L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
end
function L26_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = type
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  if "boolean" ~= L1_2 then
    L1_2 = L13_1
    A0_2 = not L1_2
  end
  L1_2 = SetNuiFocus
  L2_2 = true
  L3_2 = A0_2
  L1_2(L2_2, L3_2)
  L13_1 = A0_2
end
L27_1 = PhoneStateHandler
function L28_1(A0_2)
  local L1_2
  L14_1 = A0_2
  if not A0_2 then
    L1_2 = L21_1
    L1_2()
  end
end
L27_1(L28_1)
L27_1 = RegisterNuiCallback
L28_1 = "toggleMovement"
function L29_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = type
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  L2_2 = A0_2 or L2_2
  if "boolean" ~= L2_2 or not A0_2 then
    L2_2 = L12_1
    L2_2 = not L2_2
  end
  L12_1 = L2_2
  L2_2 = A1_2
  L3_2 = true
  L2_2(L3_2)
end
L27_1(L28_1, L29_1)
L27_1 = RegisterNuiCallback
L28_1 = "disableGameControls"
function L29_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  if A0_2 then
    L2_2 = SetNuiFocusKeepInput
    L3_2 = false
    L2_2(L3_2)
    L2_2 = SetNuiFocus
    L3_2 = true
    L4_2 = true
    L2_2(L3_2, L4_2)
  else
    L2_2 = SetNuiFocusKeepInput
    L3_2 = true
    L2_2(L3_2)
  end
  L2_2 = A1_2
  L3_2 = true
  L2_2(L3_2)
end
L27_1(L28_1, L29_1)
L27_1 = SetInterval
function L28_1()
  local L0_2, L1_2, L2_2, L3_2
  L0_2 = L14_1
  if not L0_2 then
    L0_2 = L9_1
    L1_2 = 1000
    return L0_2(L1_2)
  end
  L0_2 = L7_1
  L1_2 = 0
  L2_2 = 15
  L0_2 = L0_2(L1_2, L2_2)
  if L0_2 then
    L0_2 = CameraControl
    L1_2 = L0_2
    L0_2 = L0_2.Zoom
    L2_2 = -3.0
    L0_2(L1_2, L2_2)
  else
    L0_2 = L7_1
    L1_2 = 0
    L2_2 = 14
    L0_2 = L0_2(L1_2, L2_2)
    if L0_2 then
      L0_2 = CameraControl
      L1_2 = L0_2
      L0_2 = L0_2.Zoom
      L2_2 = 3.0
      L0_2(L1_2, L2_2)
    end
  end
  L0_2 = L0_1
  L1_2 = 0
  L2_2 = 0
  L3_2 = true
  L0_2(L1_2, L2_2, L3_2)
  L0_2 = L0_1
  L1_2 = 0
  L2_2 = 16
  L3_2 = true
  L0_2(L1_2, L2_2, L3_2)
  L0_2 = L0_1
  L1_2 = 0
  L2_2 = 17
  L3_2 = true
  L0_2(L1_2, L2_2, L3_2)
  L0_2 = L0_1
  L1_2 = 0
  L2_2 = 22
  L3_2 = true
  L0_2(L1_2, L2_2, L3_2)
  L0_2 = L0_1
  L1_2 = 0
  L2_2 = 24
  L3_2 = true
  L0_2(L1_2, L2_2, L3_2)
  L0_2 = L0_1
  L1_2 = 0
  L2_2 = 25
  L3_2 = true
  L0_2(L1_2, L2_2, L3_2)
  L0_2 = L0_1
  L1_2 = 0
  L2_2 = 26
  L3_2 = true
  L0_2(L1_2, L2_2, L3_2)
  L0_2 = L0_1
  L1_2 = 0
  L2_2 = 36
  L3_2 = true
  L0_2(L1_2, L2_2, L3_2)
  L0_2 = L0_1
  L1_2 = 0
  L2_2 = 37
  L3_2 = true
  L0_2(L1_2, L2_2, L3_2)
  L0_2 = L0_1
  L1_2 = 0
  L2_2 = 44
  L3_2 = true
  L0_2(L1_2, L2_2, L3_2)
  L0_2 = L0_1
  L1_2 = 0
  L2_2 = 47
  L3_2 = true
  L0_2(L1_2, L2_2, L3_2)
  L0_2 = L0_1
  L1_2 = 0
  L2_2 = 55
  L3_2 = true
  L0_2(L1_2, L2_2, L3_2)
  L0_2 = L0_1
  L1_2 = 0
  L2_2 = 75
  L3_2 = true
  L0_2(L1_2, L2_2, L3_2)
  L0_2 = L0_1
  L1_2 = 0
  L2_2 = 76
  L3_2 = true
  L0_2(L1_2, L2_2, L3_2)
  L0_2 = L0_1
  L1_2 = 0
  L2_2 = 81
  L3_2 = true
  L0_2(L1_2, L2_2, L3_2)
  L0_2 = L0_1
  L1_2 = 0
  L2_2 = 82
  L3_2 = true
  L0_2(L1_2, L2_2, L3_2)
  L0_2 = L0_1
  L1_2 = 0
  L2_2 = 91
  L3_2 = true
  L0_2(L1_2, L2_2, L3_2)
  L0_2 = L0_1
  L1_2 = 0
  L2_2 = 92
  L3_2 = true
  L0_2(L1_2, L2_2, L3_2)
  L0_2 = L0_1
  L1_2 = 0
  L2_2 = 99
  L3_2 = true
  L0_2(L1_2, L2_2, L3_2)
  L0_2 = L0_1
  L1_2 = 0
  L2_2 = 106
  L3_2 = true
  L0_2(L1_2, L2_2, L3_2)
  L0_2 = L0_1
  L1_2 = 0
  L2_2 = 114
  L3_2 = true
  L0_2(L1_2, L2_2, L3_2)
  L0_2 = L0_1
  L1_2 = 0
  L2_2 = 115
  L3_2 = true
  L0_2(L1_2, L2_2, L3_2)
  L0_2 = L0_1
  L1_2 = 0
  L2_2 = 121
  L3_2 = true
  L0_2(L1_2, L2_2, L3_2)
  L0_2 = L0_1
  L1_2 = 0
  L2_2 = 122
  L3_2 = true
  L0_2(L1_2, L2_2, L3_2)
  L0_2 = L0_1
  L1_2 = 0
  L2_2 = 135
  L3_2 = true
  L0_2(L1_2, L2_2, L3_2)
  L0_2 = L0_1
  L1_2 = 0
  L2_2 = 140
  L3_2 = true
  L0_2(L1_2, L2_2, L3_2)
  L0_2 = L0_1
  L1_2 = 0
  L2_2 = 245
  L3_2 = true
  L0_2(L1_2, L2_2, L3_2)
  L0_2 = L0_1
  L1_2 = 0
  L2_2 = 199
  L3_2 = true
  L0_2(L1_2, L2_2, L3_2)
  L0_2 = L0_1
  L1_2 = 0
  L2_2 = 200
  L3_2 = true
  L0_2(L1_2, L2_2, L3_2)
  L0_2 = L0_1
  L1_2 = 0
  L2_2 = 202
  L3_2 = true
  L0_2(L1_2, L2_2, L3_2)
  L0_2 = L0_1
  L1_2 = 0
  L2_2 = 37
  L3_2 = true
  L0_2(L1_2, L2_2, L3_2)
  L0_2 = L12_1
  if L0_2 then
    L0_2 = L0_1
    L1_2 = 0
    L2_2 = 30
    L3_2 = true
    L0_2(L1_2, L2_2, L3_2)
    L0_2 = L0_1
    L1_2 = 0
    L2_2 = 31
    L3_2 = true
    L0_2(L1_2, L2_2, L3_2)
    L0_2 = L0_1
    L1_2 = 0
    L2_2 = 34
    L3_2 = true
    L0_2(L1_2, L2_2, L3_2)
  end
  L0_2 = L13_1
  if L0_2 then
    L0_2 = L0_1
    L1_2 = 0
    L2_2 = 1
    L3_2 = true
    L0_2(L1_2, L2_2, L3_2)
    L0_2 = L0_1
    L1_2 = 0
    L2_2 = 2
    L3_2 = true
    L0_2(L1_2, L2_2, L3_2)
  end
end
L27_1(L28_1)
L27_1 = SetInterval
function L28_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2
  L0_2 = isDead
  if not L0_2 then
    L0_2 = IsCameraOpen
    if L0_2 then
      L0_2 = DisableCameraControls
      if not L0_2 then
        goto lbl_14
      end
    end
  end
  L0_2 = L9_1
  L1_2 = 500
  do return L0_2(L1_2) end
  ::lbl_14::
  L0_2 = L20_1
  L0_2()
  L0_2 = CameraControl
  L0_2 = L0_2.isSelfie
  if L0_2 then
    L0_2 = L24_1
    L0_2()
  else
    L0_2 = L25_1
    L0_2()
  end
  L0_2 = L0_1
  L1_2 = 0
  L2_2 = L15_1.Toggle_Mouse
  L2_2 = L2_2.index
  L3_2 = true
  L0_2(L1_2, L2_2, L3_2)
  L0_2 = L0_1
  L1_2 = 0
  L2_2 = L15_1.Toggle_Front_Camera
  L2_2 = L2_2.index
  L3_2 = true
  L0_2(L1_2, L2_2, L3_2)
  L0_2 = L0_1
  L1_2 = 0
  L2_2 = L15_1.Record
  L2_2 = L2_2.index
  L3_2 = true
  L0_2(L1_2, L2_2, L3_2)
  L0_2 = CallsHandler
  L1_2 = L0_2
  L0_2 = L0_2.IsInCall
  L0_2 = L0_2(L1_2)
  if L0_2 then
    L0_2 = L18_1
    L1_2 = L16_1.Toggle_Mouse
    L0_2(L1_2)
  else
    L0_2 = AppUsingCamera
    if "v" == L0_2 then
      L0_2 = L19_1
      L0_2()
    else
      L0_2 = L17_1
      L1_2 = {}
      L2_2 = L16_1.Toggle_Mouse
      L3_2 = L16_1.Toggle_Front_Camera
      L4_2 = L16_1.Record
      L1_2[1] = L2_2
      L1_2[2] = L3_2
      L1_2[3] = L4_2
      L0_2(L1_2)
    end
  end
  L0_2 = L7_1
  L1_2 = 0
  L2_2 = 249
  L0_2 = L0_2(L1_2, L2_2)
  if L0_2 then
    L0_2 = fetchNUI
    L1_2 = "camera:recordMic"
    L0_2(L1_2)
  else
    L0_2 = L8_1
    L1_2 = 0
    L2_2 = 249
    L0_2 = L0_2(L1_2, L2_2)
    if L0_2 then
      L0_2 = fetchNUI
      L1_2 = "camera:stopRecordMic"
      L0_2(L1_2)
    end
  end
  L0_2 = L1_1
  L1_2 = 0
  L2_2 = L15_1.Record
  L2_2 = L2_2.index
  L0_2 = L0_2(L1_2, L2_2)
  if L0_2 then
    L0_2 = AppUsingCamera
    if "camera" == L0_2 then
      L0_2 = L13_1
      if not L0_2 then
        L0_2 = fetchNUI
        L1_2 = "toggleRecord"
        L0_2(L1_2)
    end
  end
  else
    L0_2 = L1_1
    L1_2 = 0
    L2_2 = L15_1.Toggle_Mouse
    L2_2 = L2_2.index
    L0_2 = L0_2(L1_2, L2_2)
    if L0_2 then
      L0_2 = L26_1
      L0_2()
    else
      L0_2 = L1_1
      L1_2 = 0
      L2_2 = L15_1.Toggle_Front_Camera
      L2_2 = L2_2.index
      L0_2 = L0_2(L1_2, L2_2)
      if L0_2 then
        L0_2 = IsDriving
        L0_2 = L0_2()
        if L0_2 then
          return
        end
        L0_2 = AppUsingCamera
        if "camera" == L0_2 then
          L0_2 = fetchNUI
          L1_2 = "reverseCamera"
          L0_2(L1_2)
        else
          L0_2 = CameraControl
          L1_2 = L0_2
          L0_2 = L0_2.ToggleSelfie
          L0_2(L1_2)
        end
      end
    end
  end
end
L27_1(L28_1)
