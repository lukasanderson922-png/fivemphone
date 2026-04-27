local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = Ok
L0_1 = L0_1.require
L1_1 = "client.open.functions"
L0_1 = L0_1(L1_1)
L1_1 = LocalPlayer
L2_1 = {}
L2_1.prop = nil
L2_1.phoneModel = "okok_phone_b"
L2_1.current = nil
animations = L2_1
L2_1 = animations
function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = A0_2.current
  if not L1_2 then
    return
  end
  L1_2 = PlayerPedId
  L1_2 = L1_2()
  L2_2 = GetCurrentAnimDictAndName
  L2_2, L3_2 = L2_2()
  if not L2_2 or not L3_2 then
    return
  end
  L4_2 = Ok
  L4_2 = L4_2.requestAnimDict
  L5_2 = L2_2
  L4_2(L5_2)
  L4_2 = A0_2.prop
  if not L4_2 then
    L4_2 = GetPhoneState
    L4_2 = L4_2()
    if L4_2 then
      L5_2 = A0_2
      L4_2 = A0_2.createProp
      L4_2(L5_2)
    end
  end
  L4_2 = TaskPlayAnim
  L5_2 = L1_2
  L6_2 = L2_2
  L7_2 = L3_2
  L8_2 = 8.0
  L9_2 = -8.0
  L10_2 = -1
  L11_2 = 50
  L12_2 = 0
  L13_2 = false
  L14_2 = false
  L15_2 = false
  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
end
L2_1.resumeCurrentAnimation = L3_1
L2_1 = animations
function L3_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.prop
  if not L1_2 then
    return
  end
  L1_2 = DoesEntityExist
  L2_2 = A0_2.prop
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L1_2 = DeleteEntity
    L2_2 = A0_2.prop
    L1_2(L2_2)
  end
  A0_2.prop = nil
end
L2_1.clearProp = L3_1
L2_1 = animations
function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L1_2 = PlayerPedId
  L1_2 = L1_2()
  L2_2 = GetEntityCoords
  L3_2 = L1_2
  L2_2 = L2_2(L3_2)
  L3_2 = joaat
  L4_2 = A0_2.phoneModel
  L3_2 = L3_2(L4_2)
  L4_2 = Ok
  L4_2 = L4_2.requestModel
  L5_2 = L3_2
  L4_2(L5_2)
  L4_2 = A0_2.prop
  L4_2 = nil ~= L4_2
  L6_2 = A0_2
  L5_2 = A0_2.clearProp
  L5_2(L6_2)
  L5_2 = CreateObject
  L6_2 = L3_2
  L7_2 = L2_2.x
  L8_2 = L2_2.y
  L9_2 = L2_2.z
  L9_2 = L9_2 + 0.2
  L10_2 = true
  L11_2 = true
  L12_2 = true
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
  A0_2.prop = L5_2
  L5_2 = SetObjectTextureVariation
  L6_2 = A0_2.prop
  L7_2 = math
  L7_2 = L7_2.random
  L8_2 = 0
  L9_2 = 3
  L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2 = L7_2(L8_2, L9_2)
  L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2)
  L5_2 = GetPedBoneIndex
  L6_2 = L1_2
  L7_2 = 28422
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = AttachEntityToEntity
  L7_2 = A0_2.prop
  L8_2 = L1_2
  L9_2 = L5_2
  L10_2 = 0.0
  L11_2 = 0.0
  L12_2 = 0.0
  L13_2 = 0.0
  L14_2 = 0.0
  L15_2 = 0.0
  L16_2 = true
  L17_2 = true
  L18_2 = false
  L19_2 = false
  L20_2 = 2
  L21_2 = true
  L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2)
  if L4_2 then
    L6_2 = IsCameraOpen
    if L6_2 then
      L6_2 = CameraControl
      if L6_2 then
        L6_2 = CreateThread
        function L7_2()
          local L0_3, L1_3
          L0_3 = Wait
          L1_3 = 100
          L0_3(L1_3)
          L0_3 = CameraControl
          L1_3 = L0_3
          L0_3 = L0_3.AttachCameraToPlayer
          L0_3(L1_3)
        end
        L6_2(L7_2)
      end
    end
  end
