local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
L0_1 = {}
function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = triggerClientEvent
  L4_2 = "fixPhone"
  L5_2 = A0_2
  L3_2(L4_2, L5_2)
end
L0_1.phonefix = L1_1
function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A1_2.username
  L4_2 = A1_2.state
  L4_2 = "true" == L4_2
  L5_2 = toggleAccountVerification
  L6_2 = L3_2
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L6_2 = print
    L7_2 = "Account "
    L8_2 = L3_2
    L9_2 = " verification changed! Admin: "
    L10_2 = GetPlayerName
    L11_2 = A0_2
    L10_2 = L10_2(L11_2)
    L7_2 = L7_2 .. L8_2 .. L9_2 .. L10_2
    L6_2(L7_2)
  else
    L6_2 = print
    L7_2 = "Account "
    L8_2 = L3_2
    L9_2 = " not found! Admin: "
    L10_2 = GetPlayerName
    L11_2 = A0_2
    L10_2 = L10_2(L11_2)
    L7_2 = L7_2 .. L8_2 .. L9_2 .. L10_2
    L6_2(L7_2)
  end
end
L0_1.verifyvaccount = L1_1
function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A1_2.username
  L4_2 = A1_2.state
  L4_2 = "true" == L4_2
  L5_2 = toggleModVerification
  L6_2 = L3_2
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L6_2 = print
    L7_2 = "Mod "
    L8_2 = L3_2
    L9_2 = " verification changed! Admin: "
    L10_2 = GetPlayerName
    L11_2 = A0_2
    L10_2 = L10_2(L11_2)
    L7_2 = L7_2 .. L8_2 .. L9_2 .. L10_2
    L6_2(L7_2)
  else
    L6_2 = print
    L7_2 = "Mod "
    L8_2 = L3_2
    L9_2 = " not found! Admin: "
    L10_2 = GetPlayerName
    L11_2 = A0_2
    L10_2 = L10_2(L11_2)
    L7_2 = L7_2 .. L8_2 .. L9_2 .. L10_2
    L6_2(L7_2)
  end
end
L0_1.verifyvmod = L1_1
function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = Phones
  L4_2 = L3_2
  L3_2 = L3_2.getPhoneNumber
  L5_2 = A0_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = triggerClientEvent
    L5_2 = "setClipBoard"
    L6_2 = A0_2
    L7_2 = L3_2
    L4_2(L5_2, L6_2, L7_2)
  end
end
L0_1.phonenumber = L1_1
function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A1_2.alias
  L3_2 = A1_2.password
  L4_2 = exports
  L5_2 = ResourceName
  L4_2 = L4_2[L5_2]
  L5_2 = L4_2
  L4_2 = L4_2.createEmail
  L6_2 = L2_2
  L7_2 = L3_2
  L4_2(L5_2, L6_2, L7_2)
end
L0_1.createemail = L1_1
function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = exports
  L3_2 = ResourceName
  L2_2 = L2_2[L3_2]
  L3_2 = L2_2
  L2_2 = L2_2.resetEmailPassword
  L4_2 = A1_2.address
  L5_2 = A1_2.password
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  if L2_2 then
    L3_2 = print
    L4_2 = "Password reset for "
    L5_2 = A1_2.address
    L4_2 = L4_2 .. L5_2
    L3_2(L4_2)
  end
end
L0_1.resetemailpassword = L1_1
function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = tostring
  L3_2 = A1_2.pincode
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2
  L2_2 = L2_2.sub
  L4_2 = 1
  L5_2 = 4
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L3_2 = Utils
  L4_2 = L3_2
  L3_2 = L3_2.getPlayerObject
  L5_2 = A0_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2 or L4_2
  if L3_2 then
    L4_2 = Utils
    L5_2 = L4_2
    L4_2 = L4_2.getCharacterId
    L6_2 = L3_2
    L4_2 = L4_2(L5_2, L6_2)
  end
  L5_2 = Phones
  L6_2 = L5_2
  L5_2 = L5_2.getEquippedImei
  L7_2 = A0_2
  L5_2 = L5_2(L6_2, L7_2)
  if not L5_2 or not L4_2 then
    return
  end
  L6_2 = Phones
  L7_2 = L6_2
  L6_2 = L6_2.getPhoneData
  L8_2 = L5_2
  L6_2 = L6_2(L7_2, L8_2)
  if not L6_2 then
    return
  end
  L7_2 = L6_2.owner
  if L7_2 == L4_2 then
    L7_2 = MySQL
    L7_2 = L7_2.prepare
    L7_2 = L7_2.await
    L8_2 = "UPDATE okokphone_phones SET pincode = ? WHERE imei = ?"
    L9_2 = {}
    L10_2 = L2_2
    L11_2 = L5_2
    L9_2[1] = L10_2
    L9_2[2] = L11_2
    L7_2 = L7_2(L8_2, L9_2)
    if L7_2 then
      L8_2 = notifyDI
      L9_2 = A0_2
      L10_2 = {}
      L10_2.app = "settings"
      L10_2.title = "Success"
      L10_2.text = "Ping code updated"
      L10_2.duration = 3000
      L8_2(L9_2, L10_2)
    end
  end
