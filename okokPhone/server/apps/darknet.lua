local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = {}
L1_1 = "./images/darknet/user.png"
L2_1 = RegisterServerCallback
L3_1 = "darknet:autoLogin"
function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = Phones
  L2_2 = L1_2
  L1_2 = L1_2.getEquippedImei
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  if L1_2 then
    L2_2 = L0_1
    L2_2 = L2_2[L1_2]
    if L2_2 then
      L2_2 = MySQL
      L2_2 = L2_2.prepare
      L2_2 = L2_2.await
      L3_2 = "SELECT username, avatar, chats FROM okp_darknet_accounts WHERE username = ? LIMIT 1"
      L4_2 = {}
      L5_2 = L0_1
      L5_2 = L5_2[L1_2]
      L4_2[1] = L5_2
      L2_2 = L2_2(L3_2, L4_2)
      if L2_2 then
        L3_2 = {}
        L4_2 = L2_2.username
        L3_2.username = L4_2
        L4_2 = L2_2.avatar
        L3_2.avatar = L4_2
        L4_2 = json
        L4_2 = L4_2.decode
        L5_2 = L2_2.chats
        L4_2 = L4_2(L5_2)
        L3_2.chats = L4_2
        return L3_2
      end
    end
  end
end
L2_1(L3_1, L4_1)
L2_1 = RegisterServerCallback
L3_1 = "darknet:login"
function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A1_2.username
  L3_2 = A1_2.password
  L4_2 = Phones
  L5_2 = L4_2
  L4_2 = L4_2.getEquippedImei
  L6_2 = A0_2
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    L5_2 = false
    return L5_2
  end
  L5_2 = MySQL
  L5_2 = L5_2.prepare
  L5_2 = L5_2.await
  L6_2 = "SELECT username, password, avatar, chats FROM okp_darknet_accounts WHERE username = ? LIMIT 1"
  L7_2 = {}
  L8_2 = L2_2
  L7_2[1] = L8_2
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L6_2 = VerifyPasswordHash
    L7_2 = L3_2
    L8_2 = L5_2.password
    L6_2 = L6_2(L7_2, L8_2)
    if L6_2 then
      L6_2 = L0_1
      L6_2[L4_2] = L2_2
      L6_2 = SetResourceKvp
      L7_2 = "darknet:loggedIn"
      L8_2 = json
      L8_2 = L8_2.encode
      L9_2 = L0_1
      L8_2, L9_2 = L8_2(L9_2)
      L6_2(L7_2, L8_2, L9_2)
      L6_2 = {}
      L7_2 = L5_2.username
      L6_2.username = L7_2
      L7_2 = L5_2.avatar
      L6_2.avatar = L7_2
      L7_2 = json
      L7_2 = L7_2.decode
      L8_2 = L5_2.chats
      L7_2 = L7_2(L8_2)
      L6_2.chats = L7_2
      return L6_2
    end
  end
end
L2_1(L3_1, L4_1)
L2_1 = RegisterServerCallback
L3_1 = "darknet:register"
function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = Phones
  L3_2 = L2_2
  L2_2 = L2_2.getEquippedImei
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = GetPasswordHash
  L4_2 = A1_2.password
  L3_2 = L3_2(L4_2)
  L4_2 = MySQL
  L4_2 = L4_2.prepare
  L4_2 = L4_2.await
  L5_2 = "SELECT username FROM okp_darknet_accounts WHERE username = ? LIMIT 1"
  L6_2 = {}
  L7_2 = A1_2.username
  L6_2[1] = L7_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L5_2 = false
    return L5_2
  end
  L5_2 = MySQL
  L5_2 = L5_2.prepare
  L5_2 = L5_2.await
  L6_2 = "INSERT INTO okp_darknet_accounts (id, username, password, avatar, chats, created_at) VALUES (?, ?,?,?,?,?)"
  L7_2 = {}
  L8_2 = genUUID
  L8_2 = L8_2()
  L9_2 = A1_2.username
  L10_2 = L3_2
  L11_2 = L1_1
  L12_2 = json
  L12_2 = L12_2.encode
  L13_2 = {}
  L12_2 = L12_2(L13_2)
  L13_2 = genTimestamp
  L13_2 = L13_2()
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L7_2[3] = L10_2
  L7_2[4] = L11_2
  L7_2[5] = L12_2
  L7_2[6] = L13_2
  L5_2(L6_2, L7_2)
  L5_2 = L0_1
  L6_2 = A1_2.username
  L5_2[L2_2] = L6_2
  L5_2 = SetResourceKvp
  L6_2 = "darknet:loggedIn"
  L7_2 = json
  L7_2 = L7_2.encode
  L8_2 = L0_1
  L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2 = L7_2(L8_2)
  L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  L5_2 = true
  return L5_2
