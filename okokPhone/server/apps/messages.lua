local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
L0_1 = false
function L1_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L1_2 = L0_1
  if not L1_2 then
    L1_2 = [[
        SELECT DISTINCT c.*
        FROM okokphone_chat_participants p
        JOIN okokphone_chats c ON p.chat_id = c.id
        WHERE p.phone_number = ? AND p.active = 1
        ORDER BY c.timestamp DESC;
      ]]
    L2_2 = MySQL
    L2_2 = L2_2.query
    L2_2 = L2_2.await
    L3_2 = L1_2
    L4_2 = {}
    L5_2 = A0_2
    L4_2[1] = L5_2
    L2_2 = L2_2(L3_2, L4_2)
    L3_2 = ipairs
    L4_2 = L2_2
    L3_2, L4_2, L5_2, L6_2 = L3_2(L4_2)
    for L7_2, L8_2 in L3_2, L4_2, L5_2, L6_2 do
      L9_2 = [[
          SELECT phone_number
          FROM okokphone_chat_participants
          WHERE chat_id = ? AND active = 1;
        ]]
      L10_2 = MySQL
      L10_2 = L10_2.query
      L10_2 = L10_2.await
      L11_2 = L9_2
      L12_2 = {}
      L13_2 = L8_2.id
      L12_2[1] = L13_2
      L10_2 = L10_2(L11_2, L12_2)
      L11_2 = {}
      L12_2 = ipairs
      L13_2 = L10_2
      L12_2, L13_2, L14_2, L15_2 = L12_2(L13_2)
      for L16_2, L17_2 in L12_2, L13_2, L14_2, L15_2 do
        L18_2 = table
        L18_2 = L18_2.insert
        L19_2 = L11_2
        L20_2 = L17_2.phone_number
        L18_2(L19_2, L20_2)
      end
      L12_2 = json
      L12_2 = L12_2.encode
      L13_2 = L11_2
      L12_2 = L12_2(L13_2)
      L8_2.participants = L12_2
    end
    return L2_2
  end
  L1_2 = [[
WITH chat_participants AS (
    SELECT
        chat_id,
        JSON_ARRAYAGG(phone_number) AS participants
    FROM
        okokphone_chat_participants
    GROUP BY
        chat_id
)
SELECT
    c.*,
    cp.participants
FROM
    okokphone_chat_participants p
JOIN
    okokphone_chats c
ON
    p.chat_id = c.id
JOIN
    chat_participants cp
ON
    c.id = cp.chat_id
WHERE
    p.phone_number = ?
    AND p.active = 1
ORDER BY
    c.timestamp DESC;
]]
  L2_2 = MySQL
  L2_2 = L2_2.query
  L2_2 = L2_2.await
  L3_2 = L1_2
  L4_2 = {}
  L5_2 = A0_2
  L4_2[1] = L5_2
  L2_2 = L2_2(L3_2, L4_2)
  return L2_2
end
L2_1 = setmetatable
L3_1 = {}
L4_1 = {}
function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  if not A1_2 then
    return
  end
  L2_2 = rawset
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = {}
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = A0_2[A1_2]
  return L2_2
