local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1
L0_1 = triggerClientEvent
L1_1 = {}
L2_1 = {}
L3_1 = {}
L4_1 = {}
L5_1 = {}
L6_1 = pairs
L7_1 = Config
L7_1 = L7_1.Services
L7_1 = L7_1.jobs
L6_1, L7_1, L8_1, L9_1 = L6_1(L7_1)
for L10_1, L11_1 in L6_1, L7_1, L8_1, L9_1 do
  L12_1 = L11_1.id
  L13_1 = {}
  L1_1[L12_1] = L13_1
  L12_1 = L11_1.id
  L13_1 = L11_1.label
  L3_1[L12_1] = L13_1
  L12_1 = ipairs
  L13_1 = L11_1.jobs
  L12_1, L13_1, L14_1, L15_1 = L12_1(L13_1)
  for L16_1, L17_1 in L12_1, L13_1, L14_1, L15_1 do
    L18_1 = L5_1[L17_1]
    if not L18_1 then
      L18_1 = L11_1.id
      L18_1 = L1_1[L18_1]
      L19_1 = L11_1.label
      L18_1[L17_1] = L19_1
      L18_1 = L11_1.id
      L2_1[L17_1] = L18_1
      L5_1[L17_1] = true
    end
  end
end
L6_1 = {}
function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2
  L4_2 = {}
  L4_2.charId = A0_2
  L4_2.name = A1_2
  L4_2.text = A2_2
  L4_2.gps = A3_2
  L5_2 = os
  L5_2 = L5_2.time
  L5_2 = L5_2()
  L5_2 = L5_2 * 1000
  L4_2.time = L5_2
  return L4_2
end
L8_1 = {}
L8_1.lastChecked = 0
L9_1 = {}
L8_1.services = L9_1
L9_1 = Config
L9_1 = L9_1.Services
L9_1 = L9_1.refresh_delay
if not L9_1 then
  L9_1 = 10
end
L10_1 = RegisterServerCallback
L11_1 = "services:getServicesOnline"
function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = os
  L1_2 = L1_2.time
  L1_2 = L1_2()
  L2_2 = L8_1.lastChecked
  L1_2 = L1_2 - L2_2
  L2_2 = L9_1
  if L1_2 < L2_2 then
    L2_2 = L8_1.services
    return L2_2
  end
  L2_2 = {}
  L3_2 = Utils
  L4_2 = L3_2
  L3_2 = L3_2.forEachPlayerChar
  function L5_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3
    L2_3 = Utils
    L3_3 = L2_3
    L2_3 = L2_3.getPlayerJobInfo
    L4_3 = A1_3
    L2_3 = L2_3(L3_3, L4_3)
    if L2_3 then
      L4_3 = L2_3.name
      L3_3 = L2_1
      L3_3 = L3_3[L4_3]
      if L3_3 then
        L4_3 = L2_2
        L4_3[L3_3] = true
      end
    end
  end
  L3_2(L4_2, L5_2)
  L8_1.services = L2_2
  L3_2 = os
  L3_2 = L3_2.time
  L3_2 = L3_2()
  L8_1.lastChecked = L3_2
  return L2_2
end
L10_1(L11_1, L12_1)
L10_1 = RegisterServerCallback
L11_1 = "services:getMyServiceChatIds"
function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = Utils
  L2_2 = L1_2
  L1_2 = L1_2.getPlayerObject
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_2 or L2_2
  if L1_2 then
    L2_2 = Utils
    L3_2 = L2_2
    L2_2 = L2_2.getCharacterId
    L4_2 = L1_2
    L2_2 = L2_2(L3_2, L4_2)
  end
  if not L2_2 then
    L3_2 = {}
    return L3_2
  end
  L3_2 = {}
  L4_2 = pairs
  L5_2 = L6_1
  L4_2, L5_2, L6_2, L7_2 = L4_2(L5_2)
  for L8_2, L9_2 in L4_2, L5_2, L6_2, L7_2 do
    L10_2 = L9_2.customer_charId
    if L10_2 == L2_2 then
      L10_2 = L9_2.service_id
      L11_2 = L9_2.id
      L3_2[L10_2] = L11_2
    end
  end
  return L3_2
