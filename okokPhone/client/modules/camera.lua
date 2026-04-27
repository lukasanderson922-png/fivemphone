local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = SetCamFov
L1_1 = IsScreenFadingOut
L2_1 = IsScreenFadingIn
L3_1 = PlayerPedId
L4_1 = {}
L4_1.cam = 0
L4_1.zoom = 120.0
L4_1.leftHandBone = 36029
L4_1.rootBone = 0
L4_1.faceBone = 31086
L4_1.isSelfie = false
CameraControl = L4_1
function L4_1(A0_2)
  local L1_2, L2_2
  L1_2 = DoScreenFadeIn
  L2_2 = A0_2
  L1_2(L2_2)
  while true do
    L1_2 = L2_1
    L1_2 = L1_2()
    if not L1_2 then
      break
    end
    L1_2 = Wait
    L2_2 = 0
    L1_2(L2_2)
  end
end
fadeIn = L4_1
function L4_1(A0_2)
  local L1_2, L2_2
  L1_2 = DoScreenFadeOut
  L2_2 = A0_2
  L1_2(L2_2)
  while true do
    L1_2 = L1_1
    L1_2 = L1_2()
    if not L1_2 then
      break
    end
    L1_2 = Wait
    L2_2 = 0
    L1_2(L2_2)
  end
end
fadeOut = L4_1
L4_1 = 0
L5_1 = -0.25
L6_1 = 0.0
L7_1 = 0.2
L8_1 = CameraControl
function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = L3_1
  L1_2 = L1_2()
  L2_2 = A0_2.cam
  if 0 ~= L2_2 then
    L2_2 = DestroyCam
    L3_2 = A0_2.cam
    L4_2 = false
    L2_2(L3_2, L4_2)
  end
  L2_2 = GetEntityCoords
  L3_2 = L1_2
  L2_2 = L2_2(L3_2)
  A0_2.fov = 100.0
  L3_2 = CreateCamWithParams
  L4_2 = "DEFAULT_SCRIPTED_CAMERA"
  L5_2 = L2_2.x
  L6_2 = L2_2.y
  L7_2 = L2_2.z
  L8_2 = 0
  L9_2 = 0
  L10_2 = 0
  L11_2 = A0_2.fov
  L12_2 = true
  L13_2 = 0
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  A0_2.cam = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.AttachCameraToPlayer
  L3_2(L4_2)
  L3_2 = SetFollowPedCamViewMode
  L4_2 = 2
  L3_2(L4_2)
  L3_2 = RenderScriptCams
  L4_2 = true
  L5_2 = false
  L6_2 = L4_1
  L7_2 = true
  L8_2 = false
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
  L3_2 = ClearPedTasks
  L4_2 = L1_2
  L3_2(L4_2)
  L3_2 = L0_1
  L4_2 = A0_2.cam
  L5_2 = 70.0
  L3_2(L4_2, L5_2)
  L3_2 = GetEntityCoords
  L4_2 = L3_1
  L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2 = L4_2()
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  L4_2 = GetEntityForwardVector
  L5_2 = L3_1
  L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2 = L5_2()
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  L4_2 = L4_2 * 10
  L3_2 = L3_2 + L4_2
  L4_2 = PointCamAtCoord
  L5_2 = A0_2.cam
  L6_2 = L3_2.x
  L7_2 = L3_2.y
  L8_2 = L3_2.z
  L4_2(L5_2, L6_2, L7_2, L8_2)
  L4_2 = Wait
  L5_2 = 100
  L4_2(L5_2)
  L4_2 = StopCamPointing
  L5_2 = A0_2.cam
  L4_2(L5_2)
  L4_2 = handleSelfie
  L4_2()
end
L8_1.CreateCamera = L9_1
L8_1 = CameraControl
function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  IsCameraOpen = false
  AppUsingCamera = nil
  L1_2 = SetCamViewModeForContext
  L2_2 = 0
  L3_2 = 2
  L1_2(L2_2, L3_2)
  L1_2 = RenderScriptCams
  L2_2 = false
  L3_2 = false
  L4_2 = 0
  L5_2 = true
  L6_2 = true
  L1_2(L2_2, L3_2, L4_2, L5_2, L6_2)
  L1_2 = IsNuiFocused
  L1_2 = L1_2()
  if L1_2 then
    L1_2 = animations
    L2_2 = L1_2
    L1_2 = L1_2.cameraCloseAnim
    L1_2(L2_2)
  end
end
L8_1.DestroyCamera = L9_1
L8_1 = false
L9_1 = CameraControl
function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = L3_1
  L1_2 = L1_2()
  L2_2 = 0
  L3_2 = 50
  while true do
    L4_2 = animations
    L4_2 = L4_2.prop
    if L4_2 then
      L4_2 = DoesEntityExist
      L5_2 = animations
      L5_2 = L5_2.prop
      L4_2 = L4_2(L5_2)
    end
    if not (not L4_2 and L2_2 < L3_2) then
      break
    end
    L4_2 = animations
    L4_2 = L4_2.prop
    if not L4_2 then
      L4_2 = GetPhoneState
      L4_2 = L4_2()
      if L4_2 then
        L4_2 = animations
        L5_2 = L4_2
        L4_2 = L4_2.createProp
        L4_2(L5_2)
      end
    end
    L4_2 = Wait
    L5_2 = 20
    L4_2(L5_2)
    L2_2 = L2_2 + 1
  end
  L4_2 = animations
  L4_2 = L4_2.prop
  if L4_2 then
    L4_2 = DoesEntityExist
    L5_2 = animations
    L5_2 = L5_2.prop
    L4_2 = L4_2(L5_2)
    if L4_2 then
      goto lbl_54
    end
  end
  L4_2 = AttachCamToPedBone
  L5_2 = A0_2.cam
  L6_2 = L1_2
  L7_2 = A0_2.leftHandBone
  L8_2 = 0.25
  L9_2 = 0.45
  L10_2 = 0.65
  L11_2 = true
  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  goto lbl_63
  ::lbl_54::
  L4_2 = AttachCamToEntity
  L5_2 = A0_2.cam
  L6_2 = animations
  L6_2 = L6_2.prop
  L7_2 = L5_1
  L8_2 = L6_1
  L9_2 = L7_1
  L10_2 = true
  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
  ::lbl_63::