end
L2_1.createProp = L3_1
L2_1 = animations
function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = CallsHandler
  L1_2 = L1_2.state
  if L1_2 then
    return
  end
  L1_2 = PlayerPedId
  L1_2 = L1_2()
  L2_2 = L0_1
  L3_2 = L2_2
  L2_2 = L2_2.disarm
  L4_2 = L1_2
  L2_2(L3_2, L4_2)
  L2_2 = IsPedInAnyVehicle
  L3_2 = L1_2
  L4_2 = false
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.usePhoneInCar
    L2_2(L3_2)
  else
    L3_2 = A0_2
    L2_2 = A0_2.usePhone
    L2_2(L3_2)
  end
  L2_2 = A0_2.usePhone
  A0_2.current = L2_2
end
L2_1.usePhoneANIM = L3_1
L2_1 = animations
function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = "anim@cellphone@in_car@ps"
  L2_2 = "cellphone_text_in"
  L3_2 = Ok
  L3_2 = L3_2.requestAnimDict
  L4_2 = L1_2
  L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.createProp
  L3_2(L4_2)
  L3_2 = TaskPlayAnim
  L4_2 = PlayerPedId
  L4_2 = L4_2()
  L5_2 = L1_2
  L6_2 = L2_2
  L7_2 = 8.0
  L8_2 = -8.0
  L9_2 = -1
  L10_2 = 50
  L11_2 = 0
  L12_2 = false
  L13_2 = false
  L14_2 = false
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
  L3_2 = A0_2.usePhoneInCar
  A0_2.current = L3_2
end
L2_1.usePhoneInCar = L3_1
L2_1 = animations
function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = "cellphone@"
  L2_2 = "cellphone_text_in"
  L3_2 = Ok
  L3_2 = L3_2.requestAnimDict
  L4_2 = L1_2
  L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.createProp
  L3_2(L4_2)
  L3_2 = TaskPlayAnim
  L4_2 = PlayerPedId
  L4_2 = L4_2()
  L5_2 = L1_2
  L6_2 = L2_2
  L7_2 = 8.0
  L8_2 = -8.0
  L9_2 = -1
  L10_2 = 50
  L11_2 = 0
  L12_2 = false
  L13_2 = false
  L14_2 = false
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
  L3_2 = A0_2.usePhone
  A0_2.current = L3_2
end
L2_1.usePhone = L3_1
L2_1 = animations
function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = CallsHandler
  L2_2 = L2_2.state
  if L2_2 then
    L2_2 = L1_1.state
    L2_2 = L2_2["okokPhone:isOpen"]
    if L2_2 then
      return
    end
  end
  L2_2 = PlayerPedId
  L2_2 = L2_2()
  L4_2 = A0_2
  L3_2 = A0_2.closePhoneAnimNormal
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
  if not A1_2 then
    A0_2.current = nil
  end
end
L2_1.closePhoneAnim = L3_1
L2_1 = animations
function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = "cellphone@"
  L3_2 = "cellphone_text_out"
  L4_2 = Ok
  L4_2 = L4_2.requestAnimDict
  L5_2 = L2_2
  L4_2(L5_2)
  L4_2 = TaskPlayAnim
  L5_2 = A1_2
  L6_2 = L2_2
  L7_2 = L3_2
  L8_2 = 7.0
  L9_2 = 7.0
  L10_2 = 1000
  L11_2 = 50
  L12_2 = 0
  L13_2 = false
  L14_2 = false
  L15_2 = false
  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
  L5_2 = A0_2
  L4_2 = A0_2.clearProp
  L4_2(L5_2)
