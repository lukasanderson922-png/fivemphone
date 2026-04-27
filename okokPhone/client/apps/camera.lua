local L0_1, L1_1, L2_1
L0_1 = RegisterNUIServerCallback
L1_1 = "uploadMedia"
L0_1(L1_1)
L0_1 = RegisterNUIServerCallback
L1_1 = "requestPresignedUrl"
L0_1(L1_1)
L0_1 = RegisterNUIServerCallback
L1_1 = "uploadMediaClient"
L0_1(L1_1)
L0_1 = RegisterNUIServerCallback
L1_1 = "presigned:mediaUploaded"
L0_1(L1_1)
AppUsingCamera = nil
DisableCameraControls = false
L0_1 = RegisterNuiCallback
L1_1 = "camera:canOpen"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = GetVehiclePedIsIn
  L3_2 = PlayerPedId
  L3_2 = L3_2()
  L4_2 = false
  L2_2 = L2_2(L3_2, L4_2)
  if 0 == L2_2 then
    L3_2 = A1_2
    L4_2 = true
    return L3_2(L4_2)
  end
  L3_2 = IsThisModelABike
  L4_2 = GetEntityModel
  L5_2 = L2_2
  L4_2, L5_2 = L4_2(L5_2)
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L3_2 = A1_2
    L4_2 = false
    return L3_2(L4_2)
  end
  L3_2 = A1_2
  L4_2 = true
  L3_2(L4_2)
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNuiCallback
L1_1 = "camera:open"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  IsCameraOpen = true
  L2_2 = A0_2.appName
  if not L2_2 then
    L2_2 = "camera"
  end
  AppUsingCamera = L2_2
  L2_2 = animations
  L3_2 = L2_2
  L2_2 = L2_2.takePhotoAnim
  L2_2(L3_2)
  L2_2 = CameraControl
  L3_2 = L2_2
  L2_2 = L2_2.CreateCamera
  L2_2(L3_2)
  L2_2 = SetNuiFocus
  L3_2 = true
  L4_2 = true
  L2_2(L3_2, L4_2)
  L2_2 = SetNuiFocusKeepInput
  L3_2 = true
  L2_2(L3_2)
  L2_2 = A1_2
  L3_2 = true
  L2_2(L3_2)
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNuiCallback
L1_1 = "camera:flip"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = CameraControl
  L3_2 = L2_2
  L2_2 = L2_2.ToggleSelfie
  L2_2 = L2_2(L3_2)
  L3_2 = A1_2
  L4_2 = L2_2
  L3_2(L4_2)
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNuiCallback
L1_1 = "camera:close"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = CameraControl
  L3_2 = L2_2
  L2_2 = L2_2.DestroyCamera
  L2_2(L3_2)
  L2_2 = A1_2
  L3_2 = true
  L2_2(L3_2)
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNuiCallback
L1_1 = "camera:toggleControls"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.state
  DisableCameraControls = L2_2
  L2_2 = A1_2
  L3_2 = true
  L2_2(L3_2)
end
L0_1(L1_1, L2_1)