end
L4_1.__index = L5_1
L2_1 = L2_1(L3_1, L4_1)
function L3_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L4_2 = Phones
  L5_2 = L4_2
  L4_2 = L4_2.getPhoneNumber
  L6_2 = A0_2
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    return
  end
  L5_2 = MySQL
  L5_2 = L5_2.rawExecute
  L5_2 = L5_2.await
  L6_2 = "SELECT phone_number FROM okokphone_chat_participants WHERE chat_id = ? AND active = 1"
  L7_2 = {}
  L8_2 = A2_2
  L7_2[1] = L8_2
  L5_2 = L5_2(L6_2, L7_2)
  if not L5_2 then
    return
  end
  L6_2 = {}
  L7_2 = A1_2
  L8_2 = A3_2.id
  L9_2 = A2_2
  L10_2 = L4_2
  L11_2 = A3_2.text
  L12_2 = A3_2.media_type
  L13_2 = A3_2.media_src
  L14_2 = A3_2.audio
  L15_2 = A3_2.gps
  if L15_2 then
    L15_2 = type
    L16_2 = A3_2.gps
    L15_2 = L15_2(L16_2)
    if "table" == L15_2 then
      L15_2 = json
      L15_2 = L15_2.encode
      L16_2 = A3_2.gps
      L15_2 = L15_2(L16_2)
      if L15_2 then
        goto lbl_48
      end
    end
    L15_2 = A3_2.gps
    if L15_2 then
      goto lbl_48
    end
  end
  L15_2 = nil
  ::lbl_48::
  L16_2 = genTimestamp
  L16_2, L17_2, L18_2, L19_2, L20_2 = L16_2()
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L6_2[3] = L9_2
  L6_2[4] = L10_2
  L6_2[5] = L11_2
  L6_2[6] = L12_2
  L6_2[7] = L13_2
  L6_2[8] = L14_2
  L6_2[9] = L15_2
  L6_2[10] = L16_2
  L6_2[11] = L17_2
  L6_2[12] = L18_2
  L6_2[13] = L19_2
  L6_2[14] = L20_2
  L7_2 = {}
  L8_2 = {}
  L8_2.query = "INSERT INTO okokphone_chat_messages (app, id, chat_id, author, text, media_type, media_src, audio, gps, timestamp) VALUES (?,?,?,?,?,?,?,?,?,?)"
  L8_2.values = L6_2
  L9_2 = {}
  L9_2.query = "UPDATE okokphone_chats SET last_message = ? WHERE id = ?"
  L10_2 = {}
  L11_2 = json
  L11_2 = L11_2.encode
  L12_2 = A3_2
  L11_2 = L11_2(L12_2)
  L12_2 = A2_2
  L10_2[1] = L11_2
  L10_2[2] = L12_2
  L9_2.values = L10_2
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L8_2 = MySQL
  L8_2 = L8_2.transaction
  L8_2 = L8_2.await
  L9_2 = L7_2
  L8_2 = L8_2(L9_2)
  function L9_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3
    L3_3 = A2_2
    L2_3 = L2_1
    L2_3 = L2_3[L3_3]
    L2_3 = L2_3[A1_3]
    if not L2_3 then
      L2_3 = Phones
      L3_3 = L2_3
      L2_3 = L2_3.pushNotify
      L4_3 = A1_3
      L5_3 = {}
      L5_3.app = "messages"
      L5_3.title = A0_3
      L6_3 = A3_2.text
      L5_3.message = L6_3
      L2_3(L3_3, L4_3, L5_3)
    else
      L2_3 = triggerClientEvent
      L3_3 = "messages:receiveMessage"
      L5_3 = A2_2
      L4_3 = L2_1
      L4_3 = L4_3[L5_3]
      L4_3 = L4_3[A1_3]
      L5_3 = {}
      L6_3 = A2_2
      L5_3.chatId = L6_3
      L6_3 = A3_2
      L5_3.message = L6_3
      L2_3(L3_3, L4_3, L5_3)
    end
  end
  if L8_2 then
    L10_2 = getTimeMs
    L10_2 = L10_2()
    A3_2.timestamp = L10_2
    L10_2 = ipairs
    L11_2 = L5_2
    L10_2, L11_2, L12_2, L13_2 = L10_2(L11_2)
    for L14_2, L15_2 in L10_2, L11_2, L12_2, L13_2 do
      L16_2 = L15_2.phone_number
      if L16_2 ~= L4_2 then
        L16_2 = #L5_2
        if L16_2 > 2 then
          L16_2 = L9_2
          L17_2 = L4_2
          L18_2 = L15_2.phone_number
          L16_2(L17_2, L18_2)
        end
        L16_2 = MySQL
        L16_2 = L16_2.prepare
        L17_2 = "SELECT id FROM okokphone_blocklist WHERE blocker_number = ? AND blocked_number = ? LIMIT 1"
        L18_2 = {}
        L19_2 = L15_2.phone_number
        L20_2 = L4_2
        L18_2[1] = L19_2
        L18_2[2] = L20_2
        function L19_2(A0_3)
          local L1_3, L2_3, L3_3
          if A0_3 then
            return
          end
          L1_3 = L9_2
          L2_3 = L4_2
          L3_3 = L15_2.phone_number
          L1_3(L2_3, L3_3)
        end
        L16_2(L17_2, L18_2, L19_2)
      end
    end
  end