end
L9_1.AttachCameraToPlayer = L10_1
L9_1 = CameraControl
function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = IsCameraOpen
  if L1_2 then
    L1_2 = A0_2.cam
    if L1_2 then
      L1_2 = A0_2.cam
      if 0 ~= L1_2 then
        goto lbl_11
      end
    end
  end
  do return end
  ::lbl_11::
  L1_2 = animations
  L1_2 = L1_2.prop
  if L1_2 then
    L1_2 = DoesEntityExist
    L2_2 = animations
    L2_2 = L2_2.prop
    L1_2 = L1_2(L2_2)
    if L1_2 then
      L1_2 = GetCamCoord
      L2_2 = A0_2.cam
      L1_2 = L1_2(L2_2)
      L2_2 = GetEntityCoords
      L3_2 = animations
      L3_2 = L3_2.prop
      L2_2 = L2_2(L3_2)
      L3_2 = L1_2 - L2_2
      L3_2 = #L3_2
      if L3_2 > 2.0 then
        L4_2 = AttachCamToEntity
        L5_2 = A0_2.cam
        L6_2 = animations
        L6_2 = L6_2.prop
        L7_2 = L5_1
        L8_2 = L6_1
        L9_2 = L7_1
        L10_2 = true
        L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
      end
  end
  else
    L2_2 = A0_2
    L1_2 = A0_2.AttachCameraToPlayer
    L1_2(L2_2)
  end
end
L9_1.MonitorCameraAttachment = L10_1
L9_1 = CameraControl
function L10_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L8_1
  if L2_2 then
    L2_2 = false
    return L2_2
  end
  L2_2 = A1_2 or L2_2
  if nil == A1_2 or not A1_2 then
    L2_2 = A0_2.isSelfie
    L2_2 = not L2_2
  end
  A0_2.isSelfie = L2_2
  L2_2 = true
  L8_1 = L2_2
  L2_2 = Citizen
  L2_2 = L2_2.CreateThreadNow
  function L3_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
    L0_3 = fadeOut
    L1_3 = 200
    L0_3(L1_3)
    L0_3 = A0_2.isSelfie
    if L0_3 then
      L0_3 = animations
      L1_3 = L0_3
      L0_3 = L0_3.takePhotoAnim
      L0_3(L1_3)
      L0_3 = CameraControl
      L1_3 = L0_3
      L0_3 = L0_3.CreateCamera
      L0_3(L1_3)
      L0_3 = PointCamAtPedBone
      L1_3 = A0_2.cam
      L2_3 = L3_1
      L2_3 = L2_3()
      L3_3 = A0_2.faceBone
      L4_3 = 0.0
      L5_3 = 0.0
      L6_3 = 0.0
      L7_3 = true
      L0_3(L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3)
    else
      L0_3 = SetCamViewModeForContext
      L1_3 = 0
      L2_3 = 4
      L0_3(L1_3, L2_3)
      L0_3 = CameraControl
      L1_3 = L0_3
      L0_3 = L0_3.CreateCamera
      L0_3(L1_3)
    end
    L0_3 = fadeIn
    L1_3 = 500
    L0_3(L1_3)
    L0_3 = false
    L8_1 = L0_3
  end
  L2_2(L3_2)
end
L9_1.ToggleSelfie = L10_1
L9_1 = CameraControl
function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = math
  L2_2 = L2_2.min
  L3_2 = math
  L3_2 = L3_2.max
  L4_2 = A0_2.zoom
  L4_2 = L4_2 + A1_2
  L5_2 = 1.0
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = 120.0
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.zoom = L2_2
  L2_2 = L0_1
  L3_2 = GetRenderingCam
  L3_2 = L3_2()
  L4_2 = A0_2.zoom
  L2_2(L3_2, L4_2)
end
L9_1.Zoom = L10_1
L9_1 = SetInterval
function L10_1()
  local L0_2, L1_2
  L0_2 = isDead
  if not L0_2 then
    L0_2 = IsCameraOpen
    if L0_2 then
      goto lbl_11
    end
  end
  L0_2 = Wait
  L1_2 = 1000
  do return L0_2(L1_2) end
  ::lbl_11::
  L0_2 = CameraControl
  L1_2 = L0_2
  L0_2 = L0_2.MonitorCameraAttachment
  L0_2(L1_2)
end
L11_1 = 500
L9_1(L10_1, L11_1)
L9_1 = 0.0
L10_1 = true
function L11_1()
  local L0_2, L1_2
end
handleSelfie = L11_1
function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = 0.2
  L2_2 = -0.2
  L3_2 = 0.8
  L4_2 = A0_2 + 1
  L5_2 = L3_2 - L2_2
  L4_2 = L4_2 * L5_2
  L4_2 = L4_2 / 2
  L4_2 = L2_2 + L4_2
  return L4_2
end
GenZOffset = L11_1
