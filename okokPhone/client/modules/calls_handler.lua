local L0_1, L1_1, L2_1, L3_1
L0_1 = {}
L0_1.state = false
L0_1.channelId = 0
L0_1.videoCall = false
CallsHandler = L0_1
L0_1 = CallsHandler
function L1_1(A0_2)
  local L1_2
  L1_2 = A0_2.state
  return L1_2
end
L0_1.IsInCall = L1_1
L0_1 = CallsHandler
function L1_1(A0_2)
  local L1_2
  L1_2 = A0_2.state
  return L1_2
end
L0_1.isAvailable = L1_1
L0_1 = CallsHandler
function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = zoneSignal
  if 5 == L2_2 then
    L2_2 = notifyDI
    L3_2 = {}
    L3_2.app = "calls"
    L4_2 = Locales
    L4_2 = L4_2.cant_call
    L3_2.title = L4_2
    L4_2 = Locales
    L4_2 = L4_2.no_signal
    L3_2.text = L4_2
    L3_2.duration = 5000
    L2_2(L3_2)
    L2_2 = {}
    L2_2.status = false
    L2_2.channelId = 0
    return L2_2
  end
  L2_2 = triggerServerCallback
  L3_2 = "CallPlayer"
  L4_2 = {}
  L4_2.targetNumber = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.status
  if "calling" == L3_2 then
    A0_2.state = true
    L3_2 = L2_2.channelId
    A0_2.channelId = L3_2
    L3_2 = pcall
    function L4_2()
      local L0_3, L1_3
      L0_3 = animations
      L1_3 = L0_3
      L0_3 = L0_3.callPhoneANIM
      L0_3(L1_3)
    end
    L3_2(L4_2)
  end
  return L2_2
end
L0_1.CallPlayer = L1_1
L0_1 = CallsHandler
function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = zoneSignal
  if 5 == L2_2 then
    L2_2 = notifyDI
    L3_2 = {}
    L3_2.app = "calls"
    L4_2 = Locales
    L4_2 = L4_2.cant_call
    L3_2.title = L4_2
    L4_2 = Locales
    L4_2 = L4_2.no_signal
    L3_2.text = L4_2
    L3_2.duration = 5000
    L2_2(L3_2)
    L2_2 = {}
    L2_2.status = false
    L2_2.channelId = 0
    return L2_2
  end
  L2_2 = triggerServerCallback
  L3_2 = "CallJob"
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.status
  if "calling" == L3_2 then
    A0_2.state = true
    L3_2 = L2_2.channelId
    A0_2.channelId = L3_2
    L3_2 = pcall
    function L4_2()
      local L0_3, L1_3
      L0_3 = animations
      L1_3 = L0_3
      L0_3 = L0_3.callPhoneANIM
      L0_3(L1_3)
    end
    L3_2(L4_2)
  end
  return L2_2
end
L0_1.CallJob = L1_1
L0_1 = CallsHandler
function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = zoneSignal
  if 5 == L2_2 then
    L2_2 = notifyDI
    L3_2 = {}
    L3_2.app = "calls"
    L4_2 = Locales
    L4_2 = L4_2.cant_call
    L3_2.title = L4_2
    L4_2 = Locales
    L4_2 = L4_2.no_signal
    L3_2.text = L4_2
    L3_2.duration = 5000
    L2_2(L3_2)
    L2_2 = {}
    L2_2.status = false
    L2_2.channelId = 0
    return L2_2
  end
  L2_2 = triggerServerCallback
  L3_2 = "CallService"
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.status
  if "calling" == L3_2 then
    A0_2.state = true
    L3_2 = L2_2.channelId
    A0_2.channelId = L3_2
    L3_2 = pcall
    function L4_2()
      local L0_3, L1_3
      L0_3 = animations
      L1_3 = L0_3
      L0_3 = L0_3.callPhoneANIM
      L0_3(L1_3)
    end
    L3_2(L4_2)
  end
  return L2_2