end
L2_1.closePhoneAnimNormal = L3_1
L2_1 = animations
function L3_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L0_2 = "cellphone@"
  L1_2 = "cellphone_text_in"
  L2_2 = Ok
  L2_2 = L2_2.requestAnimDict
  L3_2 = L0_2
  L2_2(L3_2)
  L2_2 = TaskPlayAnim
  L3_2 = PlayerPedId
  L3_2 = L3_2()
  L4_2 = L0_2
  L5_2 = L1_2
  L6_2 = 8.0
  L7_2 = -8.0
  L8_2 = -1
  L9_2 = 50
  L10_2 = 0
  L11_2 = false
  L12_2 = false
  L13_2 = false
  L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  L2_2 = animations
  L2_2.current = nil
end
L2_1.stopCall = L3_1
L2_1 = animations
function L3_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L0_2 = "cellphone@"
  L1_2 = "cellphone_call_listen_base"
  L2_2 = Ok
  L2_2 = L2_2.requestAnimDict
  L3_2 = L0_2
  L2_2(L3_2)
  L2_2 = TaskPlayAnim
  L3_2 = PlayerPedId
  L3_2 = L3_2()
  L4_2 = L0_2
  L5_2 = L1_2
  L6_2 = 8.0
  L7_2 = -8.0
  L8_2 = -1
  L9_2 = 50
  L10_2 = 0
  L11_2 = false
  L12_2 = false
  L13_2 = false
  L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  L2_2 = animations
  L2_2.current = nil
end
L2_1.stopVideoCallAnim = L3_1
L2_1 = animations
function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = "cellphone@"
  L2_2 = "cellphone_text_to_call"
  L3_2 = Ok
  L3_2 = L3_2.requestAnimDict
  L4_2 = L1_2
  L3_2(L4_2)
  L3_2 = A0_2.prop
  if not L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.createProp
    L3_2(L4_2)
  end
  L3_2 = TaskPlayAnim
  L4_2 = PlayerPedId
  L4_2 = L4_2()
  L5_2 = L1_2
  L6_2 = L2_2
  L7_2 = 8.0
  L8_2 = -8.0
  L9_2 = -1
  L10_2 = 50
  L11_2 = 0
  L12_2 = false
  L13_2 = false
  L14_2 = false
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
  L3_2 = A0_2.callPhoneANIM
  A0_2.current = L3_2
end
L2_1.callPhoneANIM = L3_1
L2_1 = animations
function L3_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L0_2 = GetPhoneState
  L0_2 = L0_2()
  if not L0_2 then
    return
  end
  L0_2 = animations
  L0_2 = L0_2.current
  L1_2 = animations
  L1_2 = L1_2.callPhoneANIM
  if L0_2 ~= L1_2 then
    return
  end
  L0_2 = PlayerPedId
  L0_2 = L0_2()
  L1_2 = "cellphone@"
  L2_2 = "cellphone_call_to_text"
  L3_2 = Ok
  L3_2 = L3_2.requestAnimDict
  L4_2 = L1_2
  L3_2(L4_2)
  L3_2 = TaskPlayAnim
  L4_2 = L0_2
  L5_2 = L1_2
  L6_2 = L2_2
  L7_2 = 8.0
  L8_2 = -8.0
  L9_2 = -1
  L10_2 = 50
  L11_2 = 0
  L12_2 = false
  L13_2 = false
  L14_2 = false
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
  L3_2 = animations
  L3_2.current = nil
end
L2_1.stopCallingAnim = L3_1
L2_1 = animations
function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = "cellphone@self"
  L2_2 = "selfie_in_from_text"
  L3_2 = Ok
  L3_2 = L3_2.requestAnimDict
  L4_2 = L1_2
  L3_2(L4_2)
  L3_2 = TaskPlayAnim
  L4_2 = PlayerPedId
  L4_2 = L4_2()
  L5_2 = L1_2
  L6_2 = L2_2
  L7_2 = 8.0
  L8_2 = -8.0
  L9_2 = -1
  L10_2 = 50
  L11_2 = 0
  L12_2 = false
  L13_2 = false
  L14_2 = false
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
  L3_2 = A0_2.takePhotoAnim
  A0_2.current = L3_2