end
function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2
  L4_2 = Phones
  L5_2 = L4_2
  L4_2 = L4_2.getEquippedImei
  L6_2 = A0_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = Phones
  L6_2 = L5_2
  L5_2 = L5_2.getPhoneNumber
  L7_2 = A0_2
  L5_2 = L5_2(L6_2, L7_2)
  if not L4_2 or not L5_2 then
    return
  end
  L6_2 = #A3_2
  L6_2 = L6_2 + 1
  A3_2[L6_2] = L5_2
  L6_2 = genUUID
  L6_2 = L6_2()
  A2_2.id = L6_2
  A2_2.author = L5_2
  L6_2 = {}
  L6_2.app = "messages"
  L7_2 = genUUID
  L7_2 = L7_2()
  L6_2.id = L7_2
  L6_2.author = L5_2
  L6_2.participants = A3_2
  L6_2.last_message = A2_2
  L7_2 = genTimestamp
  L7_2 = L7_2()
  L6_2.timestamp = L7_2
  L7_2 = {}
  L8_2 = A1_2
  L9_2 = A2_2.id
  L10_2 = L6_2.id
  L11_2 = L5_2
  L12_2 = A2_2.text
  L13_2 = A2_2.media_type
  L14_2 = A2_2.media_src
  L15_2 = A2_2.audio
  L16_2 = A2_2.gps
  if L16_2 then
    L16_2 = json
    L16_2 = L16_2.encode
    L17_2 = A2_2.gps
    L16_2 = L16_2(L17_2)
    if L16_2 then
      goto lbl_54
    end
  end
  L16_2 = nil
  ::lbl_54::
  L17_2 = L6_2.timestamp
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L7_2[3] = L10_2
  L7_2[4] = L11_2
  L7_2[5] = L12_2
  L7_2[6] = L13_2
  L7_2[7] = L14_2
  L7_2[8] = L15_2
  L7_2[9] = L16_2
  L7_2[10] = L17_2
  L8_2 = {}
  L8_2.query = "INSERT INTO okokphone_chats (app,id,author,last_message,timestamp) VALUES (?,?,?,?,?)"
  L9_2 = {}
  L10_2 = A1_2
  L11_2 = L6_2.id
  L12_2 = L6_2.author
  L13_2 = json
  L13_2 = L13_2.encode
  L14_2 = L6_2.last_message
  L13_2 = L13_2(L14_2)
  L14_2 = L6_2.timestamp
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  L9_2[3] = L12_2
  L9_2[4] = L13_2
  L9_2[5] = L14_2
  L8_2.values = L9_2
  L9_2 = {}
  L9_2.query = "INSERT INTO okokphone_chat_messages (app, id, chat_id, author, text, media_type, media_src, audio, gps, timestamp) VALUES (?,?,?,?,?,?,?,?,?,?)"
  L9_2.values = L7_2
  L10_2 = {}
  L10_2.query = "INSERT INTO okokphone_chat_participants (chat_id, phone_number) VALUES %s"
  L11_2 = {}
  L10_2.values = L11_2
  L11_2 = {}
  L12_2 = ipairs
  L13_2 = A3_2
  L12_2, L13_2, L14_2, L15_2 = L12_2(L13_2)
  for L16_2, L17_2 in L12_2, L13_2, L14_2, L15_2 do
    L18_2 = #L11_2
    L18_2 = L18_2 + 1
    L11_2[L18_2] = "(?,?)"
    L18_2 = L10_2.values
    L19_2 = L10_2.values
    L19_2 = #L19_2
    L19_2 = L19_2 + 1
    L20_2 = L6_2.id
    L18_2[L19_2] = L20_2
    L18_2 = L10_2.values
    L19_2 = L10_2.values
    L19_2 = #L19_2
    L19_2 = L19_2 + 1
    L18_2[L19_2] = L17_2
  end
  L12_2 = string
  L12_2 = L12_2.format
  L13_2 = L10_2.query
  L14_2 = table
  L14_2 = L14_2.concat
  L15_2 = L11_2
  L16_2 = ","
  L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2 = L14_2(L15_2, L16_2)
  L12_2 = L12_2(L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2)
  L10_2.query = L12_2
  L12_2 = MySQL
  L12_2 = L12_2.transaction
  L12_2 = L12_2.await
  L13_2 = {}
  L14_2 = L8_2
  L15_2 = L9_2
  L16_2 = L10_2
  L13_2[1] = L14_2
  L13_2[2] = L15_2
  L13_2[3] = L16_2
  L12_2 = L12_2(L13_2)
  if not L12_2 then
    return
  end
  L13_2 = getTimeMs
  L13_2 = L13_2()
  A2_2.timestamp = L13_2
  L13_2 = ipairs
  L14_2 = A3_2
  L13_2, L14_2, L15_2, L16_2 = L13_2(L14_2)
  for L17_2, L18_2 in L13_2, L14_2, L15_2, L16_2 do
    if L18_2 ~= L5_2 then
      L19_2 = Phones
      L20_2 = L19_2
      L19_2 = L19_2.getSourceByPhoneNumber
      L21_2 = L18_2
      L19_2 = L19_2(L20_2, L21_2)
      if L19_2 then
        L20_2 = Phones
        L21_2 = L20_2
        L20_2 = L20_2.pushNotify
        L22_2 = L18_2
        L23_2 = {}
        L23_2.app = "messages"
        L23_2.title = L5_2
        L24_2 = A2_2.text
        L23_2.message = L24_2
        L20_2(L21_2, L22_2, L23_2)
      end
    end
  end
  return L6_2
