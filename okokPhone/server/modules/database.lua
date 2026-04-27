local L0_1, L1_1
L0_1 = {}
function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = MySQL
  L3_2 = L3_2.prepare
  L3_2 = L3_2.await
  L4_2 = "INSERT INTO okokphone_chat_messages (app, id, chat_id, author, text, media, audio, gps, timestamp) VALUES (?,?,?,?,?,?,?,?,?)"
  L5_2 = {}
  L6_2 = A1_2
  L7_2 = A2_2.id
  L8_2 = A2_2.chat_id
  L9_2 = A2_2.author
  L10_2 = A2_2.text
  L11_2 = A2_2.media
  if L11_2 then
    L11_2 = json
    L11_2 = L11_2.encode
    L12_2 = A2_2.media
    L11_2 = L11_2(L12_2)
    if L11_2 then
      goto lbl_22
    end
  end
  L11_2 = nil
  ::lbl_22::
  L12_2 = A2_2.audio
  if not L12_2 then
    L12_2 = nil
  end
  L13_2 = A2_2.gps
  if L13_2 then
    L13_2 = json
    L13_2 = L13_2.encode
    L14_2 = A2_2.gps
    L13_2 = L13_2(L14_2)
    if L13_2 then
      goto lbl_36
    end
  end
  L13_2 = nil
  ::lbl_36::
  L14_2 = A2_2.timestamp
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L5_2[3] = L8_2
  L5_2[4] = L9_2
  L5_2[5] = L10_2
  L5_2[6] = L11_2
  L5_2[7] = L12_2
  L5_2[8] = L13_2
  L5_2[9] = L14_2
  return L3_2(L4_2, L5_2)
end
L0_1.createChatMessage = L1_1
function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = MySQL
  L3_2 = L3_2.prepare
  L3_2 = L3_2.await
  L4_2 = "INSERT INTO okokphone_chats (app, id, author, participants, messages, last_message, timestamp) VALUES (?,?,?,?,?,?,?)"
  L5_2 = {}
  L6_2 = A1_2
  L7_2 = A2_2.id
  L8_2 = A2_2.author
  L9_2 = json
  L9_2 = L9_2.encode
  L10_2 = A2_2.participants
  L9_2 = L9_2(L10_2)
  L10_2 = json
  L10_2 = L10_2.encode
  L11_2 = A2_2.messages
  L10_2 = L10_2(L11_2)
  L11_2 = json
  L11_2 = L11_2.encode
  L12_2 = A2_2.last_message
  L11_2 = L11_2(L12_2)
  L12_2 = A2_2.timestamp
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L5_2[3] = L8_2
  L5_2[4] = L9_2
  L5_2[5] = L10_2
  L5_2[6] = L11_2
  L5_2[7] = L12_2
  return L3_2(L4_2, L5_2)
end
L0_1.createChat = L1_1
return L0_1