end
L2_1.takePhotoAnim = L3_1
function L2_1()
  local L0_2, L1_2
  L0_2 = animations
  L0_2 = L0_2.current
  L1_2 = animations
  L1_2 = L1_2.cameraEmotePeace
  L0_2 = L0_2 == L1_2
  return L0_2
end
L3_1 = animations
function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = "cellphone@self@franklin@"
  L2_2 = "peace"
  L3_2 = Ok
  L3_2 = L3_2.requestAnimDict
  L4_2 = L1_2
  L3_2(L4_2)
  L3_2 = TaskPlayAnim
  L4_2 = PlayerPedId
  L4_2 = L4_2()
  L5_2 = L1_2
  L6_2 = L2_2
  L7_2 = 8.0
  L8_2 = -8.0
  L9_2 = -1
  L10_2 = 50
  L11_2 = 0
  L12_2 = false
  L13_2 = false
  L14_2 = false
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
  L3_2 = A0_2.cameraEmotePeace
  A0_2.current = L3_2
end
L3_1.cameraEmotePeace = L4_1
L3_1 = animations
function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = "cellphone@self@franklin@"
  L2_2 = "west_coast"
  L3_2 = Ok
  L3_2 = L3_2.requestAnimDict
  L4_2 = L1_2
  L3_2(L4_2)
  L3_2 = TaskPlayAnim
  L4_2 = PlayerPedId
  L4_2 = L4_2()
  L5_2 = L1_2
  L6_2 = L2_2
  L7_2 = 8.0
  L8_2 = -8.0
  L9_2 = -1
  L10_2 = 50
  L11_2 = 0
  L12_2 = false
  L13_2 = false
  L14_2 = false
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
  L3_2 = A0_2.cameraEmoteWestCoast
  L4_2 = A0_2
  L3_2 = L3_2(L4_2)
  A0_2.current = L3_2
end
L3_1.cameraEmoteWestCoast = L4_1
L3_1 = animations
function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = "cellphone@self@franklin@"
  L2_2 = "chest_bump"
  L3_2 = Ok
  L3_2 = L3_2.requestAnimDict
  L4_2 = L1_2
  L3_2(L4_2)
  L3_2 = TaskPlayAnim
  L4_2 = PlayerPedId
  L4_2 = L4_2()
  L5_2 = L1_2
  L6_2 = L2_2
  L7_2 = 8.0
  L8_2 = -8.0
  L9_2 = -1
  L10_2 = 50
  L11_2 = 0
  L12_2 = false
  L13_2 = false
  L14_2 = false
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
  L3_2 = A0_2.cameraEmoteChestBump
  A0_2.current = L3_2
end
L3_1.cameraEmoteChestBump = L4_1
L3_1 = animations
function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = "cellphone@self@trevor@"
  L2_2 = "throat_slit"
  L3_2 = Ok
  L3_2 = L3_2.requestAnimDict
  L4_2 = L1_2
  L3_2(L4_2)
  L3_2 = TaskPlayAnim
  L4_2 = PlayerPedId
  L4_2 = L4_2()
  L5_2 = L1_2
  L6_2 = L2_2
  L7_2 = 8.0
  L8_2 = -8.0
  L9_2 = -1
  L10_2 = 50
  L11_2 = 0
  L12_2 = false
  L13_2 = false
  L14_2 = false
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
  L3_2 = A0_2.cameraEmoteThroatSlit
  A0_2.current = L3_2
end
L3_1.cameraEmoteThroatSlit = L4_1
L3_1 = animations
function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = "cellphone@self@michael@"
  L2_2 = "run_chin"
  L3_2 = Ok
  L3_2 = L3_2.requestAnimDict
  L4_2 = L1_2
  L3_2(L4_2)
  L3_2 = TaskPlayAnim
  L4_2 = PlayerPedId
  L4_2 = L4_2()
  L5_2 = L1_2
  L6_2 = L2_2
  L7_2 = 8.0
  L8_2 = -8.0
  L9_2 = -1
  L10_2 = 50
  L11_2 = 0
  L12_2 = false
  L13_2 = false
  L14_2 = false
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
  L3_2 = A0_2.cameraEmoteThroatSlit
  A0_2.current = L3_2