end
L0_1.resetpin = L1_1
L1_1 = Ok
L1_1 = L1_1.array
L1_1 = L1_1.find
L2_1 = Config
L2_1 = L2_1.Commands
function L3_1(A0_2)
  local L1_2
  L1_2 = A0_2.id
  L1_2 = "911" == L1_2
  return L1_2
end
L1_1 = L1_1(L2_1, L3_1)
L2_1 = Ok
L2_1 = L2_1.array
L2_1 = L2_1.find
L3_1 = Config
L3_1 = L3_1.Commands
function L4_1(A0_2)
  local L1_2
  L1_2 = A0_2.id
  L1_2 = "311" == L1_2
  return L1_2
end
L2_1 = L2_1(L3_1, L4_1)
function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = ipairs
  L3_2 = A0_2
  L2_2, L3_2, L4_2, L5_2 = L2_2(L3_2)
  for L6_2, L7_2 in L2_2, L3_2, L4_2, L5_2 do
    if L7_2 == A1_2 then
      L8_2 = true
      return L8_2
    end
  end
  L2_2 = false
  return L2_2
end
L4_1 = {}
L5_1 = {}
function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L2_2 = L5_1
  L2_2 = L2_2[A0_2]
  if L2_2 then
    L2_2 = GetGameTimer
    L2_2 = L2_2()
    L3_2 = L5_1
    L3_2 = L3_2[A0_2]
    L2_2 = L2_2 - L3_2
    L3_2 = L1_1.notify_cooldown
    if L2_2 < L3_2 then
      L2_2 = notifyDI
      L3_2 = A0_2
      L4_2 = {}
      L4_2.app = "emergencies"
      L5_2 = Locales
      L5_2 = L5_2.emergency
      L4_2.title = L5_2
      L5_2 = Locales
      L5_2 = L5_2.emergency_cooldown
      L4_2.text = L5_2
      L4_2.duration = 5000
      L2_2(L3_2, L4_2)
      return
    end
  end
  L2_2 = A1_2.reason
  L3_2 = GetEntityCoords
  L4_2 = GetPlayerPed
  L5_2 = A0_2
  L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2 = L4_2(L5_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
  L4_2 = pairs
  L5_2 = Phones
  L5_2 = L5_2.equipped
  L4_2, L5_2, L6_2, L7_2 = L4_2(L5_2)
  for L8_2, L9_2 in L4_2, L5_2, L6_2, L7_2 do
    L10_2 = Utils
    L11_2 = L10_2
    L10_2 = L10_2.getPlayerObject
    L12_2 = L9_2.src
    L10_2 = L10_2(L11_2, L12_2)
    L11_2 = L9_2.src
    if L11_2 ~= A0_2 and L10_2 then
      L11_2 = Utils
      L12_2 = L11_2
      L11_2 = L11_2.getPlayerJobName
      L13_2 = L10_2
      L11_2 = L11_2(L12_2, L13_2)
      L12_2 = L3_1
      L13_2 = L1_1.jobs_notified
      L14_2 = L11_2
      L12_2 = L12_2(L13_2, L14_2)
      if L12_2 then
        L12_2 = Phones
        L13_2 = L12_2
        L12_2 = L12_2.pushNotifyViaImei
        L14_2 = L9_2.imei
        L15_2 = {}
        L15_2.app = "emergencies"
        L16_2 = Locales
        L16_2 = L16_2.emergency
        L15_2.title = L16_2
        L15_2.message = L2_2
        L16_2 = {}
        L17_2 = L3_2.x
        L16_2.x = L17_2
        L17_2 = L3_2.y
        L16_2.y = L17_2
        L15_2.coords = L16_2
        L15_2.type = "emergency"
        L12_2(L13_2, L14_2, L15_2)
      end
    end
  end
  L4_2 = notifyDI
  L5_2 = A0_2
  L6_2 = {}
  L6_2.app = "emergencies"
  L7_2 = Locales
  L7_2 = L7_2.emergency
  L6_2.title = L7_2
  L7_2 = Locales
  L7_2 = L7_2.emergency_sent
  L6_2.text = L7_2
  L6_2.duration = 5000
  L4_2(L5_2, L6_2)
  L4_2 = L5_1
  L5_2 = GetGameTimer
  L5_2 = L5_2()
  L4_2[A0_2] = L5_2
end
L0_1["911"] = L6_1
function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L2_2 = L4_1
  L2_2 = L2_2[A0_2]
  if L2_2 then
    L2_2 = GetGameTimer
    L2_2 = L2_2()
    L3_2 = L4_1
    L3_2 = L3_2[A0_2]
    L2_2 = L2_2 - L3_2
    L3_2 = L2_1.notify_cooldown
    if L2_2 < L3_2 then
      L2_2 = notifyDI
      L3_2 = A0_2
      L4_2 = {}
      L4_2.app = "emergencies"
      L5_2 = Locales
      L5_2 = L5_2.emergency
      L4_2.title = L5_2
      L5_2 = Locales
      L5_2 = L5_2.emergency_cooldown
      L4_2.text = L5_2
      L4_2.duration = 5000
      L2_2(L3_2, L4_2)
      return
    end
  end
  L2_2 = A1_2.reason
  L3_2 = GetEntityCoords
  L4_2 = GetPlayerPed
  L5_2 = A0_2
  L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2 = L4_2(L5_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
  L4_2 = pairs
  L5_2 = Phones
  L5_2 = L5_2.equipped
  L4_2, L5_2, L6_2, L7_2 = L4_2(L5_2)
  for L8_2, L9_2 in L4_2, L5_2, L6_2, L7_2 do
    L10_2 = Utils
    L11_2 = L10_2
    L10_2 = L10_2.getPlayerObject
    L12_2 = L9_2.src
    L10_2 = L10_2(L11_2, L12_2)
    L11_2 = L9_2.src
    if L11_2 ~= A0_2 and L10_2 then
      L11_2 = Utils
      L12_2 = L11_2
      L11_2 = L11_2.getPlayerJobName
      L13_2 = L10_2
      L11_2 = L11_2(L12_2, L13_2)
      L12_2 = L3_1
      L13_2 = L2_1.jobs_notified
      L14_2 = L11_2
      L12_2 = L12_2(L13_2, L14_2)
      if L12_2 then
        L12_2 = Phones
        L13_2 = L12_2
        L12_2 = L12_2.pushNotifyViaImei
        L14_2 = L9_2.imei
        L15_2 = {}
        L15_2.app = "emergencies"
        L16_2 = Locales
        L16_2 = L16_2.emergency
        L15_2.title = L16_2
        L15_2.message = L2_2
        L16_2 = {}
        L17_2 = L3_2.x
        L16_2.x = L17_2
        L17_2 = L3_2.y
        L16_2.y = L17_2
        L15_2.coords = L16_2
        L15_2.type = "emergency"
        L12_2(L13_2, L14_2, L15_2)
      end
    end
  end
  L4_2 = notifyDI
  L5_2 = A0_2
  L6_2 = {}
  L6_2.app = "emergencies"
  L7_2 = Locales
  L7_2 = L7_2.emergency
  L6_2.title = L7_2
  L7_2 = Locales
  L7_2 = L7_2.emergency_sent
  L6_2.text = L7_2
  L6_2.duration = 5000
  L4_2(L5_2, L6_2)
  L4_2 = L4_1
  L5_2 = GetGameTimer
  L5_2 = L5_2()
  L4_2[A0_2] = L5_2
end
L0_1["311"] = L6_1
L6_1 = ipairs
L7_1 = Config
L7_1 = L7_1.Commands
L6_1, L7_1, L8_1, L9_1 = L6_1(L7_1)
for L10_1, L11_1 in L6_1, L7_1, L8_1, L9_1 do
  L12_1 = L11_1.enabled
  if L12_1 then
    L12_1 = L11_1.name
    L12_1 = L0_1[L12_1]
    if L12_1 then
      L12_1 = Ok
      L12_1 = L12_1.addCommand
      L13_1 = L11_1.name
      L14_1 = L11_1.props
      L15_1 = L11_1.id
      L15_1 = L0_1[L15_1]
      L12_1(L13_1, L14_1, L15_1)
    end
  end
end