end
L2_1(L3_1, L4_1)
L2_1 = RegisterServerCallback
L3_1 = "darknet:updatePassword"
function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = Phones
  L3_2 = L2_2
  L2_2 = L2_2.getEquippedImei
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L0_1
  L3_2 = L3_2[L2_2]
  if not L3_2 then
    return
  end
  L4_2 = MySQL
  L4_2 = L4_2.prepare
  L4_2 = L4_2.await
  L5_2 = "SELECT password FROM okp_darknet_accounts WHERE username = ? LIMIT 1"
  L6_2 = {}
  L7_2 = L3_2
  L6_2[1] = L7_2
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    return
  end
  L5_2 = VerifyPasswordHash
  L6_2 = A1_2.old
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  if not L5_2 then
    return
  end
  L5_2 = GetPasswordHash
  L6_2 = A1_2.new
  L5_2 = L5_2(L6_2)
  L6_2 = MySQL
  L6_2 = L6_2.prepare
  L6_2 = L6_2.await
  L7_2 = "UPDATE okp_darknet_accounts SET password = ? WHERE username = ?"
  L8_2 = {}
  L9_2 = L5_2
  L10_2 = L3_2
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = true
  return L7_2
end
L2_1(L3_1, L4_1)
L2_1 = RegisterServerCallback
L3_1 = "darknet:logout"
function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = Phones
  L2_2 = L1_2
  L1_2 = L1_2.getEquippedImei
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  if not L1_2 then
    return
  end
  L2_2 = L0_1
  L2_2 = L2_2[L1_2]
  L3_2 = pairs
  L4_2 = L0_1
  L3_2, L4_2, L5_2, L6_2 = L3_2(L4_2)
  for L7_2, L8_2 in L3_2, L4_2, L5_2, L6_2 do
    if L8_2 == L2_2 then
      L9_2 = L0_1
      L9_2[L7_2] = nil
    end
  end
  L3_2 = SetResourceKvp
  L4_2 = "darknet:loggedIn"
  L5_2 = json
  L5_2 = L5_2.encode
  L6_2 = L0_1
  L5_2, L6_2, L7_2, L8_2, L9_2 = L5_2(L6_2)
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
end
L2_1(L3_1, L4_1)
L2_1 = RegisterServerCallback
L3_1 = "darknet:updateAvatar"
function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = Phones
  L3_2 = L2_2
  L2_2 = L2_2.getEquippedImei
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L0_1
  L3_2 = L3_2[L2_2]
  if not L3_2 then
    return
  end
  L4_2 = MySQL
  L4_2 = L4_2.prepare
  L4_2 = L4_2.await
  L5_2 = "UPDATE okp_darknet_accounts SET avatar = ? WHERE username = ?"
  L6_2 = {}
  L7_2 = A1_2
  L8_2 = L3_2
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L5_2 = {}
    L5_2.success = true
    return L5_2
  end