end
L10_1(L11_1, L12_1)
L10_1 = RegisterServerCallback
L11_1 = "services:openServiceChat"
function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = Utils
  L3_2 = L2_2
  L2_2 = L2_2.getPlayerObject
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2 or L3_2
  if L2_2 then
    L3_2 = Utils
    L4_2 = L3_2
    L3_2 = L3_2.getCharacterId
    L5_2 = L2_2
    L3_2 = L3_2(L4_2, L5_2)
  end
  L4_2 = A1_2.service_id
  L5_2 = A1_2.text
  L6_2 = Phones
  L7_2 = L6_2
  L6_2 = L6_2.getPhoneNumber
  L8_2 = A0_2
  L6_2 = L6_2(L7_2, L8_2)
  if not L3_2 or not L6_2 then
    return
  end
  L7_2 = pairs
  L8_2 = L6_1
  L7_2, L8_2, L9_2, L10_2 = L7_2(L8_2)
  for L11_2, L12_2 in L7_2, L8_2, L9_2, L10_2 do
    L13_2 = L12_2.service_id
    if L13_2 == L4_2 then
      L13_2 = L12_2.customer_charId
      if L13_2 == L3_2 then
        L13_2 = L12_2.participants
        L13_2[A0_2] = true
        L13_2 = {}
        L13_2.isCustomer = false
        L14_2 = L12_2.id
        L13_2.id = L14_2
        L14_2 = L12_2.service_id
        L13_2.service_id = L14_2
        L14_2 = L12_2.job_label
        L13_2.job_label = L14_2
        L14_2 = L12_2.customer_name
        L13_2.customer_name = L14_2
        L14_2 = L12_2.customer_charId
        L13_2.customer_charId = L14_2
        L13_2.customer_phone = L6_2
        L14_2 = L12_2.lastMessage
        L13_2.lastMessage = L14_2
        L14_2 = L12_2.lastMessageTime
        L13_2.lastMessageTime = L14_2
        return L13_2
      end
    end
  end
  if not L5_2 then
    return
  end
  L7_2 = "%s:%s"
  L8_2 = L7_2
  L7_2 = L7_2.format
  L9_2 = A0_2
  L10_2 = L4_2
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L8_2 = L4_1
  L8_2 = L8_2[L7_2]
  if L8_2 then
    L8_2 = L4_1
    L8_2 = L8_2[L7_2]
    L9_2 = os
    L9_2 = L9_2.time
    L9_2 = L9_2()
    if L8_2 > L9_2 then
      L8_2 = notifyDI
      L9_2 = A0_2
      L10_2 = {}
      L10_2.app = "services"
      L10_2.title = "Cooldown"
      L10_2.text = "You need to wait before opening a new chat"
      L10_2.duration = 5000
      L8_2(L9_2, L10_2)
      return
  end
  else
    L8_2 = L4_1
    L8_2[L7_2] = nil
  end
  L8_2 = genUUID
  L8_2 = L8_2()
  L9_2 = Utils
  L10_2 = L9_2
  L9_2 = L9_2.getCharacterName
  L11_2 = L2_2
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = L7_1
  L11_2 = L3_2
  L12_2 = L9_2
  L13_2 = L5_2
  L10_2 = L10_2(L11_2, L12_2, L13_2)
  L11_2 = L1_1
  L11_2 = L11_2[L4_2]
  if not L11_2 then
    L11_2 = Ok
    L11_2 = L11_2.print
    L11_2 = L11_2.warn
    L12_2 = "player with charId %s kicked for trying to open a chat with a non existing job"
    L13_2 = L12_2
    L12_2 = L12_2.format
    L14_2 = L3_2
    L12_2, L13_2, L14_2 = L12_2(L13_2, L14_2)
    L11_2(L12_2, L13_2, L14_2)
    L11_2 = DropPlayer
    L12_2 = tostring
    L13_2 = A0_2
    L12_2 = L12_2(L13_2)
    L13_2 = "Invalid"
    L11_2(L12_2, L13_2)
    return
  end
  L11_2 = {}
  L11_2.id = L8_2
  L11_2.service_id = L4_2
  L12_2 = L3_1
  L12_2 = L12_2[L4_2]
  L11_2.job_label = L12_2
  L12_2 = {}
  L13_2 = L10_2
  L12_2[1] = L13_2
  L11_2.messages = L12_2
  L11_2.customer_name = L9_2
  L11_2.customer_charId = L3_2
  L11_2.customer_phone = L6_2
  L12_2 = {}
  L12_2[A0_2] = true
  L11_2.participants = L12_2
  L11_2.lastMessage = L5_2
  L12_2 = os
  L12_2 = L12_2.time
  L12_2 = L12_2()
  L12_2 = L12_2 * 1000
  L11_2.lastMessageTime = L12_2
  L12_2 = L6_1
  L12_2[L8_2] = L11_2
  L12_2 = CreateThread
  function L13_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = Utils
    L1_3 = L0_3
    L0_3 = L0_3.multiJobSpecificCallback
    L3_3 = L4_2
    L2_3 = L1_1
    L2_3 = L2_3[L3_3]
    function L3_3(A0_4, A1_4)
      local L2_4, L3_4, L4_4, L5_4, L6_4, L7_4
      L2_4 = Phones
      L3_4 = L2_4
      L2_4 = L2_4.getPhoneNumber
      L4_4 = A0_4
      L2_4 = L2_4(L3_4, L4_4)
      if not L2_4 then
        return
      end
      L3_4 = Phones
      L4_4 = L3_4
      L3_4 = L3_4.pushNotify
      L5_4 = L2_4
      L6_4 = {}
      L6_4.app = "services"
      L7_4 = Locales
      L7_4 = L7_4.new_chat
      L6_4.title = L7_4
      L7_4 = L9_2
      L6_4.message = L7_4
      L6_4.type = "normal"
      L3_4(L4_4, L5_4, L6_4)
    end
    L0_3(L1_3, L2_3, L3_3)
  end
  L12_2(L13_2)
  L12_2 = {}
  L12_2.isCustomer = false
  L13_2 = L11_2.id
  L12_2.id = L13_2
  L13_2 = L11_2.service_id
  L12_2.service_id = L13_2
  L13_2 = L11_2.job_label
  L12_2.job_label = L13_2
  L13_2 = L11_2.customer_name
  L12_2.customer_name = L13_2
  L13_2 = L11_2.customer_charId
  L12_2.customer_charId = L13_2
  L13_2 = L11_2.lastMessage
  L12_2.lastMessage = L13_2
  L13_2 = L11_2.lastMessageTime
  L12_2.lastMessageTime = L13_2
  return L12_2