end
L0_1.CallService = L1_1
L0_1 = CallsHandler
function L1_1(A0_2)
  local L1_2, L2_2
  A0_2.state = true
  L1_2 = pcall
  function L2_2()
    local L0_3, L1_3
    L0_3 = animations
    L1_3 = L0_3
    L0_3 = L0_3.callPhoneANIM
    L0_3(L1_3)
  end
  L1_2(L2_2)
  L1_2 = voiceHandler
  L1_2 = L1_2.setVolume
  L2_2 = 100
  L1_2(L2_2)
end
L0_1.CallAccepted = L1_1
L0_1 = CallsHandler
function L1_1(A0_2, A1_2)
  local L2_2, L3_2
  if "rejected" == A1_2 then
    L2_2 = fetchNUI
    L3_2 = "callRejected"
    L2_2(L3_2)
  else
    L2_2 = fetchNUI
    L3_2 = "endCall"
    L2_2(L3_2)
  end
  L3_2 = A0_2
  L2_2 = A0_2.Reset
  L2_2(L3_2)
end
L0_1.EndCall = L1_1
L0_1 = CallsHandler
function L1_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = voiceHandler
  L2_2 = L2_2.setCallChannel
  if A1_2 then
    L3_2 = 0
    if L3_2 then
      goto lbl_11
    end
  end
  L3_2 = LocalPlayer
  L3_2 = L3_2.state
  L3_2 = L3_2["okokPhone:calls:channelId"]
  ::lbl_11::
  L2_2(L3_2)
end
L0_1.MuteMic = L1_1
L0_1 = CallsHandler
function L1_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = voiceHandler
  L2_2 = L2_2.setVolume
  if A1_2 then
    L3_2 = 100
    if L3_2 then
      goto lbl_9
    end
  end
  L3_2 = 0
  ::lbl_9::
  L2_2(L3_2)
end
L0_1.MuteAudio = L1_1
L0_1 = CallsHandler
function L1_1(A0_2)
  local L1_2, L2_2
  L1_2 = GetPhoneState
  L1_2 = L1_2()
  if L1_2 then
    L1_2 = IsCameraOpen
    if L1_2 then
      IsCameraOpen = false
      L1_2 = CameraControl
      L2_2 = L1_2
      L1_2 = L1_2.DestroyCamera
      L1_2(L2_2)
    end
  end
  L1_2 = animations
  L1_2 = L1_2.stopCallingAnim
  L1_2()
  A0_2.state = false
  A0_2.channelId = 0
  L1_2 = voiceHandler
  L1_2 = L1_2.setCallChannel
  L2_2 = 0
  L1_2(L2_2)
  L1_2 = voiceHandler
  L1_2 = L1_2.setVolume
  L2_2 = 100
  L1_2(L2_2)