end
L2_1(L3_1, L4_1)
L2_1 = RegisterServerCallback
L3_1 = "darknet:getUsers"
function L4_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L0_2 = MySQL
  L0_2 = L0_2.query
  L0_2 = L0_2.await
  L1_2 = "SELECT username, avatar FROM okp_darknet_accounts"
  L0_2 = L0_2(L1_2)
  L1_2 = {}
  L2_2 = ipairs
  L3_2 = L0_2
  L2_2, L3_2, L4_2, L5_2 = L2_2(L3_2)
  for L6_2, L7_2 in L2_2, L3_2, L4_2, L5_2 do
    L8_2 = L7_2.username
    L9_2 = L7_2.avatar
    L1_2[L8_2] = L9_2
  end
  return L1_2
end
L2_1(L3_1, L4_1)
L2_1 = RegisterServerCallback
L3_1 = "darknet:getListings"
function L4_1(A0_2)
  local L1_2, L2_2
  L1_2 = MySQL
  L1_2 = L1_2.query
  L1_2 = L1_2.await
  L2_2 = "SELECT * FROM okp_darknet_listings ORDER BY created_at DESC"
  L1_2 = L1_2(L2_2)
  return L1_2
end
L2_1(L3_1, L4_1)
L2_1 = RegisterServerCallback
L3_1 = "darknet:createListing"
function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L2_2 = Phones
  L3_2 = L2_2
  L2_2 = L2_2.getEquippedImei
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L0_1
  L3_2 = L3_2[L2_2]
  if not L3_2 then
    return
  end
  L4_2 = genUUID
  L4_2 = L4_2()
  L5_2 = genTimestamp
  L5_2 = L5_2()
  L6_2 = MySQL
  L6_2 = L6_2.prepare
  L6_2 = L6_2.await
  L7_2 = "INSERT INTO okp_darknet_listings (id, author, title, thumbnail, description, created_at) VALUES (?,?,?,?,?,?)"
  L8_2 = {}
  L9_2 = L4_2
  L10_2 = L3_2
  L11_2 = A1_2.title
  L12_2 = A1_2.thumbnail
  L13_2 = A1_2.description
  L14_2 = L5_2
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L8_2[3] = L11_2
  L8_2[4] = L12_2
  L8_2[5] = L13_2
  L8_2[6] = L14_2
  L6_2 = L6_2(L7_2, L8_2)
  if L6_2 then
    L7_2 = A1_2.description
    L8_2 = discord
    L8_2 = L8_2.settings
    L8_2 = L8_2.darknet
    L8_2 = L8_2.show_discord_id
    if L8_2 then
      L8_2 = GetPlayerIdentifierByType
      L9_2 = tostring
      L10_2 = A0_2
      L9_2 = L9_2(L10_2)
      L10_2 = "discord"
      L8_2 = L8_2(L9_2, L10_2)
      if not L8_2 then
        L8_2 = "DISCORD_ID_NOT_PRESENT"
      end
      L9_2 = A1_2.description
      L10_2 = "\n"
      L11_2 = "%s: <@%s>"
      L12_2 = L11_2
      L11_2 = L11_2.format
      L13_2 = Locales
      L13_2 = L13_2.author
      L15_2 = L8_2
      L14_2 = L8_2.gsub
      L16_2 = "discord:"
      L17_2 = ""
      L14_2, L15_2, L16_2, L17_2 = L14_2(L15_2, L16_2, L17_2)
      L11_2 = L11_2(L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
      L9_2 = L9_2 .. L10_2 .. L11_2
      L7_2 = L9_2
    end
    L8_2 = nil
    L9_2 = discord
    L9_2 = L9_2.settings
    L9_2 = L9_2.darknet
    L9_2 = L9_2.show_license
    if L9_2 then
      L9_2 = GetPlayerIdentifierByType
      L10_2 = tostring
      L11_2 = A0_2
      L10_2 = L10_2(L11_2)
      L11_2 = "license2"
      L9_2 = L9_2(L10_2, L11_2)
      L10_2 = "%s - %s"
      L11_2 = L10_2
      L10_2 = L10_2.format
      L12_2 = L3_2
      L13_2 = L9_2
      L10_2 = L10_2(L11_2, L12_2, L13_2)
      L8_2 = L10_2
    else
      L8_2 = L3_2
    end
    L9_2 = {}
    L9_2.color = 7419530
    L10_2 = Locales
    L10_2 = L10_2.new_listing
    L9_2.title = L10_2
    L9_2.description = L7_2
    L10_2 = {}
    L10_2.name = L8_2
    L11_2 = Logos
    L11_2 = L11_2.DefaultUser
    L10_2.icon_url = L11_2
    L9_2.author = L10_2
    L10_2 = {}
    L11_2 = A1_2.thumbnail
    L10_2.url = L11_2
    L9_2.thumbnail = L10_2
    L10_2 = discord
    L10_2 = L10_2.genTimestamp
    L10_2 = L10_2()
    L9_2.timestamp = L10_2
    L10_2 = discord
    L11_2 = L10_2
    L10_2 = L10_2.sendAppHook
    L12_2 = {}
    L12_2.app = "darknet"
    L12_2.username = "Darknet"
    L13_2 = Logos
    L13_2 = L13_2.Darknet
    L12_2.avatar_url = L13_2
    L12_2.data = L9_2
    L10_2(L11_2, L12_2)
  end
  L7_2 = {}
  L7_2.id = L4_2
  L8_2 = A1_2.title
  L7_2.title = L8_2
  L8_2 = A1_2.thumbnail
  L7_2.thumbnail = L8_2
  L8_2 = A1_2.description
  L7_2.description = L8_2
  L7_2.created_at = L5_2
  return L7_2
end
L2_1(L3_1, L4_1)
L2_1 = RegisterServerCallback
L3_1 = "darknet:removeListing"
function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = Phones
  L3_2 = L2_2
  L2_2 = L2_2.getEquippedImei
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2 or L3_2
  if L2_2 then
    L3_2 = L0_1
    L3_2 = L3_2[L2_2]
  end
  if not L3_2 then
    L4_2 = string
    L4_2 = L4_2.len
    L5_2 = A1_2
    L4_2 = L4_2(L5_2)
    if L4_2 < 1 then
      return
    end
  end
  L4_2 = MySQL
  L4_2 = L4_2.update
  L4_2 = L4_2.await
  L5_2 = "DELETE FROM okp_darknet_listings WHERE id = ? AND author = ?"
  L6_2 = {}
  L7_2 = A1_2
  L8_2 = L3_2
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L4_2 = L4_2(L5_2, L6_2)
  L4_2 = 1 == L4_2
  return L4_2
end
L2_1(L3_1, L4_1)
L2_1 = RegisterServerCallback
L3_1 = "darknet:sendMessage"
function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L2_2 = Phones
  L3_2 = L2_2
  L2_2 = L2_2.getEquippedImei
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L0_1
  L3_2 = L3_2[L2_2]
  if not L3_2 then
    return
  end
  L4_2 = MySQL
  L4_2 = L4_2.prepare
  L4_2 = L4_2.await
  L5_2 = "SELECT author, partner FROM okp_darknet_chats WHERE id = ?"
  L6_2 = {}
  L7_2 = A1_2.chatId
  L6_2[1] = L7_2
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    return
  end
  L5_2 = L4_2.author
  if L5_2 == L3_2 then
    L5_2 = L4_2.partner
    if L5_2 then
      goto lbl_29
    end
  end
  L5_2 = L4_2.author
  ::lbl_29::
  L6_2 = {}
  L7_2 = genUUID
  L7_2 = L7_2()
  L6_2.id = L7_2
  L7_2 = A1_2.chatId
  L6_2.chat_id = L7_2
  L6_2.author = L3_2
  L7_2 = A1_2.message
  L7_2 = L7_2.text
  L6_2.text = L7_2
  L7_2 = A1_2.message
  L7_2 = L7_2.media_type
  L6_2.media_type = L7_2
  L7_2 = A1_2.message
  L7_2 = L7_2.media_src
  L6_2.media_src = L7_2
  L7_2 = A1_2.message
  L7_2 = L7_2.audio
  L6_2.audio = L7_2
  L7_2 = A1_2.message
  L7_2 = L7_2.gps
  L6_2.gps = L7_2
  L7_2 = getTimeMs
  L7_2 = L7_2()
  L6_2.timestamp = L7_2
  L7_2 = MySQL
  L7_2 = L7_2.prepare
  L8_2 = "INSERT INTO okokphone_chat_messages (app, id, chat_id, author, text, media_type, media_src, audio, gps, timestamp) VALUES (?,?,?,?,?,?,?,?,?,?)"
  L9_2 = {}
  L10_2 = "darknet"
  L11_2 = L6_2.id
  L12_2 = A1_2.chatId
  L13_2 = L3_2
  L14_2 = L6_2.text
  L15_2 = L6_2.media_type
  L16_2 = L6_2.media_src
  L17_2 = L6_2.audio
  L18_2 = L6_2.gps
  if L18_2 then
    L18_2 = type
    L19_2 = L6_2.gps
    L18_2 = L18_2(L19_2)
    if "table" == L18_2 then
      L18_2 = json
      L18_2 = L18_2.encode
      L19_2 = L6_2.gps
      L18_2 = L18_2(L19_2)
      if L18_2 then
        goto lbl_86
      end
    end
    L18_2 = L6_2.gps
    if L18_2 then
      goto lbl_86
    end
  end
  L18_2 = nil
  ::lbl_86::
  L19_2 = genTimestamp
  L19_2 = L19_2()
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  L9_2[3] = L12_2
  L9_2[4] = L13_2
  L9_2[5] = L14_2
  L9_2[6] = L15_2
  L9_2[7] = L16_2
  L9_2[8] = L17_2
  L9_2[9] = L18_2
  L9_2[10] = L19_2
  L7_2(L8_2, L9_2)
  L7_2 = pairs
  L8_2 = L0_1
  L7_2, L8_2, L9_2, L10_2 = L7_2(L8_2)
  for L11_2, L12_2 in L7_2, L8_2, L9_2, L10_2 do
    if L12_2 == L5_2 then
      L13_2 = Phones
      L14_2 = L13_2
      L13_2 = L13_2.findPlayerByEquippedImei
      L15_2 = L11_2
      L13_2 = L13_2(L14_2, L15_2)
      if L13_2 then
        L14_2 = triggerClientEvent
        L15_2 = "darknet:receiveMessage"
        L16_2 = L13_2
        L17_2 = {}
        L18_2 = A1_2.chatId
        L17_2.id = L18_2
        L17_2.message = L6_2
        L14_2(L15_2, L16_2, L17_2)
      end
      break
    end
  end
  L7_2 = true
  return L7_2
end
L2_1(L3_1, L4_1)
L2_1 = RegisterServerCallback
L3_1 = "darknet:getChat"
function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = Phones
  L3_2 = L2_2
  L2_2 = L2_2.getEquippedImei
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L0_1
  L3_2 = L3_2[L2_2]
  if not L3_2 then
    return
  end
  L4_2 = MySQL
  L4_2 = L4_2.prepare
  L4_2 = L4_2.await
  L5_2 = "SELECT id FROM okp_darknet_chats WHERE( author = ? AND partner = ?) OR (author = ? AND partner = ?)"
  L6_2 = {}
  L7_2 = L3_2
  L8_2 = A1_2
  L9_2 = A1_2
  L10_2 = L3_2
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L6_2[3] = L9_2
  L6_2[4] = L10_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    return L4_2
  end
  L5_2 = genUUID
  L5_2 = L5_2()
  L6_2 = genTimestamp
  L6_2 = L6_2()
  L7_2 = MySQL
  L7_2 = L7_2.prepare
  L7_2 = L7_2.await
  L8_2 = "INSERT INTO okp_darknet_chats (id, author, partner, created_at) VALUES (?,?,?,?)"
  L9_2 = {}
  L10_2 = L5_2
  L11_2 = L3_2
  L12_2 = A1_2
  L13_2 = L6_2
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  L9_2[3] = L12_2
  L9_2[4] = L13_2
  L7_2(L8_2, L9_2)
  return L5_2
end
L2_1(L3_1, L4_1)
L2_1 = RegisterServerCallback
L3_1 = "darknet:getChats"
function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = Phones
  L2_2 = L1_2
  L1_2 = L1_2.getEquippedImei
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L0_1
  L2_2 = L2_2[L1_2]
  if not L2_2 then
    return
  end
  L3_2 = MySQL
  L3_2 = L3_2.query
  L3_2 = L3_2.await
  L4_2 = "SELECT id, author, partner, created_at FROM okp_darknet_chats WHERE author = ? OR partner = ?"
  L5_2 = {}
  L6_2 = L2_2
  L7_2 = L2_2
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = {}
  L5_2 = ipairs
  L6_2 = L3_2
  L5_2, L6_2, L7_2, L8_2 = L5_2(L6_2)
  for L9_2, L10_2 in L5_2, L6_2, L7_2, L8_2 do
    L11_2 = L10_2.author
    if L11_2 == L2_2 then
      L11_2 = L10_2.partner
      if L11_2 then
        goto lbl_33
      end
    end
    L11_2 = L10_2.author
    ::lbl_33::
    L12_2 = #L4_2
    L12_2 = L12_2 + 1
    L13_2 = {}
    L14_2 = L10_2.id
    L13_2.id = L14_2
    L13_2.username = L11_2
    L14_2 = L10_2.created_at
    L13_2.created_at = L14_2
    L4_2[L12_2] = L13_2
  end
  return L4_2
end
L2_1(L3_1, L4_1)
L2_1 = RegisterServerCallback
L3_1 = "darknet:getChatMessages"
function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  if A1_2 then
    L2_2 = type
    L3_2 = A1_2
    L2_2 = L2_2(L3_2)
    if "string" == L2_2 then
      goto lbl_9
    end
  end
  do return end
  ::lbl_9::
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
L2_1(L3_1, L4_1)
L2_1 = RegisterServerCallback
L3_1 = "darknet:createChat"
function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L2_2 = A1_2.message
  if L2_2 then
    L2_2 = A1_2.username
    if L2_2 then
      goto lbl_8
    end
  end
  do return end
  ::lbl_8::
  L2_2 = Phones
  L3_2 = L2_2
  L2_2 = L2_2.getEquippedImei
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L0_1
  L3_2 = L3_2[L2_2]
  if not L3_2 then
    return
  end
  L4_2 = MySQL
  L4_2 = L4_2.prepare
  L4_2 = L4_2.await
  L5_2 = "SELECT username FROM okp_darknet_accounts WHERE username = ? LIMIT 1"
  L6_2 = {}
  L7_2 = A1_2.username
  L6_2[1] = L7_2
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    L5_2 = notifyDI
    L6_2 = A0_2
    L7_2 = {}
    L7_2.app = "darknet"
    L8_2 = Locales
    L8_2 = L8_2.error
    L7_2.title = L8_2
    L8_2 = Locales
    L8_2 = L8_2.user_not_found
    L7_2.text = L8_2
    L7_2.duration = 5000
    L5_2(L6_2, L7_2)
    return
  end
  L5_2 = MySQL
  L5_2 = L5_2.prepare
  L5_2 = L5_2.await
  L6_2 = "SELECT * FROM okp_darknet_chats WHERE (author = ? AND partner = ?) OR (author = ? AND partner = ?) LIMIT 1"
  L7_2 = {}
  L8_2 = L3_2
  L9_2 = A1_2.username
  L10_2 = A1_2.username
  L11_2 = L3_2
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L7_2[3] = L10_2
  L7_2[4] = L11_2
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L6_2 = {}
    L7_2 = L5_2.id
    L6_2.id = L7_2
    L7_2 = L5_2.author
    if L7_2 == L3_2 then
      L7_2 = L5_2.partner
      if L7_2 then
        goto lbl_67
      end
    end
    L7_2 = L5_2.author
    ::lbl_67::
    L6_2.username = L7_2
    L7_2 = L5_2.created_at
    L6_2.created_at = L7_2
    return L6_2
  end
  L6_2 = genUUID
  L6_2 = L6_2()
  L7_2 = genTimestamp
  L7_2 = L7_2()
  L8_2 = {}
  L9_2 = "darknet"
  L10_2 = genUUID
  L10_2 = L10_2()
  L11_2 = L6_2
  L12_2 = L3_2
  L13_2 = A1_2.message
  L14_2 = nil
  L15_2 = nil
  L16_2 = nil
  L17_2 = nil
  L18_2 = L7_2
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L8_2[3] = L11_2
  L8_2[4] = L12_2
  L8_2[5] = L13_2
  L8_2[6] = L14_2
  L8_2[7] = L15_2
  L8_2[8] = L16_2
  L8_2[9] = L17_2
  L8_2[10] = L18_2
  L9_2 = {}
  L10_2 = {}
  L10_2.query = "INSERT INTO okp_darknet_chats (id, author, partner, created_at) VALUES (?,?,?,?)"
  L11_2 = {}
  L12_2 = L6_2
  L13_2 = L3_2
  L14_2 = A1_2.username
  L15_2 = L7_2
  L11_2[1] = L12_2
  L11_2[2] = L13_2
  L11_2[3] = L14_2
  L11_2[4] = L15_2
  L10_2.values = L11_2
  L11_2 = {}
  L11_2.query = "INSERT INTO okokphone_chat_messages (app, id, chat_id, author, text, media_type, media_src, audio, gps, timestamp) VALUES (?,?,?,?,?,?,?,?,?,?)"
  L11_2.values = L8_2
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  L10_2 = MySQL
  L10_2 = L10_2.transaction
  L10_2 = L10_2.await
  L11_2 = L9_2
  L10_2 = L10_2(L11_2)
  if not L10_2 then
    return
  end
  L11_2 = {}
  L11_2.id = L6_2
  L12_2 = A1_2.username
  L11_2.username = L12_2
  L11_2.created_at = L7_2
  return L11_2
end
L2_1(L3_1, L4_1)
L2_1 = setmetatable
L3_1 = {}
L4_1 = {}
function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = rawset
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = {}
  L6_2 = {}
  L5_2.subscribed = L6_2
  L6_2 = {}
  L5_2.messages = L6_2
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = A0_2[A1_2]
  return L2_2
end
L4_1.__index = L5_1
L2_1 = L2_1(L3_1, L4_1)
L3_1 = RegisterServerCallback
L4_1 = "darknet:getChannels"
function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = Phones
  L2_2 = L1_2
  L1_2 = L1_2.getEquippedImei
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  if not L1_2 then
    return
  end
  L2_2 = GetResourceKvpString
  L3_2 = "darknet:channels:imei:%s"
  L4_2 = L3_2
  L3_2 = L3_2.format
  L5_2 = L1_2
  L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  if L2_2 then
    L3_2 = json
    L3_2 = L3_2.decode
    L4_2 = L2_2
    return L3_2(L4_2)
  else
    L3_2 = {}
    return L3_2
  end
end
L3_1(L4_1, L5_1)
L3_1 = RegisterServerCallback
L4_1 = "darknet:getChannelMessages"
function L5_1(A0_2, A1_2)
  local L2_2
  L2_2 = L2_1
  L2_2 = L2_2[A1_2]
  L2_2 = L2_2.subscribed
  L2_2[A0_2] = true
  L2_2 = L2_1
  L2_2 = L2_2[A1_2]
  L2_2 = L2_2.messages
  return L2_2
end
L3_1(L4_1, L5_1)
L3_1 = RegisterNetEventOK
L4_1 = "darknet:updateChannels"
function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = type
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  L1_2 = not L1_2
  if "table" == L1_2 then
    return
  end
  L1_2 = tonumber
  L2_2 = source
  L1_2 = L1_2(L2_2)
  L2_2 = Phones
  L3_2 = L2_2
  L2_2 = L2_2.getEquippedImei
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    return
  end
  L3_2 = SetResourceKvp
  L4_2 = "darknet:channels:imei:%s"
  L5_2 = L4_2
  L4_2 = L4_2.format
  L6_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = json
  L5_2 = L5_2.encode
  L6_2 = A0_2
  L5_2, L6_2 = L5_2(L6_2)
  L3_2(L4_2, L5_2, L6_2)
end
L3_1(L4_1, L5_1)
L3_1 = RegisterNetEventOK
L4_1 = "darknet:sendChannelMessage"
function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = tonumber
  L2_2 = source
  L1_2 = L1_2(L2_2)
  L2_2 = Phones
  L3_2 = L2_2
  L2_2 = L2_2.getEquippedImei
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L0_1
  L2_2 = L3_2[L2_2]
  if not L2_2 then
    return
  end
  L3_2 = A0_2.message
  L4_2 = genUUID
  L4_2 = L4_2()
  L3_2.id = L4_2
  L3_2 = table
  L3_2 = L3_2.insert
  L5_2 = A0_2.channelId
  L4_2 = L2_1
  L4_2 = L4_2[L5_2]
  L4_2 = L4_2.messages
  L5_2 = A0_2.message
  L3_2(L4_2, L5_2)
  L3_2 = pairs
  L5_2 = A0_2.channelId
  L4_2 = L2_1
  L4_2 = L4_2[L5_2]
  L4_2 = L4_2.subscribed
  L3_2, L4_2, L5_2, L6_2 = L3_2(L4_2)
  for L7_2 in L3_2, L4_2, L5_2, L6_2 do
    if L7_2 ~= L1_2 then
      L8_2 = triggerClientEvent
      L9_2 = "darknet:receiveChannelMessage"
      L10_2 = L7_2
      L11_2 = {}
      L12_2 = A0_2.channelId
      L11_2.channelId = L12_2
      L12_2 = A0_2.message
      L11_2.message = L12_2
      L8_2(L9_2, L10_2, L11_2)
    end
  end
end
L3_1(L4_1, L5_1)
L3_1 = RegisterNetEventOK
L4_1 = "darknet:leaveChannel"
function L5_1(A0_2)
  local L1_2, L2_2
  L1_2 = tonumber
  L2_2 = source
  L1_2 = L1_2(L2_2)
  L2_2 = L2_1
  L2_2 = L2_2[A0_2]
  L2_2 = L2_2.subscribed
  L2_2[L1_2] = nil
end
L3_1(L4_1, L5_1)
L3_1 = CreateThread
function L4_1()
  local L0_2, L1_2, L2_2
  L0_2 = GetResourceKvpString
  L1_2 = "darknet:loggedIn"
  L0_2 = L0_2(L1_2)
  if L0_2 then
    L1_2 = json
    L1_2 = L1_2.decode
    L2_2 = L0_2
    L1_2 = L1_2(L2_2)
    L0_1 = L1_2
  end
end
L3_1(L4_1)