end
L10_1(L11_1, L12_1)
L10_1 = RegisterNetEventOK
L11_1 = "services:openCustomerChat"
function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = tonumber
  L2_2 = source
  L1_2 = L1_2(L2_2)
  L2_2 = L6_1
  L2_2 = L2_2[A0_2]
  if not L2_2 then
    return
  end
  L2_2 = L6_1
  L2_2 = L2_2[A0_2]
  L2_2 = L2_2.participants
  L2_2[L1_2] = true
end
L10_1(L11_1, L12_1)
L10_1 = RegisterNetEventOK
L11_1 = "services:leaveChat"
function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = tonumber
  L2_2 = source
  L1_2 = L1_2(L2_2)
  L2_2 = L6_1
  L2_2 = L2_2[A0_2]
  if not L2_2 then
    return
  end
  L2_2 = L6_1
  L2_2 = L2_2[A0_2]
  L2_2 = L2_2.participants
  L2_2[L1_2] = nil
end
L10_1(L11_1, L12_1)
L10_1 = RegisterServerCallback
L11_1 = "services:getJobChats"
function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = Utils
  L2_2 = L1_2
  L1_2 = L1_2.getPlayerObject
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_2 or L2_2
  if L1_2 then
    L2_2 = Utils
    L3_2 = L2_2
    L2_2 = L2_2.getPlayerJobName
    L4_2 = L1_2
    L2_2 = L2_2(L3_2, L4_2)
  end
  if not L2_2 then
    return
  end
  L3_2 = {}
  L4_2 = pairs
  L5_2 = L6_1
  L4_2, L5_2, L6_2, L7_2 = L4_2(L5_2)
  for L8_2, L9_2 in L4_2, L5_2, L6_2, L7_2 do
    L10_2 = L9_2.service_id
    L11_2 = L2_1
    L11_2 = L11_2[L2_2]
    if L10_2 == L11_2 then
      L10_2 = #L3_2
      L10_2 = L10_2 + 1
      L11_2 = {}
      L12_2 = L9_2.id
      L11_2.id = L12_2
      L12_2 = L9_2.customer_name
      L11_2.customer_name = L12_2
      L12_2 = L9_2.customer_charId
      L11_2.customer_charId = L12_2
      L12_2 = L9_2.customer_phone
      L11_2.customer_phone = L12_2
      L12_2 = L9_2.service_id
      L11_2.service_id = L12_2
      L12_2 = L9_2.job_label
      L11_2.job_label = L12_2
      L12_2 = L9_2.lastMessage
      L11_2.lastMessage = L12_2
      L12_2 = L9_2.lastMessageTime
      L11_2.lastMessageTime = L12_2
      L3_2[L10_2] = L11_2
    end
  end
  return L3_2