end
L0_1.Reset = L1_1
L0_1 = RegisterNetEventOK
L1_1 = "ReceiveCall"
function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = LocalPlayer
  L1_2 = L1_2.state
  L1_2 = L1_2["okokPhone:airplaneMode"]
  if L1_2 then
    L1_2 = triggerServerEvent
    L2_2 = "RejectCall"
    L3_2 = A0_2.channelId
    L1_2(L2_2, L3_2)
    return
  end
  L1_2 = fetchNUI
  L2_2 = "incomingCall"
  L3_2 = {}
  L4_2 = A0_2.caller
  L3_2.number = L4_2
  L1_2(L2_2, L3_2)
  L1_2 = CallsHandler
  L2_2 = A0_2.caller
  L1_2.currentPendingCall = L2_2
  L1_2 = CallsHandler
  L2_2 = A0_2.channelId
  L1_2.channelId = L2_2
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNetEventOK
L1_1 = "CallAccepted"
function L2_1()
  local L0_2, L1_2
  L0_2 = CallsHandler
  L1_2 = L0_2
  L0_2 = L0_2.CallAccepted
  L0_2(L1_2)
  L0_2 = fetchNUI
  L1_2 = "callAccepted"
  L0_2(L1_2)
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNetEventOK
L1_1 = "callClosed"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  if A1_2 then
    L2_2 = CallsHandler
    L2_2 = L2_2.channelId
    if A1_2 ~= L2_2 then
      return
    end
  end
  L2_2 = CallsHandler
  L3_2 = L2_2
  L2_2 = L2_2.EndCall
  L4_2 = A0_2
  L2_2(L3_2, L4_2)
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNuiCallback
L1_1 = "MuteCall"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = CallsHandler
  L3_2 = L2_2
  L2_2 = L2_2.MuteMic
  L4_2 = A0_2.state
  L2_2(L3_2, L4_2)
  L2_2 = A1_2
  L3_2 = true
  L2_2(L3_2)
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNuiCallback
L1_1 = "MuteAudio"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = CallsHandler
  L3_2 = L2_2
  L2_2 = L2_2.MuteAudio
  L4_2 = A0_2.state
  L2_2(L3_2, L4_2)
  L2_2 = A1_2
  L3_2 = true
  L2_2(L3_2)
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNuiCallback
L1_1 = "CallPlayer"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = LocalPlayer
  L2_2 = L2_2.state
  L2_2 = L2_2["okokPhone:airplaneMode"]
  if L2_2 then
    L2_2 = notifyDI
    L3_2 = {}
    L3_2.app = "calls"
    L4_2 = Locales
    L4_2 = L4_2.cant_call
    L3_2.title = L4_2
    L4_2 = Locales
    L4_2 = L4_2.airplane_mode_is_enabled
    L3_2.text = L4_2
    L3_2.duration = 5000
    L2_2(L3_2)
    L2_2 = A1_2
    L3_2 = false
    L2_2(L3_2)
    return
  end
  L2_2 = CallsHandler
  L3_2 = L2_2
  L2_2 = L2_2.CallPlayer
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A1_2
  L4_2 = L2_2.status
  L3_2(L4_2)
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNuiCallback
L1_1 = "CallJob"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = LocalPlayer
  L2_2 = L2_2.state
  L2_2 = L2_2["okokPhone:airplaneMode"]
  if L2_2 then
    L2_2 = notifyDI
    L3_2 = {}
    L3_2.app = "calls"
    L4_2 = Locales
    L4_2 = L4_2.cant_call
    L3_2.title = L4_2
    L4_2 = Locales
    L4_2 = L4_2.airplane_mode_is_enabled
    L3_2.text = L4_2
    L3_2.duration = 5000
    L2_2(L3_2)
    L2_2 = A1_2
    L3_2 = false
    L2_2(L3_2)
    return
  end
  L2_2 = CallsHandler
  L3_2 = L2_2
  L2_2 = L2_2.CallJob
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A1_2
  L4_2 = L2_2.status
  L3_2(L4_2)
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNuiCallback
L1_1 = "CallService"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = LocalPlayer
  L2_2 = L2_2.state
  L2_2 = L2_2["okokPhone:airplaneMode"]
  if L2_2 then
    L2_2 = notifyDI
    L3_2 = {}
    L3_2.app = "calls"
    L4_2 = Locales
    L4_2 = L4_2.cant_call
    L3_2.title = L4_2
    L4_2 = Locales
    L4_2 = L4_2.airplane_mode_is_enabled
    L3_2.text = L4_2
    L3_2.duration = 5000
    L2_2(L3_2)
    L2_2 = A1_2
    L3_2 = false
    L2_2(L3_2)
    return
  end
  L2_2 = CallsHandler
  L3_2 = L2_2
  L2_2 = L2_2.CallService
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A1_2
  L4_2 = L2_2.status
  L3_2(L4_2)
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNuiCallback
L1_1 = "AcceptCall"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = triggerServerEvent
  L3_2 = "AcceptCall"
  L4_2 = CallsHandler
  L4_2 = L4_2.channelId
  L2_2(L3_2, L4_2)
  L2_2 = CallsHandler
  L3_2 = L2_2
  L2_2 = L2_2.CallAccepted
  L2_2(L3_2)
  L2_2 = A1_2
  L3_2 = true
  L2_2(L3_2)
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNuiCallback
L1_1 = "EndCall"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = triggerServerEvent
  L3_2 = "EndCall"
  L4_2 = CallsHandler
  L4_2 = L4_2.channelId
  L2_2(L3_2, L4_2)
  L2_2 = CallsHandler
  L3_2 = L2_2
  L2_2 = L2_2.Reset
  L2_2(L3_2)
  L2_2 = A1_2
  L3_2 = true
  L2_2(L3_2)
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNuiCallback
L1_1 = "RejectCall"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = triggerServerEvent
  L3_2 = "RejectCall"
  L4_2 = CallsHandler
  L4_2 = L4_2.channelId
  L2_2(L3_2, L4_2)
  L2_2 = CallsHandler
  L3_2 = L2_2
  L2_2 = L2_2.Reset
  L2_2(L3_2)
  L2_2 = A1_2
  L3_2 = true
  L2_2(L3_2)
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNuiCallback
L1_1 = "StopCallingAnim"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = pcall
  L3_2 = animations
  L3_2 = L3_2.stopCallingAnim
  L2_2(L3_2)
  L2_2 = A1_2
  L3_2 = true
  L2_2(L3_2)