end
L5_1 = RegisterNetEventOK
L6_1 = "setCurrentChat"
function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = tonumber
  L2_2 = source
  L1_2 = L1_2(L2_2)
  L2_2 = Phones
  L3_2 = L2_2
  L2_2 = L2_2.getPhoneNumber
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    return
  end
  if not A0_2 then
    L3_2 = pairs
    L4_2 = L2_1
    L3_2, L4_2, L5_2, L6_2 = L3_2(L4_2)
    for L7_2, L8_2 in L3_2, L4_2, L5_2, L6_2 do
      L9_2 = L8_2[L2_2]
      if L9_2 == L1_2 then
        L8_2[L2_2] = nil
        return
      end
    end
  else
    L3_2 = L2_1
    L3_2 = L3_2[A0_2]
    L3_2[L2_2] = L1_2
  end
end
L5_1(L6_1, L7_1)
L5_1 = RegisterServerCallback
L6_1 = "messages:getChats"
function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = Phones
  L2_2 = L2_2.equipped
  L3_2 = tostring
  L4_2 = A0_2
  L3_2 = L3_2(L4_2)
  L2_2 = L2_2[L3_2]
  if L2_2 then
    L2_2 = L2_2.phoneNumber
  end
  if not L2_2 then
    return
  end
  L3_2 = L1_1
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  L4_2 = {}
  L5_2 = ipairs
  L6_2 = L3_2
  L5_2, L6_2, L7_2, L8_2 = L5_2(L6_2)
  for L9_2, L10_2 in L5_2, L6_2, L7_2, L8_2 do
    L11_2 = json
    L11_2 = L11_2.decode
    L12_2 = L10_2.participants
    L11_2 = L11_2(L12_2)
    L10_2.participants = L11_2
    L11_2 = json
    L11_2 = L11_2.decode
    L12_2 = L10_2.messages
    L11_2 = L11_2(L12_2)
    L10_2.messages = L11_2
    L11_2 = json
    L11_2 = L11_2.decode
    L12_2 = L10_2.last_message
    L11_2 = L11_2(L12_2)
    L10_2.last_message = L11_2
    L11_2 = #L4_2
    L11_2 = L11_2 + 1
    L4_2[L11_2] = L10_2
  end
  return L4_2