end
L10_1(L11_1, L12_1)
L10_1 = RegisterServerCallback
L11_1 = "services:getMessages"
function L12_1(A0_2, A1_2)
  local L2_2
  L2_2 = L6_1
  L2_2 = L2_2[A1_2]
  if not L2_2 then
    return
  end
  L2_2 = L6_1
  L2_2 = L2_2[A1_2]
  L2_2 = L2_2.messages
  return L2_2
end
L10_1(L11_1, L12_1)
L10_1 = RegisterNetEventOK
L11_1 = "services:sendMessage"
function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = tonumber
  L2_2 = source
  L1_2 = L1_2(L2_2)
  L2_2 = Utils
  L3_2 = L2_2
  L2_2 = L2_2.getPlayerObject
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2 or L3_2
  if L2_2 then
    L3_2 = Utils
    L4_2 = L3_2
    L3_2 = L3_2.getCharacterId
    L5_2 = L2_2
    L3_2 = L3_2(L4_2, L5_2)
  end
  L4_2 = L2_2 or L4_2
  if L2_2 then
    L4_2 = Utils
    L5_2 = L4_2
    L4_2 = L4_2.getCharacterName
    L6_2 = L2_2
    L4_2 = L4_2(L5_2, L6_2)
  end
  if not L3_2 or not L4_2 then
    return
  end
  L6_2 = A0_2.id
  L5_2 = L6_1
  L5_2 = L5_2[L6_2]
  if not L5_2 then
    return
  end
  L6_2 = L7_1
  L7_2 = L3_2
  L8_2 = L4_2
  L9_2 = A0_2.text
  L10_2 = A0_2.gps
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
  L8_2 = A0_2.id
  L7_2 = L6_1
  L7_2 = L7_2[L8_2]
  L7_2 = L7_2.messages
  L9_2 = A0_2.id
  L8_2 = L6_1
  L8_2 = L8_2[L9_2]
  L8_2 = L8_2.messages
  L8_2 = #L8_2
  L8_2 = L8_2 + 1
  L7_2[L8_2] = L6_2
  L8_2 = A0_2.id
  L7_2 = L6_1
  L7_2 = L7_2[L8_2]
  L8_2 = A0_2.text
  L7_2.lastMessage = L8_2
  L8_2 = A0_2.id
  L7_2 = L6_1
  L7_2 = L7_2[L8_2]
  L8_2 = L6_2.time
  L7_2.lastMessageTime = L8_2
  L7_2 = pairs
  L8_2 = L5_2.participants
  L7_2, L8_2, L9_2, L10_2 = L7_2(L8_2)
  for L11_2 in L7_2, L8_2, L9_2, L10_2 do
    if L11_2 ~= L1_2 then
      L12_2 = L0_1
      L13_2 = "services:receiveMessage"
      L14_2 = L11_2
      L15_2 = {}
      L16_2 = A0_2.id
      L15_2.id = L16_2
      L15_2.msg = L6_2
      L12_2(L13_2, L14_2, L15_2)
    end
  end
end
L10_1(L11_1, L12_1)
L10_1 = RegisterNetEventOK
L11_1 = "services:deleteChat"
function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = L6_1
  L1_2 = L1_2[A0_2]
  if not L1_2 then
    return
  end
  L2_2 = pairs
  L3_2 = L1_2.participants
  L2_2, L3_2, L4_2, L5_2 = L2_2(L3_2)
  for L6_2 in L2_2, L3_2, L4_2, L5_2 do
    L7_2 = L0_1
    L8_2 = "services:chatClosed"
    L9_2 = L6_2
    L10_2 = A0_2
    L7_2(L8_2, L9_2, L10_2)
  end
  L2_2 = L1_2.service_id
  L3_2 = L6_1
  L3_2[A0_2] = nil
  L3_2 = "%s:%s"
  L4_2 = L3_2
  L3_2 = L3_2.format
  L5_2 = source
  L6_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = L4_1
  L5_2 = os
  L5_2 = L5_2.time
  L5_2 = L5_2()
  L6_2 = Config
  L6_2 = L6_2.Services
  L6_2 = L6_2.cooldown_delay
  L5_2 = L5_2 + L6_2
  L4_2[L3_2] = L5_2
end
L10_1(L11_1, L12_1)