end
L0_1(L1_1, L2_1)
L0_1 = AddStateBagChangeHandler
L1_1 = "okokPhone:calls:channelId"
L2_1 = nil
function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = GetPlayerFromStateBagName
  L4_2 = A0_2
  L3_2 = L3_2(L4_2)
  L4_2 = PlayerId
  L4_2 = L4_2()
  if L4_2 == L3_2 then
    L4_2 = CallsHandler
    L5_2 = A2_2 or L5_2
    if not A2_2 then
      L5_2 = 0
    end
    L4_2.channelId = L5_2
    L4_2 = voiceHandler
    L4_2 = L4_2.setCallChannel
    L5_2 = A2_2 or L5_2
    if not A2_2 then
      L5_2 = 0
    end
    L4_2(L5_2)
  end
end
L0_1(L1_1, L2_1, L3_1)
L0_1 = RegisterNUIServer
L1_1 = "calls:webrtc:sendOffer"
L0_1(L1_1)
L0_1 = RegisterNUIServer
L1_1 = "calls:webrtc:sendAnswer"
L0_1(L1_1)
L0_1 = RegisterNUIServer
L1_1 = "calls:webrtc:sendIceCandidate"
L0_1(L1_1)
L0_1 = RegisterNUIServer
L1_1 = "calls:requestVideoCall"
L0_1(L1_1)
L0_1 = RegisterNUIServer
L1_1 = "calls:rejectVideoCall"
L0_1(L1_1)
L0_1 = RegisterNuiCallback
L1_1 = "StartVideoCall"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = CallsHandler
  L2_2.videoCall = true
  L2_2 = triggerServerEvent
  L3_2 = "StartVideoCall"
  L2_2(L3_2)
  L2_2 = A1_2
  L3_2 = true
  L2_2(L3_2)
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNuiCallback
L1_1 = "StopVideoCall"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = triggerServerEvent
  L3_2 = "StopVideoCall"
  L2_2(L3_2)
  L2_2 = SetNuiFocus
  L3_2 = true
  L4_2 = true
  L2_2(L3_2, L4_2)
  L2_2 = A1_2
  L3_2 = true
  L2_2(L3_2)
  L2_2 = CameraControl
  L3_2 = L2_2
  L2_2 = L2_2.DestroyCamera
  L2_2(L3_2)
  L2_2 = CallsHandler
  L2_2 = L2_2.state
  if L2_2 then
    L2_2 = animations
    L2_2 = L2_2.stopVideoCallAnim
    L2_2()
    L2_2 = CallsHandler
    L2_2.videoCall = false
  end
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNetEventOK
L1_1 = "calls:webrtc:receiveOffer"
function L2_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = okPrint
  L2_2 = "received offer"
  L1_2(L2_2)
  L1_2 = fetchNUI
  L2_2 = "webrtc:receiveOffer"
  L3_2 = {}
  L3_2.offer = A0_2
  L1_2(L2_2, L3_2)
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNetEventOK
L1_1 = "calls:webrtc:receiveAnswer"
function L2_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = okPrint
  L2_2 = "received answer"
  L1_2(L2_2)
  L1_2 = fetchNUI
  L2_2 = "webrtc:receiveAnswer"
  L3_2 = {}
  L3_2.answer = A0_2
  L1_2(L2_2, L3_2)
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNetEventOK
L1_1 = "calls:webrtc:receiveIceCandidate"
function L2_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = okPrint
  L2_2 = "received candidate"
  L1_2(L2_2)
  L1_2 = fetchNUI
  L2_2 = "webrtc:receiveIceCandidate"
  L3_2 = {}
  L3_2.candidate = A0_2
  L1_2(L2_2, L3_2)
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNetEventOK
L1_1 = "VideoCallStarted"
function L2_1()
  local L0_2, L1_2
  L0_2 = CallsHandler
  L0_2.videoCall = true
  L0_2 = fetchNUI
  L1_2 = "VideoCallStarted"
  L0_2(L1_2)
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNetEventOK
L1_1 = "StopVideoCall"
function L2_1()
  local L0_2, L1_2
  L0_2 = CameraControl
  L1_2 = L0_2
  L0_2 = L0_2.DestroyCamera
  L0_2(L1_2)
  L0_2 = fetchNUI
  L1_2 = "StopVideoCall"
  L0_2(L1_2)
  L0_2 = GetPhoneState
  L0_2 = L0_2()
  if L0_2 then
    L0_2 = CallsHandler
    L0_2 = L0_2.videoCall
    if L0_2 then
      L0_2 = animations
      L0_2 = L0_2.stopVideoCallAnim
      L0_2()
    end
  end
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNetEventOK
L1_1 = "calls:videoCallRequest"
function L2_1()
  local L0_2, L1_2
  L0_2 = fetchNUI
  L1_2 = "calls:videoCallRequest"
  L0_2(L1_2)
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNetEventOK
L1_1 = "calls:videoCallRejected"
function L2_1()
  local L0_2, L1_2
  L0_2 = fetchNUI
  L1_2 = "calls:videoCallRejected"
  L0_2(L1_2)