end
L3_1.cameraEmoteRunChin = L4_1
L3_1 = animations
function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = "cellphone@self"
  L2_2 = "selfie_out_to_text"
  L3_2 = Ok
  L3_2 = L3_2.requestAnimDict
  L4_2 = L1_2
  L3_2(L4_2)
  L3_2 = TaskPlayAnim
  L4_2 = PlayerPedId
  L4_2 = L4_2()
  L5_2 = L1_2
  L6_2 = L2_2
  L7_2 = 8.0
  L8_2 = -8.0
  L9_2 = -1
  L10_2 = 50
  L11_2 = 0
  L12_2 = false
  L13_2 = false
  L14_2 = false
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
  L3_2 = A0_2.cameraCloseAnim
  A0_2.current = L3_2
end
L3_1.cameraCloseAnim = L4_1
L3_1 = RegisterNuiCallback
L4_1 = "camera:animations"
function L5_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = CreateThread
  function L3_2()
    local L0_3, L1_3
    L0_3 = A0_2.action
    if "peace" == L0_3 then
      L0_3 = animations
      L1_3 = L0_3
      L0_3 = L0_3.cameraEmotePeace
      L0_3(L1_3)
    else
      L0_3 = A0_2.action
      if "westCoast" == L0_3 then
        L0_3 = animations
        L1_3 = L0_3
        L0_3 = L0_3.cameraEmoteWestCoast
        L0_3(L1_3)
      else
        L0_3 = A0_2.action
        if "chestBump" == L0_3 then
          L0_3 = animations
          L1_3 = L0_3
          L0_3 = L0_3.cameraEmoteChestBump
          L0_3(L1_3)
        else
          L0_3 = A0_2.action
          if "throatSlit" == L0_3 then
            L0_3 = animations
            L1_3 = L0_3
            L0_3 = L0_3.cameraEmoteThroatSlit
            L0_3(L1_3)
          else
            L0_3 = A0_2.action
            if "runChin" == L0_3 then
              L0_3 = animations
              L1_3 = L0_3
              L0_3 = L0_3.cameraEmoteRunChin
              L0_3(L1_3)
            end
          end
        end
      end
    end
  end
  L2_2(L3_2)
  L2_2 = A1_2
  L3_2 = true
  L2_2(L3_2)
end
L3_1(L4_1, L5_1)
L3_1 = PhoneStateHandler
function L4_1(A0_2)
  local L1_2, L2_2, L3_2
  if A0_2 then
    L1_2 = L0_1
    L2_2 = L1_2
    L1_2 = L1_2.disarm
    L3_2 = PlayerPedId
    L3_2 = L3_2()
    L1_2(L2_2, L3_2)
    L1_2 = animations
    L1_2 = L1_2.current
    if L1_2 then
      L1_2 = animations
      L1_2 = L1_2.current
      L2_2 = animations
      L1_2(L2_2)
    else
      L1_2 = animations
      L2_2 = L1_2
      L1_2 = L1_2.usePhoneANIM
      L1_2(L2_2)
    end
  else
    L1_2 = animations
    L2_2 = L1_2
    L1_2 = L1_2.closePhoneAnim
    L3_2 = CallsHandler
    L3_2 = L3_2.state
    L1_2(L2_2, L3_2)
  end