end
L5_1(L6_1, L7_1)
L5_1 = RegisterServerCallback
L6_1 = "messages:getChatMessages"
function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = MySQL
  L2_2 = L2_2.query
  L2_2 = L2_2.await
  L3_2 = "SELECT * FROM okokphone_chat_messages WHERE chat_id = ? ORDER BY timestamp ASC"
  L4_2 = {}
  L5_2 = A1_2
  L4_2[1] = L5_2
  L2_2 = L2_2(L3_2, L4_2)
  return L2_2
end
L5_1(L6_1, L7_1)
L5_1 = RegisterServerCallback
L6_1 = "messages:createChat"
function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L4_1
  L3_2 = A0_2
  L4_2 = "messages"
  L5_2 = A1_2.message
  L6_2 = A1_2.participants
  return L2_2(L3_2, L4_2, L5_2, L6_2)
end
L5_1(L6_1, L7_1)
L5_1 = RegisterServerCallback
L6_1 = "messages:sendMessage"
function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L3_1
  L3_2 = A0_2
  L4_2 = "messages"
  L5_2 = A1_2.chatId
  L6_2 = A1_2.message
  L2_2(L3_2, L4_2, L5_2, L6_2)
end
L5_1(L6_1, L7_1)
L5_1 = RegisterServerCallback
L6_1 = "messages:deleteChat"
function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = Phones
  L3_2 = L2_2
  L2_2 = L2_2.getPhoneNumber
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    return
  end
  L3_2 = MySQL
  L3_2 = L3_2.prepare
  L3_2 = L3_2.await
  L4_2 = "UPDATE okokphone_chat_participants SET active = 0 WHERE chat_id = ? AND phone_number = ?"
  L5_2 = {}
  L6_2 = A1_2
  L7_2 = L2_2
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L3_2(L4_2, L5_2)
  L3_2 = true
  return L3_2