end
L0_1(L1_1, L2_1)
L0_1 = AddEventHandler
L1_1 = "okokPhone:client:deadStateUpdate"
function L2_1(A0_2)
  local L1_2, L2_2, L3_2
  if A0_2 then
    L1_2 = CallsHandler
    L1_2 = L1_2.state
    if L1_2 then
      L1_2 = fetchNUI
      L2_2 = "endCall"
      L1_2(L2_2)
      L1_2 = triggerServerEvent
      L2_2 = "EndCall"
      L3_2 = CallsHandler
      L3_2 = L3_2.channelId
      L1_2(L2_2, L3_2)
      L1_2 = CallsHandler
      L2_2 = L1_2
      L1_2 = L1_2.Reset
      L1_2(L2_2)
    end
  end
end
L0_1(L1_1, L2_1)
L0_1 = exports
L1_1 = "isInCall"
function L2_1()
  local L0_2, L1_2
  L0_2 = CallsHandler
  L1_2 = L0_2
  L0_2 = L0_2.IsInCall
  return L0_2(L1_2)
end
L0_1(L1_1, L2_1)
L0_1 = exports
L1_1 = "createCall"
function L2_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = fetchNUI
  L2_2 = "createCall"
  L3_2 = {}
  L3_2.phoneNumber = A0_2
  L1_2(L2_2, L3_2)
end
L0_1(L1_1, L2_1)
L0_1 = exports
L1_1 = "createCallJob"
function L2_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = fetchNUI
  L2_2 = "createCallJob"
  L3_2 = {}
  L3_2.jobName = A0_2
  L1_2(L2_2, L3_2)
end
L0_1(L1_1, L2_1)
L0_1 = exports
L1_1 = "endCall"
function L2_1()
  local L0_2, L1_2, L2_2
  L0_2 = triggerServerEvent
  L1_2 = "EndCall"
  L2_2 = CallsHandler
  L2_2 = L2_2.channelId
  L0_2(L1_2, L2_2)
  L0_2 = CallsHandler
  L1_2 = L0_2
  L0_2 = L0_2.Reset
  L0_2(L1_2)
end
L0_1(L1_1, L2_1)