end
L3_1(L4_1)
L3_1 = AddEventHandler
L4_1 = "okokPhone:client:deadStateUpdate"
function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  if A0_2 then
    L1_2 = Wait
    L2_2 = 100
    L1_2(L2_2)
    L1_2 = StopAnimTask
    L2_2 = PlayerPedId
    L2_2 = L2_2()
    L3_2 = "cellphone@"
    L4_2 = "cellphone_text_in"
    L5_2 = 1.0
    L1_2(L2_2, L3_2, L4_2, L5_2)
    L1_2 = StopAnimTask
    L2_2 = PlayerPedId
    L2_2 = L2_2()
    L3_2 = "cellphone@"
    L4_2 = "cellphone_text_out"
    L5_2 = 1.0
    L1_2(L2_2, L3_2, L4_2, L5_2)
    L1_2 = StopAnimTask
    L2_2 = PlayerPedId
    L2_2 = L2_2()
    L3_2 = "cellphone@"
    L4_2 = "cellphone_call_listen_base"
    L5_2 = 1.0
    L1_2(L2_2, L3_2, L4_2, L5_2)
    L1_2 = StopAnimTask
    L2_2 = PlayerPedId
    L2_2 = L2_2()
    L3_2 = "cellphone@"
    L4_2 = "cellphone_text_to_call"
    L5_2 = 1.0
    L1_2(L2_2, L3_2, L4_2, L5_2)
    L1_2 = StopAnimTask
    L2_2 = PlayerPedId
    L2_2 = L2_2()
    L3_2 = "cellphone@"
    L4_2 = "cellphone_call_to_text"
    L5_2 = 1.0
    L1_2(L2_2, L3_2, L4_2, L5_2)
    L1_2 = StopAnimTask
    L2_2 = PlayerPedId
    L2_2 = L2_2()
    L3_2 = "cellphone@"
    L4_2 = "cellphone_photo_idle"
    L5_2 = 1.0
    L1_2(L2_2, L3_2, L4_2, L5_2)
    L1_2 = animations
    L2_2 = L1_2
    L1_2 = L1_2.clearProp
    L1_2(L2_2)
  end
end
L3_1(L4_1, L5_1)
function L3_1()
  local L0_2, L1_2
  L0_2 = animations
  L0_2 = L0_2.current
  L1_2 = animations
  L1_2 = L1_2.usePhoneInCar
  if L0_2 == L1_2 then
    L0_2 = "anim@cellphone@in_car@ps"
    L1_2 = "cellphone_text_in"
    return L0_2, L1_2
  else
    L0_2 = animations
    L0_2 = L0_2.current
    L1_2 = animations
    L1_2 = L1_2.usePhone
    if L0_2 == L1_2 then
      L0_2 = "cellphone@"
      L1_2 = "cellphone_text_in"
      return L0_2, L1_2
    else
      L0_2 = animations
      L0_2 = L0_2.current
      L1_2 = animations
      L1_2 = L1_2.callPhoneANIM
      if L0_2 == L1_2 then
        L0_2 = "cellphone@"
        L1_2 = "cellphone_text_to_call"
        return L0_2, L1_2
      else
        L0_2 = animations
        L0_2 = L0_2.current
        L1_2 = animations
        L1_2 = L1_2.takePhotoAnim
        if L0_2 == L1_2 then
          L0_2 = "cellphone@self"
          L1_2 = "selfie"
          return L0_2, L1_2
        else
          L0_2 = L2_1
          L0_2 = L0_2()
          if L0_2 then
            return
          end
        end
      end
    end
  end
  L0_2 = nil
  L1_2 = nil
  return L0_2, L1_2
end
GetCurrentAnimDictAndName = L3_1
L3_1 = SetInterval
function L4_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L0_2 = isDead
  if L0_2 then
    return
  end
  L0_2 = animations
  L0_2 = L0_2.current
  if L0_2 then
    L0_2 = GetCurrentAnimDictAndName
    L0_2, L1_2 = L0_2()
    if L0_2 and L1_2 then
      L2_2 = IsEntityPlayingAnim
      L3_2 = PlayerPedId
      L3_2 = L3_2()
      L4_2 = L0_2
      L5_2 = L1_2
      L6_2 = 3
      L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
      if not L2_2 then
        L2_2 = L1_1.state
        L2_2 = L2_2["okokPhone:isOpen"]
        if L2_2 then
          L2_2 = animations
          L3_2 = L2_2
          L2_2 = L2_2.resumeCurrentAnimation
          L2_2(L3_2)
        end
      end
    end
  end
end
L5_1 = 300
L3_1(L4_1, L5_1)