end
L5_1(L6_1, L7_1)
L5_1 = exports
L6_1 = "sendMessage"
function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L1_2 = Phones
  L2_2 = L1_2
  L1_2 = L1_2.getImeiFromPhoneNumber
  L3_2 = A0_2.receiver
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_2 or L2_2
  if L1_2 then
    L2_2 = Phones
    L3_2 = L2_2
    L2_2 = L2_2.getPhoneData
    L4_2 = L1_2
    L2_2 = L2_2(L3_2, L4_2)
  end
  if not L2_2 then
    return
  end
  L3_2 = A0_2.chatId
  if L3_2 then
    L3_2 = MySQL
    L3_2 = L3_2.prepare
    L3_2 = L3_2.await
    L4_2 = "SELECT participants FROM okokphone_chats WHERE id = ? LIMIT 1"
    L5_2 = {}
    L6_2 = A0_2.chatId
    L5_2[1] = L6_2
    L3_2 = L3_2(L4_2, L5_2)
    if not L3_2 then
      return
    end
  else
    L3_2 = genUUID
    L3_2 = L3_2()
    A0_2.chatId = L3_2
    L3_2 = MySQL
    L3_2 = L3_2.transaction
    L3_2 = L3_2.await
    L4_2 = {}
    L5_2 = {}
    L5_2.query = "INSERT INTO okokphone_chats (app, id, author, last_message, timestamp) VALUES (?,?,?,?, NOW())"
    L6_2 = {}
    L7_2 = "messages"
    L8_2 = A0_2.chatId
    L9_2 = A0_2.sender
    L10_2 = json
    L10_2 = L10_2.encode
    L11_2 = {}
    L12_2 = A0_2.message
    L11_2.text = L12_2
    L12_2 = A0_2.media
    if L12_2 then
      L12_2 = A0_2.media
      L12_2 = L12_2.type
    end
    L11_2.media_type = L12_2
    L12_2 = A0_2.media
    if L12_2 then
      L12_2 = A0_2.media
      L12_2 = L12_2.src
    end
    L11_2.media_src = L12_2
    L12_2 = A0_2.audio
    L11_2.audio = L12_2
    L12_2 = A0_2.gps
    L11_2.gps = L12_2
    L12_2 = genTimestamp
    L12_2 = L12_2()
    L11_2.timestamp = L12_2
    L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2 = L10_2(L11_2)
    L6_2[1] = L7_2
    L6_2[2] = L8_2
    L6_2[3] = L9_2
    L6_2[4] = L10_2
    L6_2[5] = L11_2
    L6_2[6] = L12_2
    L6_2[7] = L13_2
    L6_2[8] = L14_2
    L6_2[9] = L15_2
    L6_2[10] = L16_2
    L6_2[11] = L17_2
    L5_2.values = L6_2
    L6_2 = {}
    L6_2.query = "INSERT INTO okokphone_chat_participants (chat_id, phone_number) VALUES (?,?), (?,?)"
    L7_2 = {}
    L8_2 = A0_2.chatId
    L9_2 = A0_2.sender
    L10_2 = A0_2.chatId
    L11_2 = A0_2.receiver
    L7_2[1] = L8_2
    L7_2[2] = L9_2
    L7_2[3] = L10_2
    L7_2[4] = L11_2
    L6_2.values = L7_2
    L4_2[1] = L5_2
    L4_2[2] = L6_2
    L3_2 = L3_2(L4_2)
    if not L3_2 then
      return
    end
  end
  L3_2 = genUUID
  L3_2 = L3_2()
  L4_2 = MySQL
  L4_2 = L4_2.transaction
  L5_2 = {}
  L6_2 = {}
  L6_2.query = "INSERT INTO okokphone_chat_messages (app, id, chat_id, author, text, media_type, media_src, audio, gps, timestamp) VALUES (?,?,?,?,?,?,?,?,?,?)"
  L7_2 = {}
  L8_2 = "messages"
  L9_2 = L3_2
  L10_2 = A0_2.chatId
  L11_2 = A0_2.sender
  L12_2 = A0_2.message
  L13_2 = A0_2.media
  if L13_2 then
    L13_2 = A0_2.media
    L13_2 = L13_2.type
  end
  L14_2 = A0_2.media
  if L14_2 then
    L14_2 = A0_2.media
    L14_2 = L14_2.src
  end
  L15_2 = A0_2.audio
  L16_2 = A0_2.gps
  if L16_2 then
    L16_2 = json
    L16_2 = L16_2.encode
    L17_2 = A0_2.gps
    L16_2 = L16_2(L17_2)
    if L16_2 then
      goto lbl_127
    end
  end
  L16_2 = nil
  ::lbl_127::
  L17_2 = genTimestamp
  L17_2 = L17_2()
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L7_2[3] = L10_2
  L7_2[4] = L11_2
  L7_2[5] = L12_2
  L7_2[6] = L13_2
  L7_2[7] = L14_2
  L7_2[8] = L15_2
  L7_2[9] = L16_2
  L7_2[10] = L17_2
  L6_2.values = L7_2
  L7_2 = {}
  L7_2.query = "UPDATE okokphone_chats SET last_message = ? WHERE id = ?"
  L8_2 = {}
  L9_2 = json
  L9_2 = L9_2.encode
  L10_2 = {}
  L11_2 = A0_2.message
  L10_2.text = L11_2
  L11_2 = A0_2.sender
  L10_2.author = L11_2
  L11_2 = A0_2.media
  if L11_2 then
    L11_2 = A0_2.media
    L11_2 = L11_2.type
  end
  L10_2.media_type = L11_2
  L11_2 = A0_2.media
  if L11_2 then
    L11_2 = A0_2.media
    L11_2 = L11_2.src
  end
  L10_2.media_src = L11_2
  L11_2 = A0_2.audio
  L10_2.audio = L11_2
  L11_2 = A0_2.gps
  L10_2.gps = L11_2
  L11_2 = genTimestamp
  L11_2 = L11_2()
  L10_2.timestamp = L11_2
  L9_2 = L9_2(L10_2)
  L10_2 = A0_2.chatId
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L7_2.values = L8_2
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L4_2 = L4_2(L5_2)
  L5_2 = Phones
  L6_2 = L5_2
  L5_2 = L5_2.pushNotify
  L7_2 = A0_2.receiver
  L8_2 = {}
  L8_2.app = "messages"
  L9_2 = A0_2.sender
  L8_2.title = L9_2
  L9_2 = A0_2.message
  L8_2.message = L9_2
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = L4_2 or L5_2
  if L4_2 then
    L5_2 = {}
    L6_2 = A0_2.chatId
    L5_2.chatId = L6_2
    L5_2.messageId = L3_2
  end
  return L5_2
end
L5_1(L6_1, L7_1)
L5_1 = MySQL
L5_1 = L5_1.ready
function L6_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L0_2 = GetResourceKvpString
  L1_2 = "okokphone_chats_migrated"
  L0_2 = L0_2(L1_2)
  if "true" == L0_2 then
    return
  end
  L0_2 = xpcall
  function L1_2()
    local L0_3, L1_3
    L0_3 = MySQL
    L0_3 = L0_3.query
    L0_3 = L0_3.await
    L1_3 = "SELECT id, participants FROM okokphone_chats"
    return L0_3(L1_3)
  end
  L2_2 = noop
  L0_2, L1_2 = L0_2(L1_2, L2_2)
  if L0_2 then
    L2_2 = #L1_2
    if 0 ~= L2_2 then
      goto lbl_21
    end
  end
  L2_2 = SetResourceKvp
  L3_2 = "okokphone_chats_migrated"
  L4_2 = "true"
  L2_2(L3_2, L4_2)
  do return end
  ::lbl_21::
  L2_2 = "INSERT IGNORE INTO okokphone_chat_participants (chat_id, phone_number) VALUES %s"
  L3_2 = {}
  L4_2 = {}
  L5_2 = 1
  L6_2 = #L1_2
  L7_2 = 1
  for L8_2 = L5_2, L6_2, L7_2 do
    L9_2 = L1_2[L8_2]
    L10_2 = json
    L10_2 = L10_2.decode
    L11_2 = L1_2[L8_2]
    L11_2 = L11_2.participants
    L10_2 = L10_2(L11_2)
    L9_2.participants = L10_2
    L9_2 = 1
    L10_2 = L1_2[L8_2]
    L10_2 = L10_2.participants
    L10_2 = #L10_2
    L11_2 = 1
    for L12_2 = L9_2, L10_2, L11_2 do
      L13_2 = #L3_2
      L13_2 = L13_2 + 1
      L3_2[L13_2] = "(?,?)"
      L13_2 = #L4_2
      L13_2 = L13_2 + 1
      L14_2 = L1_2[L8_2]
      L14_2 = L14_2.id
      L4_2[L13_2] = L14_2
      L13_2 = #L4_2
      L13_2 = L13_2 + 1
      L14_2 = L1_2[L8_2]
      L14_2 = L14_2.participants
      L14_2 = L14_2[L12_2]
      L4_2[L13_2] = L14_2
    end
  end
  L5_2 = MySQL
  L5_2 = L5_2.transaction
  L5_2 = L5_2.await
  L6_2 = {}
  L7_2 = {}
  L9_2 = L2_2
  L8_2 = L2_2.format
  L10_2 = table
  L10_2 = L10_2.concat
  L11_2 = L3_2
  L12_2 = ","
  L10_2, L11_2, L12_2, L13_2, L14_2 = L10_2(L11_2, L12_2)
  L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
  L7_2.query = L8_2
  L7_2.values = L4_2
  L8_2 = {}
  L8_2.query = "ALTER TABLE okokphone_chats DROP COLUMN IF EXISTS participants"
  L9_2 = {}
  L9_2.query = "ALTER TABLE okokphone_phones DROP COLUMN IF EXISTS chats"
  L10_2 = {}
  L10_2.query = "ALTER TABLE okokphone_backups DROP COLUMN IF EXISTS chats"
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L6_2[3] = L9_2
  L6_2[4] = L10_2
  L5_2 = L5_2(L6_2)
  if L5_2 then
    L6_2 = print
    L7_2 = "Migrated chat participants"
    L6_2(L7_2)
    L6_2 = SetResourceKvp
    L7_2 = "okokphone_chats_migrated"
    L8_2 = "true"
    L6_2(L7_2, L8_2)
  end
end
L5_1(L6_1)
L5_1 = AddEventHandler
L6_1 = "playerDropped"
function L7_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L0_2 = tonumber
  L1_2 = source
  L0_2 = L0_2(L1_2)
  L1_2 = pairs
  L2_2 = L2_1
  L1_2, L2_2, L3_2, L4_2 = L1_2(L2_2)
  for L5_2, L6_2 in L1_2, L2_2, L3_2, L4_2 do
    L7_2 = pairs
    L8_2 = L6_2
    L7_2, L8_2, L9_2, L10_2 = L7_2(L8_2)
    for L11_2, L12_2 in L7_2, L8_2, L9_2, L10_2 do
      if L12_2 == L0_2 then
        L13_2 = L2_1
        L13_2 = L13_2[L5_2]
        L13_2[L11_2] = nil
      end
    end
  end
end
L5_1(L6_1, L7_1)
L5_1 = MySQL
L5_1 = L5_1.ready
function L6_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L0_2 = MySQL
  L0_2 = L0_2.prepare
  L0_2 = L0_2.await
  L1_2 = "SELECT VERSION()"
  L0_2 = L0_2(L1_2)
  if not L0_2 then
    return
  end
  L2_2 = L0_2
  L1_2 = L0_2.match
  L3_2 = "MariaDB"
  L1_2 = L1_2(L2_2, L3_2)
  if L1_2 then
    L2_2 = L0_2
    L1_2 = L0_2.match
    L3_2 = "%d+%.%d+%.%d+"
    L1_2 = L1_2(L2_2, L3_2)
  end
  if "11.5.2" == L1_2 or "11.4.2" == L1_2 then
    L2_2 = true
    L0_1 = L2_2
  end
  L2_2 = "10.5.0"
  L3_2 = {}
  L4_2 = string
  L4_2 = L4_2.strsplit
  L5_2 = "."
  L6_2 = L1_2
  L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2 = L4_2(L5_2, L6_2)
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L3_2[3] = L6_2
  L3_2[4] = L7_2
  L3_2[5] = L8_2
  L3_2[6] = L9_2
  L3_2[7] = L10_2
  L3_2[8] = L11_2
  L3_2[9] = L12_2
  L3_2[10] = L13_2
  L3_2[11] = L14_2
  L3_2[12] = L15_2
  L4_2 = {}
  L5_2 = string
  L5_2 = L5_2.strsplit
  L6_2 = "."
  L7_2 = L2_2
  L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2 = L5_2(L6_2, L7_2)
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L4_2[3] = L7_2
  L4_2[4] = L8_2
  L4_2[5] = L9_2
  L4_2[6] = L10_2
  L4_2[7] = L11_2
  L4_2[8] = L12_2
  L4_2[9] = L13_2
  L4_2[10] = L14_2
  L4_2[11] = L15_2
  L5_2 = 1
  L6_2 = #L3_2
  L7_2 = 1
  for L8_2 = L5_2, L6_2, L7_2 do
    L9_2 = tonumber
    L10_2 = L3_2[L8_2]
    L9_2 = L9_2(L10_2)
    L10_2 = tonumber
    L11_2 = L4_2[L8_2]
    L10_2 = L10_2(L11_2)
    if L9_2 ~= L10_2 then
      if L9_2 < L10_2 then
        L11_2 = print
        L12_2 = "^1WARNING: MariaDB version %s is outdated. Recommended version is %s^0"
        L13_2 = L12_2
        L12_2 = L12_2.format
        L14_2 = L1_2
        L15_2 = L2_2
        L12_2, L13_2, L14_2, L15_2 = L12_2(L13_2, L14_2, L15_2)
        L11_2(L12_2, L13_2, L14_2, L15_2)
        return
      else
        break
      end
    end
  end
  L5_2 = true
  L0_1 = L5_2
end
L5_1(L6_1)
