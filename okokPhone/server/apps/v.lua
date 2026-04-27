local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1
L0_1 = "./images/v/default_avatar.png"
function L1_1(A0_2)
  local L1_2
  L1_2 = L0_1
  if A0_2 == L1_2 then
    L1_2 = Logos
    L1_2 = L1_2.DefaultUser
    if L1_2 then
      goto lbl_9
    end
  end
  L1_2 = A0_2
  ::lbl_9::
  return L1_2
end
L2_1 = setmetatable
L3_1 = {}
L4_1 = {}
function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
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
L3_1 = 60
L4_1 = {}
function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.username
  L3_2 = ":"
  L4_2 = A1_2.username
  L2_2 = L2_2 .. L3_2 .. L4_2
  L3_2 = os
  L3_2 = L3_2.time
  L3_2 = L3_2()
  L4_2 = L4_1
  L4_2 = L4_2[L2_2]
  if L4_2 then
    L4_2 = L4_1
    L4_2 = L4_2[L2_2]
    if L3_2 < L4_2 then
      L4_2 = true
      return L4_2
    end
  end
  L4_2 = L4_1
  L5_2 = L3_1
  L5_2 = L3_2 + L5_2
  L4_2[L2_2] = L5_2
  L4_2 = false
  return L4_2
end
L6_1 = {}
L7_1 = {}
L6_1.users = L7_1
function L7_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2.users
  L2_2 = L2_2[A1_2]
  if L2_2 then
    L2_2 = A0_2.users
    L2_2 = L2_2[A1_2]
    L2_2 = L2_2.src
    return L2_2
  end
end
L6_1.getSourceFromUsername = L7_1
function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2.users
  L3_2 = L3_2[A1_2]
  if not L3_2 then
    return
  end
  L3_2 = A0_2.users
  L3_2 = L3_2[A1_2]
  L4_2 = Phones
  L5_2 = L4_2
  L4_2 = L4_2.pushNotifyViaImei
  L6_2 = L3_2.imei
  L7_2 = {}
  L7_2.app = "v"
  L8_2 = A2_2.title
  L7_2.title = L8_2
  L8_2 = A2_2.message
  L7_2.message = L8_2
  L7_2.type = "normal"
  L4_2(L5_2, L6_2, L7_2)
end
L6_1.notifyAccount = L7_1
function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L4_2 = MySQL
  L4_2 = L4_2.prepare
  L4_2 = L4_2.await
  L5_2 = "SELECT followers FROM okp_v_accounts WHERE username = ? LIMIT 1"
  L6_2 = {}
  L7_2 = A1_2
  L6_2[1] = L7_2
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    return
  end
  L5_2 = json
  L5_2 = L5_2.decode
  L6_2 = L4_2
  L5_2 = L5_2(L6_2)
  L4_2 = L5_2
  L5_2 = Ok
  L5_2 = L5_2.array
  L5_2 = L5_2.merge
  L6_2 = L4_2
  L7_2 = A3_2 or L7_2
  if not A3_2 then
    L7_2 = {}
  end
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = {}
  L7_2 = ipairs
  L8_2 = L5_2
  L7_2, L8_2, L9_2, L10_2 = L7_2(L8_2)
  for L11_2, L12_2 in L7_2, L8_2, L9_2, L10_2 do
    L13_2 = L6_2[L12_2]
    if not L13_2 then
      L14_2 = A0_2
      L13_2 = A0_2.notifyAccount
      L15_2 = L12_2
      L16_2 = A2_2
      L13_2(L14_2, L15_2, L16_2)
      L6_2[L12_2] = true
    end
  end
end
L6_1.notifyFollowers = L7_1
function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = MySQL
  L2_2 = L2_2.prepare
  L2_2 = L2_2.await
  L3_2 = "SELECT followers FROM okp_v_accounts WHERE username = ? LIMIT 1"
  L4_2 = {}
  L5_2 = A1_2
  L4_2[1] = L5_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = json
    L3_2 = L3_2.decode
    L4_2 = L2_2
    return L3_2(L4_2)
  end
  L3_2 = {}
  return L3_2
end
L6_1.getFollowers = L7_1
L7_1 = {}
L8_1 = {}
L9_1 = setmetatable
L10_1 = {}
L11_1 = {}
function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = rawset
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = {}
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = A0_2[A1_2]
  return L2_2
end
L11_1.__index = L12_1
L9_1 = L9_1(L10_1, L11_1)
L10_1 = RegisterNetEventOK
L11_1 = "v:openChat"
function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = tonumber
  L2_2 = source
  L1_2 = L1_2(L2_2)
  L2_2 = Phones
  L3_2 = L2_2
  L2_2 = L2_2.getEquippedImei
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2 or L3_2
  if L2_2 then
    L3_2 = L8_1
    L3_2 = L3_2[L2_2]
  end
  if not L3_2 then
    return
  end
  L4_2 = L9_1
  L4_2 = L4_2[A0_2]
  L5_2 = tonumber
  L6_2 = L1_2
  L5_2 = L5_2(L6_2)
  L4_2[L3_2] = L5_2
end
L10_1(L11_1, L12_1)
L10_1 = RegisterNetEventOK
L11_1 = "v:closeChat"
function L12_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L0_2 = tonumber
  L1_2 = source
  L0_2 = L0_2(L1_2)
  L1_2 = pairs
  L2_2 = L9_1
  L1_2, L2_2, L3_2, L4_2 = L1_2(L2_2)
  for L5_2, L6_2 in L1_2, L2_2, L3_2, L4_2 do
    L7_2 = pairs
    L8_2 = L6_2
    L7_2, L8_2, L9_2, L10_2 = L7_2(L8_2)
    for L11_2, L12_2 in L7_2, L8_2, L9_2, L10_2 do
      if L12_2 == L0_2 then
        L13_2 = L9_1
        L13_2 = L13_2[L5_2]
        L13_2[L11_2] = nil
      end
    end
  end
end
L10_1(L11_1, L12_1)
function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = ipairs
  L2_2 = A0_2
  L1_2, L2_2, L3_2, L4_2 = L1_2(L2_2)
  for L5_2, L6_2 in L1_2, L2_2, L3_2, L4_2 do
    L7_2 = json
    L7_2 = L7_2.decode
    L8_2 = L6_2.tags
    L7_2 = L7_2(L8_2)
    L6_2.tags = L7_2
    L7_2 = L6_2.media
    if L7_2 then
      L7_2 = json
      L7_2 = L7_2.decode
      L8_2 = L6_2.media
      L7_2 = L7_2(L8_2)
      if L7_2 then
        goto lbl_20
      end
    end
    L7_2 = nil
    ::lbl_20::
    L6_2.media = L7_2
    L7_2 = json
    L7_2 = L7_2.decode
    L8_2 = L6_2.likes
    L7_2 = L7_2(L8_2)
    L6_2.likes = L7_2
  end
  return A0_2
end
function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = ipairs
  L2_2 = A0_2
  L1_2, L2_2, L3_2, L4_2 = L1_2(L2_2)
  for L5_2, L6_2 in L1_2, L2_2, L3_2, L4_2 do
    L7_2 = json
    L7_2 = L7_2.decode
    L8_2 = L6_2.likes
    L7_2 = L7_2(L8_2)
    L6_2.likes = L7_2
  end
  return A0_2
end
function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = pairs
  L3_2 = L7_1
  L2_2, L3_2, L4_2, L5_2 = L2_2(L3_2)
  for L6_2, L7_2 in L2_2, L3_2, L4_2, L5_2 do
    L8_2 = L7_2.username
    if L8_2 == A0_2 then
      L7_2.verified = A1_2
    end
  end
  L2_2 = MySQL
  L2_2 = L2_2.prepare
  L2_2 = L2_2.await
  L3_2 = "UPDATE okp_v_accounts SET verified = ? WHERE username = ? LIMIT 1"
  L4_2 = {}
  if A1_2 then
    L5_2 = 1
    if L5_2 then
      goto lbl_24
    end
  end
  L5_2 = 0
  ::lbl_24::
  L6_2 = A0_2
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L2_2 = L2_2(L3_2, L4_2)
  L2_2 = 1 == L2_2
  return L2_2
end
toggleAccountVerification = L12_1
function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = pairs
  L3_2 = L7_1
  L2_2, L3_2, L4_2, L5_2 = L2_2(L3_2)
  for L6_2, L7_2 in L2_2, L3_2, L4_2, L5_2 do
    L8_2 = L7_2.username
    if L8_2 == A0_2 then
      L7_2.verified = A1_2
    end
  end
  L2_2 = MySQL
  L2_2 = L2_2.prepare
  L2_2 = L2_2.await
  L3_2 = "UPDATE okp_v_accounts SET moderator = ? WHERE username = ? LIMIT 1"
  L4_2 = {}
  if A1_2 then
    L5_2 = 1
    if L5_2 then
      goto lbl_24
    end
  end
  L5_2 = 0
  ::lbl_24::
  L6_2 = A0_2
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L2_2 = L2_2(L3_2, L4_2)
  L2_2 = 1 == L2_2
  return L2_2
end
toggleModVerification = L12_1
function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = pairs
  L3_2 = L7_1
  L2_2, L3_2, L4_2, L5_2 = L2_2(L3_2)
  for L6_2, L7_2 in L2_2, L3_2, L4_2, L5_2 do
    L8_2 = L7_2.username
    if L8_2 == A0_2 then
      L7_2.moderator = A1_2
    end
  end
  L2_2 = MySQL
  L2_2 = L2_2.prepare
  L2_2 = L2_2.await
  L3_2 = "UPDATE okp_v_accounts SET moderator = ? WHERE username = ? LIMIT 1"
  L4_2 = {}
  if A1_2 then
    L5_2 = 1
    if L5_2 then
      goto lbl_24
    end
  end
  L5_2 = 0
  ::lbl_24::
  L6_2 = A0_2
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L2_2 = L2_2(L3_2, L4_2)
  L2_2 = 1 == L2_2
  return L2_2
end
toggleAccountMod = L12_1
L12_1 = RegisterServerCallback
L13_1 = "v:getAuth"
function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = Phones
  L2_2 = L1_2
  L1_2 = L1_2.getEquippedImei
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  if not L1_2 then
    L2_2 = false
    return L2_2
  end
  L2_2 = L8_1
  L2_2 = L2_2[L1_2]
  if L2_2 then
    L3_2 = L7_1
    L3_2 = L3_2[L2_2]
    if L3_2 then
      goto lbl_19
    end
  end
  L3_2 = false
  do return L3_2 end
  ::lbl_19::
  L3_2 = L6_1.users
  L4_2 = {}
  L4_2.src = A0_2
  L4_2.imei = L1_2
  L5_2 = Phones
  L6_2 = L5_2
  L5_2 = L5_2.getPhoneNumber
  L7_2 = A0_2
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.phoneNumber = L5_2
  L3_2[L2_2] = L4_2
  L3_2 = {}
  L4_2 = nil ~= L2_2
  L3_2.isLoggedin = L4_2
  L4_2 = L7_1
  L4_2 = L4_2[L2_2]
  L3_2.account = L4_2
  return L3_2
end
L12_1(L13_1, L14_1)
L12_1 = AddEventHandler
L13_1 = "okokPhone:Server:PhoneEquipped"
function L14_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2
  L4_2 = L8_1
  L4_2 = L4_2[A1_2]
  if L4_2 then
    L5_2 = L7_1
    L5_2 = L5_2[L4_2]
    if L5_2 then
      goto lbl_10
    end
  end
  do return end
  ::lbl_10::
  L5_2 = L6_1.users
  L6_2 = {}
  L6_2.src = A0_2
  L6_2.imei = A1_2
  L6_2.phoneNumber = A2_2
  L5_2[L4_2] = L6_2
end
L12_1(L13_1, L14_1)
L12_1 = RegisterServerCallback
L13_1 = "v:getUsers"
function L14_1()
  local L0_2, L1_2
  L0_2 = L7_1
  return L0_2
end
L12_1(L13_1, L14_1)
L12_1 = RegisterServerCallback
L13_1 = "v:getUser"
function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = MySQL
  L2_2 = L2_2.prepare
  L2_2 = L2_2.await
  L3_2 = "SELECT username, verified, moderator, avatar, name, bio, background, following, followers FROM okp_v_accounts WHERE username = ? LIMIT 1"
  L4_2 = {}
  L5_2 = A1_2
  L4_2[1] = L5_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = json
    L3_2 = L3_2.decode
    L4_2 = L2_2.followers
    L3_2 = L3_2(L4_2)
    L2_2.followers = L3_2
    L3_2 = json
    L3_2 = L3_2.decode
    L4_2 = L2_2.following
    L3_2 = L3_2(L4_2)
    L2_2.following = L3_2
    L3_2 = L2_2.verified
    L3_2 = 1 == L3_2
    L2_2.verified = L3_2
  end
  return L2_2
end
L12_1(L13_1, L14_1)
L12_1 = RegisterServerCallback
L13_1 = "v:publishStory"
function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = Phones
  L3_2 = L2_2
  L2_2 = L2_2.getEquippedImei
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2 or L3_2
  if L2_2 then
    L3_2 = L8_1
    L3_2 = L3_2[L2_2]
  end
  if not L2_2 or not L3_2 then
    L4_2 = false
    return L4_2
  end
  L4_2 = MySQL
  L4_2 = L4_2.insert
  L4_2 = L4_2.await
  L5_2 = "INSERT INTO okp_v_stories (username, media_src, media_type, caption, metadata, expires_at) VALUES(?,?,?,?,?, INTERVAL ? HOUR + curtime())"
  L6_2 = {}
  L7_2 = L3_2
  L8_2 = A1_2.mediaSrc
  L9_2 = "image"
  L10_2 = A1_2.caption
  L11_2 = nil
  L12_2 = A1_2.duration
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L6_2[3] = L9_2
  L6_2[4] = L10_2
  L6_2[5] = L11_2
  L6_2[6] = L12_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L5_2 = triggerClientEvent
    L6_2 = "v:newUserStory"
    L7_2 = -1
    L8_2 = L3_2
    L5_2(L6_2, L7_2, L8_2)
  end
  return L4_2
end
L12_1(L13_1, L14_1)
L12_1 = RegisterServerCallback
L13_1 = "v:getUsersWithStories"
function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = MySQL
  L1_2 = L1_2.query
  L1_2 = L1_2.await
  L2_2 = "SELECT DISTINCT username FROM okp_v_stories"
  L1_2 = L1_2(L2_2)
  L2_2 = {}
  L3_2 = ipairs
  L4_2 = L1_2
  L3_2, L4_2, L5_2, L6_2 = L3_2(L4_2)
  for L7_2, L8_2 in L3_2, L4_2, L5_2, L6_2 do
    L9_2 = table
    L9_2 = L9_2.insert
    L10_2 = L2_2
    L11_2 = L8_2.username
    L9_2(L10_2, L11_2)
  end
  return L2_2
end
L12_1(L13_1, L14_1)
L12_1 = RegisterServerCallback
L13_1 = "v:getStories"
function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = MySQL
  L2_2 = L2_2.query
  L2_2 = L2_2.await
  L3_2 = "SELECT * FROM okp_v_stories WHERE username = ?"
  L4_2 = {}
  L5_2 = A1_2
  L4_2[1] = L5_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = {}
  L4_2 = ipairs
  L5_2 = L2_2
  L4_2, L5_2, L6_2, L7_2 = L4_2(L5_2)
  for L8_2, L9_2 in L4_2, L5_2, L6_2, L7_2 do
    L10_2 = L9_2.metadata
    if L10_2 then
      L10_2 = json
      L10_2 = L10_2.decode
      L11_2 = L9_2.metadata
      L10_2 = L10_2(L11_2)
      if L10_2 then
        goto lbl_26
      end
    end
    L10_2 = nil
    ::lbl_26::
    L9_2.metadata = L10_2
    L10_2 = MySQL
    L10_2 = L10_2.prepare
    L10_2 = L10_2.await
    L11_2 = "SELECT COUNT(*) as count FROM okp_v_story_likes WHERE story_id = ?"
    L12_2 = {}
    L13_2 = L9_2.id
    L12_2[1] = L13_2
    L10_2 = L10_2(L11_2, L12_2)
    L11_2 = L10_2 or L11_2
    if not L10_2 or not L10_2 then
      L11_2 = 0
    end
    L9_2.likes = L11_2
    L11_2 = table
    L11_2 = L11_2.insert
    L12_2 = L3_2
    L13_2 = L9_2
    L11_2(L12_2, L13_2)
  end
  return L3_2
end
L12_1(L13_1, L14_1)
L12_1 = RegisterServerCallback
L13_1 = "v:hasLikedStory"
function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = Phones
  L3_2 = L2_2
  L2_2 = L2_2.getEquippedImei
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2 or L3_2
  if L2_2 then
    L3_2 = L8_1
    L3_2 = L3_2[L2_2]
  end
  if not L3_2 or not A1_2 then
    L4_2 = false
    return L4_2
  end
  L4_2 = MySQL
  L4_2 = L4_2.prepare
  L4_2 = L4_2.await
  L5_2 = "SELECT 1 FROM okp_v_story_likes WHERE story_id = ? AND username = ? LIMIT 1"
  L6_2 = {}
  L7_2 = A1_2
  L8_2 = L3_2
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = nil ~= L4_2
  return L5_2
end
L12_1(L13_1, L14_1)
L12_1 = RegisterServerCallback
L13_1 = "v:likeStory"
function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = Phones
  L3_2 = L2_2
  L2_2 = L2_2.getEquippedImei
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2 or L3_2
  if L2_2 then
    L3_2 = L8_1
    L3_2 = L3_2[L2_2]
  end
  if not L3_2 or not A1_2 then
    L4_2 = false
    return L4_2
  end
  L4_2 = MySQL
  L4_2 = L4_2.prepare
  L4_2 = L4_2.await
  L5_2 = "SELECT username FROM okp_v_stories WHERE id = ? LIMIT 1"
  L6_2 = {}
  L7_2 = A1_2
  L6_2[1] = L7_2
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    L5_2 = false
    return L5_2
  end
  L5_2 = L4_2
  if L5_2 == L3_2 then
    L6_2 = false
    return L6_2
  end
  L6_2 = MySQL
  L6_2 = L6_2.prepare
  L6_2 = L6_2.await
  L7_2 = "SELECT 1 FROM okp_v_story_likes WHERE story_id = ? AND username = ? LIMIT 1"
  L8_2 = {}
  L9_2 = A1_2
  L10_2 = L3_2
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L6_2 = L6_2(L7_2, L8_2)
  if L6_2 then
    L7_2 = MySQL
    L7_2 = L7_2.prepare
    L7_2 = L7_2.await
    L8_2 = "DELETE FROM okp_v_story_likes WHERE story_id = ? AND username = ?"
    L9_2 = {}
    L10_2 = A1_2
    L11_2 = L3_2
    L9_2[1] = L10_2
    L9_2[2] = L11_2
    L7_2(L8_2, L9_2)
    L7_2 = {}
    L7_2.liked = false
    L7_2.author = L5_2
    return L7_2
  else
    L7_2 = MySQL
    L7_2 = L7_2.prepare
    L7_2 = L7_2.await
    L8_2 = "INSERT INTO okp_v_story_likes (story_id, username, created_at) VALUES (?,?,?)"
    L9_2 = {}
    L10_2 = A1_2
    L11_2 = L3_2
    L12_2 = genTimestamp
    L12_2, L13_2 = L12_2()
    L9_2[1] = L10_2
    L9_2[2] = L11_2
    L9_2[3] = L12_2
    L9_2[4] = L13_2
    L7_2(L8_2, L9_2)
    L7_2 = L6_1
    L8_2 = L7_2
    L7_2 = L7_2.notifyAccount
    L9_2 = L5_2
    L10_2 = {}
    L11_2 = Locales
    L11_2 = L11_2.someone_liked_your_story
    L10_2.title = L11_2
    L11_2 = Locales
    L11_2 = L11_2.liked_your_story
    L12_2 = L11_2
    L11_2 = L11_2.format
    L13_2 = L3_2
    L11_2 = L11_2(L12_2, L13_2)
    L10_2.message = L11_2
    L7_2(L8_2, L9_2, L10_2)
    L7_2 = {}
    L7_2.liked = true
    L7_2.author = L5_2
    return L7_2
  end
end
L12_1(L13_1, L14_1)
L12_1 = RegisterServerCallback
L13_1 = "v:commentStory"
function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L2_2 = Phones
  L3_2 = L2_2
  L2_2 = L2_2.getEquippedImei
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2 or L3_2
  if L2_2 then
    L3_2 = L8_1
    L3_2 = L3_2[L2_2]
  end
  if L3_2 then
    L4_2 = A1_2.id
    if L4_2 then
      L4_2 = A1_2.comment
      if L4_2 then
        goto lbl_19
      end
    end
  end
  L4_2 = false
  do return L4_2 end
  ::lbl_19::
  L4_2 = MySQL
  L4_2 = L4_2.prepare
  L4_2 = L4_2.await
  L5_2 = "SELECT username, media_src, caption FROM okp_v_stories WHERE id = ? LIMIT 1"
  L6_2 = {}
  L7_2 = A1_2.id
  L6_2[1] = L7_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L5_2 = L4_2.username
    if L5_2 ~= L3_2 then
      goto lbl_35
    end
  end
  L5_2 = false
  do return L5_2 end
  ::lbl_35::
  L5_2 = L4_2.username
  L6_2 = MySQL
  L6_2 = L6_2.prepare
  L6_2 = L6_2.await
  L7_2 = "SELECT id FROM okp_v_chats WHERE (author = ? AND partner = ?) OR (author = ? AND partner = ?) LIMIT 1"
  L8_2 = {}
  L9_2 = L3_2
  L10_2 = L5_2
  L11_2 = L5_2
  L12_2 = L3_2
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L8_2[3] = L11_2
  L8_2[4] = L12_2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = genUUID
  L7_2 = L7_2()
  L8_2 = genTimestamp
  L8_2 = L8_2()
  if L6_2 then
    L7_2 = L6_2
  else
    L9_2 = MySQL
    L9_2 = L9_2.prepare
    L9_2 = L9_2.await
    L10_2 = "INSERT INTO okp_v_chats (id, author, partner, created_at) VALUES (?,?,?,?)"
    L11_2 = {}
    L12_2 = L7_2
    L13_2 = L3_2
    L14_2 = L5_2
    L15_2 = L8_2
    L11_2[1] = L12_2
    L11_2[2] = L13_2
    L11_2[3] = L14_2
    L11_2[4] = L15_2
    L9_2(L10_2, L11_2)
  end
  L9_2 = "Commented on your story: %s"
  L10_2 = L9_2
  L9_2 = L9_2.format
  L11_2 = A1_2.comment
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = {}
  L11_2 = genUUID
  L11_2 = L11_2()
  L10_2.id = L11_2
  L10_2.chatId = L7_2
  L10_2.author = L3_2
  L10_2.text = L9_2
  L10_2.media_type = "image"
  L11_2 = L4_2.media_src
  L10_2.media_src = L11_2
  L11_2 = getTimeMs
  L11_2 = L11_2()
  L10_2.timestamp = L11_2
  L11_2 = MySQL
  L11_2 = L11_2.prepare
  L11_2 = L11_2.await
  L12_2 = "INSERT INTO okokphone_chat_messages (app, id, chat_id, author, text, media_type, media_src, timestamp) VALUES (?,?,?,?,?,?,?,?)"
  L13_2 = {}
  L14_2 = "v"
  L15_2 = L10_2.id
  L16_2 = L7_2
  L17_2 = L3_2
  L18_2 = L10_2.text
  L19_2 = L10_2.media_type
  L20_2 = L10_2.media_src
  L21_2 = L8_2
  L13_2[1] = L14_2
  L13_2[2] = L15_2
  L13_2[3] = L16_2
  L13_2[4] = L17_2
  L13_2[5] = L18_2
  L13_2[6] = L19_2
  L13_2[7] = L20_2
  L13_2[8] = L21_2
  L11_2 = L11_2(L12_2, L13_2)
  if L11_2 then
    L12_2 = L9_1
    L12_2 = L12_2[L7_2]
    L12_2 = L12_2[L5_2]
    if L12_2 then
      L12_2 = triggerClientEvent
      L13_2 = "v:receiveMessage"
      L14_2 = L9_1
      L14_2 = L14_2[L7_2]
      L14_2 = L14_2[L5_2]
      L15_2 = {}
      L15_2.id = L7_2
      L15_2.message = L10_2
      L12_2(L13_2, L14_2, L15_2)
    elseif L5_2 then
      L12_2 = L6_1
      L13_2 = L12_2
      L12_2 = L12_2.notifyAccount
      L14_2 = L5_2
      L15_2 = {}
      L15_2.title = L3_2
      L16_2 = "%s: %s"
      L17_2 = L16_2
      L16_2 = L16_2.format
      L18_2 = Locales
      L18_2 = L18_2.commented_on_your_story
      L19_2 = A1_2.comment
      L16_2 = L16_2(L17_2, L18_2, L19_2)
      L15_2.message = L16_2
      L12_2(L13_2, L14_2, L15_2)
    end
  end
  L12_2 = L7_2 or L12_2
  if not L11_2 or not L7_2 then
    L12_2 = false
  end
  return L12_2
end
L12_1(L13_1, L14_1)
L12_1 = RegisterServerCallback
L13_1 = "v:deleteStory"
function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = Phones
  L3_2 = L2_2
  L2_2 = L2_2.getEquippedImei
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2 or L3_2
  if L2_2 then
    L3_2 = L8_1
    L3_2 = L3_2[L2_2]
  end
  if not L3_2 then
    L4_2 = false
    return L4_2
  end
  L4_2 = MySQL
  L4_2 = L4_2.update
  L4_2 = L4_2.await
  L5_2 = "DELETE FROM okp_v_stories WHERE id = ? AND username = ? LIMIT 1"
  L6_2 = {}
  L7_2 = A1_2
  L8_2 = L3_2
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = 1 == L4_2
  return L5_2
end
L12_1(L13_1, L14_1)
L12_1 = RegisterServerCallback
L13_1 = "v:createPost"
function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L2_2 = Phones
  L3_2 = L2_2
  L2_2 = L2_2.getEquippedImei
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2 or L3_2
  if L2_2 then
    L3_2 = L8_1
    L3_2 = L3_2[L2_2]
  end
  if not L2_2 or not L3_2 then
    L4_2 = false
    return L4_2
  end
  L4_2 = {}
  L5_2 = genUUID
  L5_2 = L5_2()
  L4_2.id = L5_2
  L4_2.author = L3_2
  L5_2 = A1_2.text
  L4_2.text = L5_2
  L5_2 = A1_2.tags
  L4_2.tags = L5_2
  L5_2 = {}
  L4_2.likes = L5_2
  L4_2.comments = 0
  L5_2 = getTimeMs
  L5_2 = L5_2()
  L4_2.timestamp = L5_2
  L5_2 = A1_2.media
  L4_2.media = L5_2
  L5_2 = MySQL
  L5_2 = L5_2.insert
  L5_2 = L5_2.await
  L6_2 = "INSERT INTO okp_v_posts (id, author, text, tags, likes, media, comments, timestamp) VALUES (?,?,?,?,?,?,?,?)"
  L7_2 = {}
  L8_2 = L4_2.id
  L9_2 = L4_2.author
  L10_2 = L4_2.text
  L11_2 = json
  L11_2 = L11_2.encode
  L12_2 = L4_2.tags
  L11_2 = L11_2(L12_2)
  L12_2 = json
  L12_2 = L12_2.encode
  L13_2 = L4_2.likes
  L12_2 = L12_2(L13_2)
  L13_2 = json
  L13_2 = L13_2.encode
  L14_2 = L4_2.media
  L13_2 = L13_2(L14_2)
  L14_2 = L4_2.comments
  L15_2 = genTimestamp
  L15_2, L16_2, L17_2, L18_2, L19_2 = L15_2()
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
  L7_2[11] = L18_2
  L7_2[12] = L19_2
  L5_2(L6_2, L7_2)
  L5_2 = Config
  L5_2 = L5_2.V
  L5_2 = L5_2.notify_everyone
  if L5_2 then
    L5_2 = Phones
    L6_2 = L5_2
    L5_2 = L5_2.pushNotifyAll
    L7_2 = {}
    L8_2 = L4_2.author
    L7_2.title = L8_2
    L8_2 = A1_2.text
    L7_2.message = L8_2
    L7_2.app = "v"
    L7_2.duration = 5000
    L8_2 = {}
    L9_2 = L2_2
    L8_2[1] = L9_2
    L5_2(L6_2, L7_2, L8_2)
  else
    L5_2 = Ok
    L5_2 = L5_2.array
    L5_2 = L5_2.merge
    L6_2 = L6_1
    L7_2 = L6_2
    L6_2 = L6_2.getFollowers
    L8_2 = L3_2
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = A1_2.mentions
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = ipairs
    L7_2 = L5_2
    L6_2, L7_2, L8_2, L9_2 = L6_2(L7_2)
    for L10_2, L11_2 in L6_2, L7_2, L8_2, L9_2 do
      L12_2 = Ok
      L12_2 = L12_2.array
      L12_2 = L12_2.find
      L13_2 = A1_2.mentions
      function L14_2(A0_3)
        local L1_3
        L1_3 = L11_2
        L1_3 = A0_3 == L1_3
        return L1_3
      end
      L12_2 = L12_2(L13_2, L14_2)
      L13_2 = L6_1
      L14_2 = L13_2
      L13_2 = L13_2.notifyAccount
      L15_2 = L11_2
      L16_2 = {}
      if L12_2 then
        L17_2 = Locales
        L17_2 = L17_2.mentioned_you
        L18_2 = L17_2
        L17_2 = L17_2.format
        L19_2 = L3_2
        L17_2 = L17_2(L18_2, L19_2)
        if L17_2 then
          goto lbl_119
        end
      end
      L17_2 = Locales
      L17_2 = L17_2.new_post_from
      L18_2 = L17_2
      L17_2 = L17_2.format
      L19_2 = L3_2
      L17_2 = L17_2(L18_2, L19_2)
      ::lbl_119::
      L16_2.title = L17_2
      L17_2 = A1_2.text
      L16_2.message = L17_2
      L13_2(L14_2, L15_2, L16_2)
    end
  end
  L5_2 = A1_2.text
  L6_2 = discord
  L6_2 = L6_2.settings
  L6_2 = L6_2.v
  L6_2 = L6_2.show_discord_id
  if L6_2 then
    L6_2 = GetPlayerIdentifierByType
    L7_2 = tostring
    L8_2 = A0_2
    L7_2 = L7_2(L8_2)
    L8_2 = "discord"
    L6_2 = L6_2(L7_2, L8_2)
    if not L6_2 then
      L6_2 = "DISCORD_ID_NOT_PRESENT"
    end
    L7_2 = A1_2.text
    L8_2 = "\n"
    L9_2 = "%s: <@%s>"
    L10_2 = L9_2
    L9_2 = L9_2.format
    L11_2 = Locales
    L11_2 = L11_2.author
    L13_2 = L6_2
    L12_2 = L6_2.gsub
    L14_2 = "discord:"
    L15_2 = ""
    L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2 = L12_2(L13_2, L14_2, L15_2)
    L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
    L7_2 = L7_2 .. L8_2 .. L9_2
    L5_2 = L7_2
  end
  L6_2 = nil
  L7_2 = discord
  L7_2 = L7_2.settings
  L7_2 = L7_2.v
  L7_2 = L7_2.show_license
  if L7_2 then
    L7_2 = GetPlayerIdentifierByType
    L8_2 = tostring
    L9_2 = A0_2
    L8_2 = L8_2(L9_2)
    L9_2 = "license2"
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = "%s - %s"
    L9_2 = L8_2
    L8_2 = L8_2.format
    L10_2 = L3_2
    L11_2 = L7_2
    L8_2 = L8_2(L9_2, L10_2, L11_2)
    L6_2 = L8_2
  else
    L6_2 = L3_2
  end
  L7_2 = {}
  L7_2.color = 5763719
  L8_2 = Locales
  L8_2 = L8_2.new_post
  L7_2.title = L8_2
  L7_2.description = L5_2
  L8_2 = {}
  L8_2.name = L6_2
  L9_2 = L1_1
  L10_2 = L7_1
  L10_2 = L10_2[L3_2]
  L10_2 = L10_2.avatar
  L9_2 = L9_2(L10_2)
  L8_2.icon_url = L9_2
  L7_2.author = L8_2
  L8_2 = discord
  L8_2 = L8_2.genTimestamp
  L8_2 = L8_2()
  L7_2.timestamp = L8_2
  L8_2 = A1_2.media
  if L8_2 then
    L8_2 = A1_2.media
    L8_2 = L8_2.type
    if "image" == L8_2 then
      L8_2 = {}
      L9_2 = A1_2.media
      L9_2 = L9_2.src
      L8_2.url = L9_2
      L7_2.image = L8_2
    else
      L8_2 = A1_2.media
      L8_2 = L8_2.type
      if "video" == L8_2 then
        L8_2 = {}
        L9_2 = A1_2.media
        L9_2 = L9_2.src
        L8_2.url = L9_2
        L7_2.video = L8_2
      end
    end
  end
  L8_2 = discord
  L9_2 = L8_2
  L8_2 = L8_2.sendAppHook
  L10_2 = {}
  L10_2.app = "v"
  L10_2.username = "V"
  L11_2 = Logos
  L11_2 = L11_2.V
  L10_2.avatar_url = L11_2
  L10_2.data = L7_2
  L8_2(L9_2, L10_2)
  L8_2 = TriggerEvent
  L9_2 = "v:hook:newPost"
  L10_2 = L4_2
  L8_2(L9_2, L10_2)
  return L4_2
end
L12_1(L13_1, L14_1)
L12_1 = RegisterServerCallback
L13_1 = "v:likePost"
function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L2_2 = Phones
  L3_2 = L2_2
  L2_2 = L2_2.getEquippedImei
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2 or L3_2
  if L2_2 then
    L3_2 = L8_1
    L3_2 = L3_2[L2_2]
  end
  if not L3_2 then
    L4_2 = false
    return L4_2
  end
  L4_2 = MySQL
  L4_2 = L4_2.prepare
  L4_2 = L4_2.await
  L5_2 = "SELECT * FROM okp_v_posts WHERE id = ? LIMIT 1"
  L6_2 = {}
  L7_2 = A1_2
  L6_2[1] = L7_2
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    L5_2 = false
    return L5_2
  end
  L5_2 = json
  L5_2 = L5_2.decode
  L6_2 = L4_2.likes
  L5_2 = L5_2(L6_2)
  L6_2 = {}
  L7_2 = #L5_2
  L8_2 = false
  L9_2 = ipairs
  L10_2 = L5_2
  L9_2, L10_2, L11_2, L12_2 = L9_2(L10_2)
  for L13_2, L14_2 in L9_2, L10_2, L11_2, L12_2 do
    if L14_2 ~= L3_2 then
      L15_2 = table
      L15_2 = L15_2.insert
      L16_2 = L6_2
      L17_2 = L14_2
      L15_2(L16_2, L17_2)
    else
      L8_2 = true
    end
  end
  L9_2 = #L6_2
  if L7_2 == L9_2 then
    L9_2 = table
    L9_2 = L9_2.insert
    L10_2 = L6_2
    L11_2 = L3_2
    L9_2(L10_2, L11_2)
  end
  L9_2 = MySQL
  L9_2 = L9_2.prepare
  L10_2 = "UPDATE okp_v_posts SET likes = ? WHERE id = ?"
  L11_2 = {}
  L12_2 = json
  L12_2 = L12_2.encode
  L13_2 = L6_2
  L12_2 = L12_2(L13_2)
  L13_2 = A1_2
  L11_2[1] = L12_2
  L11_2[2] = L13_2
  L9_2(L10_2, L11_2)
  L9_2 = okDebug
  L10_2 = L6_1.users
  L9_2(L10_2)
  L9_2 = L4_2.author
  if L9_2 ~= L3_2 and not L8_2 then
    L9_2 = L2_1
    L9_2 = L9_2[A0_2]
    L10_2 = L4_2.id
    L9_2 = L9_2[L10_2]
    if not L9_2 then
      L9_2 = L6_1
      L10_2 = L9_2
      L9_2 = L9_2.notifyAccount
      L11_2 = L4_2.author
      L12_2 = {}
      L12_2.title = L3_2
      L13_2 = Locales
      L13_2 = L13_2.liked_your_post
      L12_2.message = L13_2
      L9_2(L10_2, L11_2, L12_2)
      L9_2 = L2_1
      L9_2 = L9_2[A0_2]
      L10_2 = L4_2.id
      L9_2[L10_2] = true
    end
  end
  L9_2 = okDebug
  L10_2 = L2_1
  L9_2(L10_2)
  return L6_2
end
L12_1(L13_1, L14_1)
L12_1 = RegisterServerCallback
L13_1 = "v:likeShort"
function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = Phones
  L3_2 = L2_2
  L2_2 = L2_2.getEquippedImei
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2 or L3_2
  if L2_2 then
    L3_2 = L8_1
    L3_2 = L3_2[L2_2]
  end
  if not L3_2 then
    L4_2 = false
    return L4_2
  end
  L4_2 = MySQL
  L4_2 = L4_2.prepare
  L4_2 = L4_2.await
  L5_2 = "SELECT * FROM okp_v_shorts WHERE id = ? LIMIT 1"
  L6_2 = {}
  L7_2 = A1_2
  L6_2[1] = L7_2
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    L5_2 = false
    return L5_2
  end
  L5_2 = json
  L5_2 = L5_2.decode
  L6_2 = L4_2.likes
  L5_2 = L5_2(L6_2)
  L6_2 = {}
  L7_2 = #L5_2
  L8_2 = ipairs
  L9_2 = L5_2
  L8_2, L9_2, L10_2, L11_2 = L8_2(L9_2)
  for L12_2, L13_2 in L8_2, L9_2, L10_2, L11_2 do
    if L13_2 ~= L3_2 then
      L14_2 = table
      L14_2 = L14_2.insert
      L15_2 = L6_2
      L16_2 = L13_2
      L14_2(L15_2, L16_2)
    end
  end
  L8_2 = #L6_2
  if L7_2 == L8_2 then
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = L6_2
    L10_2 = L3_2
    L8_2(L9_2, L10_2)
  end
  L8_2 = L4_2.author
  if L8_2 ~= L3_2 then
    L8_2 = L6_1
    L9_2 = L8_2
    L8_2 = L8_2.notifyAccount
    L10_2 = L4_2.author
    L11_2 = {}
    L11_2.title = L3_2
    L12_2 = Locales
    L12_2 = L12_2.liked_your_post
    L11_2.message = L12_2
    L8_2(L9_2, L10_2, L11_2)
  end
  L8_2 = MySQL
  L8_2 = L8_2.prepare
  L9_2 = "UPDATE okp_v_shorts SET likes = ? WHERE id = ?"
  L10_2 = {}
  L11_2 = json
  L11_2 = L11_2.encode
  L12_2 = L6_2
  L11_2 = L11_2(L12_2)
  L12_2 = A1_2
  L10_2[1] = L11_2
  L10_2[2] = L12_2
  L8_2(L9_2, L10_2)
  return L6_2
end
L12_1(L13_1, L14_1)
L12_1 = RegisterServerCallback
L13_1 = "v:register"
function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L2_2 = Phones
  L3_2 = L2_2
  L2_2 = L2_2.getEquippedImei
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = A1_2.username
  if L3_2 then
    L3_2 = A1_2.password
    if L3_2 then
      goto lbl_17
    end
  end
  L3_2 = false
  do return L3_2 end
  ::lbl_17::
  L3_2 = A1_2.username
  L4_2 = L3_2
  L3_2 = L3_2.lower
  L3_2 = L3_2(L4_2)
  L4_2 = GetPasswordHash
  L5_2 = A1_2.password
  L4_2 = L4_2(L5_2)
  L5_2 = MySQL
  L5_2 = L5_2.scalar
  L5_2 = L5_2.await
  L6_2 = "SELECT 1 FROM okp_v_accounts WHERE username = ? LIMIT 1"
  L7_2 = {}
  L8_2 = L3_2
  L7_2[1] = L8_2
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L6_2 = false
    return L6_2
  end
  L6_2 = {}
  L6_2.username = L3_2
  L6_2.name = L3_2
  L6_2.verified = false
  L6_2.moderator = false
  L7_2 = L0_1
  L6_2.avatar = L7_2
  L7_2 = {}
  L6_2.followers = L7_2
  L7_2 = {}
  L6_2.following = L7_2
  L6_2.bio = ""
  L7_2 = getTimeMs
  L7_2 = L7_2()
  L6_2.created_at = L7_2
  L7_2 = GetPlayerIdentifierByType
  L8_2 = tostring
  L9_2 = A0_2
  L8_2 = L8_2(L9_2)
  L9_2 = "license"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = MySQL
  L8_2 = L8_2.insert
  L8_2 = L8_2.await
  L9_2 = "INSERT INTO okp_v_accounts (username, password, name, avatar, following, followers, creator_license, created_at) VALUES (?, ?, ?, ?, ? ,?, ?, ?)"
  L10_2 = {}
  L11_2 = L3_2
  L12_2 = L4_2
  L13_2 = L3_2
  L14_2 = L0_1
  L15_2 = json
  L15_2 = L15_2.encode
  L16_2 = {}
  L15_2 = L15_2(L16_2)
  L16_2 = json
  L16_2 = L16_2.encode
  L17_2 = {}
  L16_2 = L16_2(L17_2)
  L17_2 = L7_2
  L18_2 = genTimestamp
  L18_2 = L18_2()
  L10_2[1] = L11_2
  L10_2[2] = L12_2
  L10_2[3] = L13_2
  L10_2[4] = L14_2
  L10_2[5] = L15_2
  L10_2[6] = L16_2
  L10_2[7] = L17_2
  L10_2[8] = L18_2
  L8_2(L9_2, L10_2)
  L8_2 = L7_1
  L8_2[L3_2] = L6_2
  L8_2 = L8_1
  L8_2[L2_2] = L3_2
  L8_2 = L6_1.users
  L9_2 = {}
  L9_2.src = A0_2
  L9_2.imei = L2_2
  L10_2 = Phones
  L11_2 = L10_2
  L10_2 = L10_2.getPhoneNumber
  L12_2 = A0_2
  L10_2 = L10_2(L11_2, L12_2)
  L9_2.phoneNumber = L10_2
  L8_2[L3_2] = L9_2
  L8_2 = SetResourceKvp
  L9_2 = "v:loggedIn"
  L10_2 = json
  L10_2 = L10_2.encode
  L11_2 = L8_1
  L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2 = L10_2(L11_2)
  L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
  L8_2 = triggerClientEvent
  L9_2 = "v:newAccount"
  L10_2 = -1
  L11_2 = L6_2
  L8_2(L9_2, L10_2, L11_2)
  return L6_2
end
L12_1(L13_1, L14_1)
L12_1 = RegisterServerCallback
L13_1 = "v:login"
function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = Phones
  L3_2 = L2_2
  L2_2 = L2_2.getEquippedImei
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = A1_2.username
  L4_2 = L3_2
  L3_2 = L3_2.lower
  L3_2 = L3_2(L4_2)
  A1_2.username = L3_2
  L3_2 = MySQL
  L3_2 = L3_2.prepare
  L3_2 = L3_2.await
  L4_2 = "SELECT * FROM okp_v_accounts WHERE `username` = ? LIMIT 1"
  L5_2 = {}
  L6_2 = A1_2.username
  L5_2[1] = L6_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L4_2 = notifyDI
    L5_2 = A0_2
    L6_2 = {}
    L6_2.app = "v"
    L6_2.title = "Error"
    L6_2.text = "Credentials are incorrect"
    L6_2.duration = 3000
    L4_2(L5_2, L6_2)
    L4_2 = false
    return L4_2
  end
  L4_2 = VerifyPasswordHash
  L5_2 = A1_2.password
  L6_2 = L3_2.password
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    L5_2 = notifyDI
    L6_2 = A0_2
    L7_2 = {}
    L7_2.app = "v"
    L7_2.title = "Error"
    L7_2.text = "Credentials are incorrect"
    L7_2.duration = 3000
    L5_2(L6_2, L7_2)
    L5_2 = false
    return L5_2
  end
  L5_2 = L8_1
  L6_2 = A1_2.username
  L5_2[L2_2] = L6_2
  L5_2 = SetResourceKvp
  L6_2 = "v:loggedIn"
  L7_2 = json
  L7_2 = L7_2.encode
  L8_2 = L8_1
  L7_2, L8_2, L9_2, L10_2, L11_2 = L7_2(L8_2)
  L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  L5_2 = {}
  L6_2 = L3_2.username
  L5_2.username = L6_2
  L6_2 = L3_2.avatar
  L5_2.avatar = L6_2
  L6_2 = L3_2.verified
  L6_2 = 0 ~= L6_2
  L5_2.verified = L6_2
  L6_2 = L3_2.moderator
  L6_2 = 0 ~= L6_2
  L5_2.moderator = L6_2
  L6_2 = json
  L6_2 = L6_2.decode
  L7_2 = L3_2.followers
  L6_2 = L6_2(L7_2)
  L5_2.followers = L6_2
  L6_2 = json
  L6_2 = L6_2.decode
  L7_2 = L3_2.following
  L6_2 = L6_2(L7_2)
  L5_2.following = L6_2
  L6_2 = L3_2.bio
  L5_2.bio = L6_2
  L6_2 = L3_2.created_at
  L5_2.created_at = L6_2
  L6_2 = L6_1.users
  L7_2 = L3_2.username
  L8_2 = {}
  L8_2.src = A0_2
  L8_2.imei = L2_2
  L9_2 = Phones
  L10_2 = L9_2
  L9_2 = L9_2.getPhoneNumber
  L11_2 = A0_2
  L9_2 = L9_2(L10_2, L11_2)
  L8_2.phoneNumber = L9_2
  L6_2[L7_2] = L8_2
  return L5_2
end
L12_1(L13_1, L14_1)
L12_1 = RegisterServerCallback
L13_1 = "v:logout"
function L14_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L0_2 = Phones
  L1_2 = L0_2
  L0_2 = L0_2.getEquippedImei
  L2_2 = source
  L0_2 = L0_2(L1_2, L2_2)
  if not L0_2 then
    L1_2 = false
    return L1_2
  end
  L1_2 = L8_1
  L1_2 = L1_2[L0_2]
  if not L1_2 then
    L2_2 = false
    return L2_2
  end
  L2_2 = pairs
  L3_2 = L8_1
  L2_2, L3_2, L4_2, L5_2 = L2_2(L3_2)
  for L6_2, L7_2 in L2_2, L3_2, L4_2, L5_2 do
    if L7_2 == L1_2 then
      L8_2 = L8_1
      L8_2[L6_2] = nil
    end
  end
  L2_2 = L6_1.users
  L2_2[L1_2] = nil
  L2_2 = SetResourceKvp
  L3_2 = "v:loggedIn"
  L4_2 = json
  L4_2 = L4_2.encode
  L5_2 = L8_1
  L4_2, L5_2, L6_2, L7_2, L8_2 = L4_2(L5_2)
  L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2)
  L2_2 = true
  return L2_2
end
L12_1(L13_1, L14_1)
L12_1 = RegisterServerCallback
L13_1 = "v:getPosts"
function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.latest
  if L2_2 then
    L2_2 = MySQL
    L2_2 = L2_2.rawExecute
    L2_2 = L2_2.await
    L3_2 = "SELECT * FROM okp_v_posts ORDER BY timestamp DESC LIMIT 10"
    L2_2 = L2_2(L3_2)
    L3_2 = L10_1
    L4_2 = L2_2
    return L3_2(L4_2)
  end
  L2_2 = A1_2.startFromId
  if L2_2 then
    L2_2 = MySQL
    L2_2 = L2_2.rawExecute
    L2_2 = L2_2.await
    L3_2 = "SELECT * FROM okp_v_posts WHERE timestamp < (SELECT timestamp FROM okp_v_posts WHERE id = ?) ORDER BY timestamp DESC LIMIT 10"
    L4_2 = {}
    L5_2 = A1_2.startFromId
    L4_2[1] = L5_2
    L2_2 = L2_2(L3_2, L4_2)
    L3_2 = L10_1
    L4_2 = L2_2
    return L3_2(L4_2)
  end
  L2_2 = {}
  return L2_2
end
L12_1(L13_1, L14_1)
L12_1 = RegisterServerCallback
L13_1 = "v:getPostsByTag"
function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = "[\"%s\"]"
  L3_2 = L2_2
  L2_2 = L2_2.format
  L4_2 = A1_2.tag
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = MySQL
  L3_2 = L3_2.rawExecute
  L3_2 = L3_2.await
  L4_2 = "SELECT * FROM okp_v_posts WHERE JSON_CONTAINS(tags, ?)"
  L5_2 = {}
  L6_2 = L2_2
  L5_2[1] = L6_2
  L3_2 = L3_2(L4_2, L5_2)
  return L3_2
end
L12_1(L13_1, L14_1)
L12_1 = RegisterServerCallback
L13_1 = "v:toggleFollow"
function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = Phones
  L3_2 = L2_2
  L2_2 = L2_2.getEquippedImei
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2 or L3_2
  if L2_2 then
    L3_2 = L8_1
    L3_2 = L3_2[L2_2]
  end
  if not L3_2 or L3_2 == A1_2 then
    L4_2 = false
    return L4_2
  end
  L4_2 = MySQL
  L4_2 = L4_2.rawExecute
  L4_2 = L4_2.await
  L5_2 = "SELECT followers, following, username FROM okp_v_accounts WHERE username IN ('%s')"
  L6_2 = L5_2
  L5_2 = L5_2.format
  L7_2 = table
  L7_2 = L7_2.concat
  L8_2 = {}
  L9_2 = L3_2
  L10_2 = A1_2
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L9_2 = "','"
  L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2 = L7_2(L8_2, L9_2)
  L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
  if L4_2 then
    L5_2 = L4_2[1]
    if L5_2 then
      L5_2 = L4_2[2]
      if L5_2 then
        goto lbl_41
      end
    end
  end
  L5_2 = false
  do return L5_2 end
  ::lbl_41::
  L5_2 = L4_2[1]
  L5_2 = L5_2.username
  if L5_2 == L3_2 then
    L5_2 = L4_2[1]
    if L5_2 then
      goto lbl_49
    end
  end
  L5_2 = L4_2[2]
  ::lbl_49::
  if not L5_2 then
    L6_2 = false
    return L6_2
  end
  L6_2 = json
  L6_2 = L6_2.decode
  L7_2 = L5_2.following
  L6_2 = L6_2(L7_2)
  L5_2.following = L6_2
  L6_2 = json
  L6_2 = L6_2.decode
  L7_2 = L5_2.followers
  L6_2 = L6_2(L7_2)
  L5_2.followers = L6_2
  L6_2 = L4_2[1]
  L6_2 = L6_2.username
  if L6_2 == A1_2 then
    L6_2 = L4_2[1]
    if L6_2 then
      goto lbl_71
    end
  end
  L6_2 = L4_2[2]
  ::lbl_71::
  if not L6_2 then
    L7_2 = false
    return L7_2
  end
  L7_2 = json
  L7_2 = L7_2.decode
  L8_2 = L6_2.following
  L7_2 = L7_2(L8_2)
  L6_2.following = L7_2
  L7_2 = json
  L7_2 = L7_2.decode
  L8_2 = L6_2.followers
  L7_2 = L7_2(L8_2)
  L6_2.followers = L7_2
  L7_2 = "follow"
  L8_2 = Ok
  L8_2 = L8_2.table
  L8_2 = L8_2.contains
  L9_2 = L5_2.following
  L10_2 = L6_2.username
  L8_2 = L8_2(L9_2, L10_2)
  if L8_2 then
    L8_2 = 1
    while true do
      L9_2 = L5_2.following
      L9_2 = #L9_2
      if not (L8_2 <= L9_2) then
        break
      end
      L9_2 = L5_2.following
      L9_2 = L9_2[L8_2]
      L10_2 = L6_2.username
      if L9_2 == L10_2 then
        L9_2 = table
        L9_2 = L9_2.remove
        L10_2 = L5_2.following
        L11_2 = L8_2
        L9_2(L10_2, L11_2)
        L7_2 = "unfollow"
      else
        L8_2 = L8_2 + 1
      end
    end
    L9_2 = 1
    while true do
      L10_2 = L6_2.followers
      L10_2 = #L10_2
      if not (L9_2 <= L10_2) then
        break
      end
      L10_2 = L6_2.followers
      L10_2 = L10_2[L9_2]
      L11_2 = L5_2.username
      if L10_2 == L11_2 then
        L10_2 = table
        L10_2 = L10_2.remove
        L11_2 = L6_2.followers
        L12_2 = L9_2
        L10_2(L11_2, L12_2)
      else
        L9_2 = L9_2 + 1
      end
    end
  else
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = L5_2.following
    L10_2 = L6_2.username
    L8_2(L9_2, L10_2)
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = L6_2.followers
    L10_2 = L5_2.username
    L8_2(L9_2, L10_2)
  end
  L8_2 = {}
  L9_2 = {}
  L9_2.query = "UPDATE okp_v_accounts SET following = ? WHERE username = ?"
  L10_2 = {}
  L11_2 = json
  L11_2 = L11_2.encode
  L12_2 = L5_2.following
  L11_2 = L11_2(L12_2)
  L12_2 = L5_2.username
  L10_2[1] = L11_2
  L10_2[2] = L12_2
  L9_2.values = L10_2
  L10_2 = {}
  L10_2.query = "UPDATE okp_v_accounts SET followers = ? WHERE username = ?"
  L11_2 = {}
  L12_2 = json
  L12_2 = L12_2.encode
  L13_2 = L6_2.followers
  L12_2 = L12_2(L13_2)
  L13_2 = L6_2.username
  L11_2[1] = L12_2
  L11_2[2] = L13_2
  L10_2.values = L11_2
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L10_2 = L5_2.username
  L9_2 = L7_1
  L9_2 = L9_2[L10_2]
  L10_2 = L5_2.following
  L9_2.following = L10_2
  L10_2 = L6_2.username
  L9_2 = L7_1
  L9_2 = L9_2[L10_2]
  L10_2 = L6_2.followers
  L9_2.followers = L10_2
  L9_2 = MySQL
  L9_2 = L9_2.transaction
  L9_2 = L9_2.await
  L10_2 = L8_2
  L9_2 = L9_2(L10_2)
  if L9_2 and "follow" == L7_2 then
    L10_2 = L5_1
    L11_2 = L5_2
    L12_2 = L6_2
    L10_2 = L10_2(L11_2, L12_2)
    if not L10_2 then
      L10_2 = L6_1
      L11_2 = L10_2
      L10_2 = L10_2.notifyAccount
      L12_2 = L6_2.username
      L13_2 = {}
      L14_2 = Locales
      L14_2 = L14_2.new_follower
      L13_2.title = L14_2
      L14_2 = Locales
      L14_2 = L14_2.started_following_you
      L15_2 = L14_2
      L14_2 = L14_2.format
      L16_2 = L5_2.username
      L14_2 = L14_2(L15_2, L16_2)
      L13_2.message = L14_2
      L10_2(L11_2, L12_2, L13_2)
    end
  end
  if L9_2 then
    L10_2 = {}
    L11_2 = L5_2.following
    L10_2.following = L11_2
    L11_2 = L6_2.followers
    L10_2.followers = L11_2
    if L10_2 then
      goto lbl_222
    end
  end
  L10_2 = false
  ::lbl_222::
  return L10_2
end
L12_1(L13_1, L14_1)
L12_1 = RegisterServerCallback
L13_1 = "v:getPostsByUser"
function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = MySQL
  L2_2 = L2_2.query
  L2_2 = L2_2.await
  L3_2 = "SELECT * FROM okp_v_posts WHERE author = ? ORDER BY timestamp DESC"
  L4_2 = {}
  L5_2 = A1_2
  L4_2[1] = L5_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L10_1
  L4_2 = L2_2
  return L3_2(L4_2)
end
L12_1(L13_1, L14_1)
L12_1 = RegisterServerCallback
L13_1 = "v:updateAvatar"
function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = Phones
  L3_2 = L2_2
  L2_2 = L2_2.getEquippedImei
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2 or L3_2
  if L2_2 then
    L3_2 = L8_1
    L3_2 = L3_2[L2_2]
  end
  if not L3_2 then
    L4_2 = false
    return L4_2
  end
  L4_2 = L7_1
  L4_2 = L4_2[L3_2]
  L5_2 = A1_2.url
  L4_2.avatar = L5_2
  L4_2 = MySQL
  L4_2 = L4_2.update
  L5_2 = "UPDATE okp_v_accounts SET avatar = ? WHERE username = ?"
  L6_2 = {}
  L7_2 = A1_2.url
  L8_2 = L3_2
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L4_2(L5_2, L6_2)
end
L12_1(L13_1, L14_1)
L12_1 = RegisterServerCallback
L13_1 = "v:updateBackground"
function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = Phones
  L3_2 = L2_2
  L2_2 = L2_2.getEquippedImei
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2 or L3_2
  if L2_2 then
    L3_2 = L8_1
    L3_2 = L3_2[L2_2]
  end
  if not L3_2 then
    L4_2 = false
    return L4_2
  end
  L4_2 = MySQL
  L4_2 = L4_2.update
  L5_2 = "UPDATE okp_v_accounts SET background = ? WHERE username = ?"
  L6_2 = {}
  L7_2 = A1_2.url
  L8_2 = L3_2
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L4_2(L5_2, L6_2)
end
L12_1(L13_1, L14_1)
L12_1 = RegisterServerCallback
L13_1 = "v:updateProfile"
function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = Phones
  L3_2 = L2_2
  L2_2 = L2_2.getEquippedImei
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2 or L3_2
  if L2_2 then
    L3_2 = L8_1
    L3_2 = L3_2[L2_2]
  end
  if not L3_2 then
    L4_2 = false
    return L4_2
  end
  L4_2 = "UPDATE okp_v_accounts SET "
  L5_2 = {}
  L6_2 = A1_2.avatar
  if L6_2 then
    L6_2 = L4_2
    L7_2 = "avatar = ?,"
    L6_2 = L6_2 .. L7_2
    L4_2 = L6_2
    L6_2 = table
    L6_2 = L6_2.insert
    L7_2 = L5_2
    L8_2 = A1_2.avatar
    L6_2(L7_2, L8_2)
  end
  L6_2 = A1_2.bio
  if L6_2 then
    L6_2 = L4_2
    L7_2 = "bio = ?,"
    L6_2 = L6_2 .. L7_2
    L4_2 = L6_2
    L6_2 = table
    L6_2 = L6_2.insert
    L7_2 = L5_2
    L8_2 = A1_2.bio
    L6_2(L7_2, L8_2)
  end
  L6_2 = A1_2.background
  if L6_2 then
    L6_2 = L4_2
    L7_2 = "background = ?,"
    L6_2 = L6_2 .. L7_2
    L4_2 = L6_2
    L6_2 = table
    L6_2 = L6_2.insert
    L7_2 = L5_2
    L8_2 = A1_2.background
    L6_2(L7_2, L8_2)
  end
  L6_2 = A1_2.name
  if L6_2 then
    L6_2 = L4_2
    L7_2 = "name = ?,"
    L6_2 = L6_2 .. L7_2
    L4_2 = L6_2
    L6_2 = table
    L6_2 = L6_2.insert
    L7_2 = L5_2
    L8_2 = A1_2.name
    L6_2(L7_2, L8_2)
  end
  L7_2 = L4_2
  L6_2 = L4_2.sub
  L8_2 = 1
  L9_2 = -2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L7_2 = " WHERE username = ?"
  L6_2 = L6_2 .. L7_2
  L4_2 = L6_2
  L6_2 = table
  L6_2 = L6_2.insert
  L7_2 = L5_2
  L8_2 = L3_2
  L6_2(L7_2, L8_2)
  L6_2 = MySQL
  L6_2 = L6_2.update
  L6_2 = L6_2.await
  L7_2 = L4_2
  L8_2 = L5_2
  L6_2(L7_2, L8_2)
  L6_2 = L7_1
  L6_2 = L6_2[L3_2]
  L7_2 = A1_2.avatar
  if not L7_2 then
    L7_2 = L7_1
    L7_2 = L7_2[L3_2]
    L7_2 = L7_2.avatar
  end
  L6_2.avatar = L7_2
  L6_2 = true
  return L6_2
end
L12_1(L13_1, L14_1)
L12_1 = RegisterServerCallback
L13_1 = "v:createChat"
function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = Phones
  L3_2 = L2_2
  L2_2 = L2_2.getEquippedImei
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2 or L3_2
  if L2_2 then
    L3_2 = L8_1
    L3_2 = L3_2[L2_2]
  end
  if L3_2 then
    L4_2 = A1_2
    if L4_2 then
      L4_2 = L4_2.partner
    end
    if L4_2 then
      L4_2 = A1_2
      if L4_2 then
        L4_2 = L4_2.message
      end
      if L4_2 then
        L5_2 = A1_2.partner
        L4_2 = L7_1
        L4_2 = L4_2[L5_2]
        if L4_2 then
          goto lbl_30
        end
      end
    end
  end
  L4_2 = false
  do return L4_2 end
  ::lbl_30::
  L4_2 = genUUID
  L4_2 = L4_2()
  L5_2 = genTimestamp
  L5_2 = L5_2()
  L6_2 = {}
  L7_2 = genUUID
  L7_2 = L7_2()
  L6_2.id = L7_2
  L6_2.chat_id = L4_2
  L6_2.author = L3_2
  L7_2 = A1_2.message
  L6_2.text = L7_2
  L6_2.timestamp = L5_2
  L6_2.app = "v"
  L7_2 = {}
  L8_2 = {}
  L8_2.query = "INSERT INTO okp_v_chats (id, author, partner, created_at) VALUES (?,?,?,?)"
  L9_2 = {}
  L10_2 = L4_2
  L11_2 = L3_2
  L12_2 = A1_2.partner
  L13_2 = L6_2.timestamp
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  L9_2[3] = L12_2
  L9_2[4] = L13_2
  L8_2.values = L9_2
  L9_2 = {}
  L9_2.query = "INSERT INTO okokphone_chat_messages (id, chat_id, author, text, timestamp) VALUES (?,?,?,?,?)"
  L10_2 = {}
  L11_2 = L6_2.id
  L12_2 = L6_2.chat_id
  L13_2 = L6_2.author
  L14_2 = L6_2.text
  L15_2 = L6_2.timestamp
  L10_2[1] = L11_2
  L10_2[2] = L12_2
  L10_2[3] = L13_2
  L10_2[4] = L14_2
  L10_2[5] = L15_2
  L9_2.values = L10_2
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L8_2 = MySQL
  L8_2 = L8_2.transaction
  L8_2 = L8_2.await
  L9_2 = L7_2
  L8_2 = L8_2(L9_2)
  if not L8_2 then
    L9_2 = false
    return L9_2
  end
  L9_2 = {}
  L9_2.id = L4_2
  L10_2 = A1_2.partner
  L9_2.partner = L10_2
  L10_2 = A1_2.message
  L9_2.lastMessage = L10_2
  return L9_2
end
L12_1(L13_1, L14_1)
L12_1 = RegisterServerCallback
L13_1 = "v:getChats"
function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = Phones
  L2_2 = L1_2
  L1_2 = L1_2.getEquippedImei
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_2 or L2_2
  if L1_2 then
    L2_2 = L8_1
    L2_2 = L2_2[L1_2]
  end
  if not L2_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = MySQL
  L3_2 = L3_2.query
  L3_2 = L3_2.await
  L4_2 = [[
            SELECT c.id, c.author, c.partner, m.text, m.timestamp
            FROM okp_v_chats c
            LEFT JOIN okokphone_chat_messages m ON m.chat_id = c.id
            WHERE (c.author = ? OR c.partner = ?)
            AND m.timestamp = (
                SELECT MAX(timestamp)
                FROM okokphone_chat_messages
                WHERE chat_id = c.id
            )
        ]]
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
        goto lbl_36
      end
    end
    L11_2 = L10_2.author
    ::lbl_36::
    L12_2 = #L4_2
    L12_2 = L12_2 + 1
    L13_2 = {}
    L14_2 = L10_2.text
    L13_2.lastMessage = L14_2
    L14_2 = L10_2.id
    L13_2.id = L14_2
    L13_2.partner = L11_2
    L14_2 = L10_2.timestamp
    L13_2.timestamp = L14_2
    L4_2[L12_2] = L13_2
  end
  return L4_2
end
L12_1(L13_1, L14_1)
L12_1 = RegisterServerCallback
L13_1 = "v:getMessages"
function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = MySQL
  L2_2 = L2_2.query
  L2_2 = L2_2.await
  L3_2 = "SELECT * FROM okokphone_chat_messages WHERE chat_id = ? ORDER BY timestamp DESC"
  L4_2 = {}
  L5_2 = A1_2
  L4_2[1] = L5_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2[1]
  L3_2 = L2_2 or L3_2
  if not L3_2 or not L2_2 then
    L3_2 = false
  end
  return L3_2
end
L12_1(L13_1, L14_1)
L12_1 = RegisterServerCallback
L13_1 = "v:sendMessage"
function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L2_2 = Phones
  L3_2 = L2_2
  L2_2 = L2_2.getEquippedImei
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2 or L3_2
  if L2_2 then
    L3_2 = L8_1
    L3_2 = L3_2[L2_2]
  end
  if not L3_2 then
    L4_2 = false
    return L4_2
  end
  L4_2 = MySQL
  L4_2 = L4_2.prepare
  L4_2 = L4_2.await
  L5_2 = "SELECT author, partner FROM okp_v_chats WHERE id = ?"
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
      goto lbl_32
    end
  end
  L5_2 = L4_2.author
  ::lbl_32::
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
  L7_2 = L7_2.await
  L8_2 = "INSERT INTO okokphone_chat_messages (app, id, chat_id, author, text, media_type, media_src, audio, gps, timestamp) VALUES (?,?,?,?,?,?,?,?,?,?)"
  L9_2 = {}
  L10_2 = "v"
  L11_2 = L6_2.id
  L12_2 = A1_2.chatId
  L13_2 = L3_2
  L14_2 = L6_2.text
  L15_2 = L6_2.media_type
  L16_2 = L6_2.media_src
  L17_2 = L6_2.audio
  L18_2 = L6_2.gps
  if L18_2 then
    L18_2 = json
    L18_2 = L18_2.encode
    L19_2 = L6_2.gps
    L18_2 = L18_2(L19_2)
    if L18_2 then
      goto lbl_82
    end
  end
  L18_2 = nil
  ::lbl_82::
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
  L8_2 = A1_2.chatId
  L7_2 = L9_1
  L7_2 = L7_2[L8_2]
  L7_2 = L7_2[L5_2]
  if L7_2 then
    L7_2 = triggerClientEvent
    L8_2 = "v:receiveMessage"
    L10_2 = A1_2.chatId
    L9_2 = L9_1
    L9_2 = L9_2[L10_2]
    L9_2 = L9_2[L5_2]
    L10_2 = {}
    L11_2 = A1_2.chatId
    L10_2.id = L11_2
    L10_2.message = L6_2
    L7_2(L8_2, L9_2, L10_2)
  else
    L7_2 = L6_1
    L8_2 = L7_2
    L7_2 = L7_2.notifyAccount
    L9_2 = L5_2
    L10_2 = {}
    L10_2.title = L3_2
    L11_2 = L6_2.text
    L10_2.message = L11_2
    L7_2(L8_2, L9_2, L10_2)
  end
  L7_2 = true
  return L7_2
end
L12_1(L13_1, L14_1)
L12_1 = RegisterServerCallback
L13_1 = "v:getShorts"
function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.latest
  if L2_2 then
    L2_2 = MySQL
    L2_2 = L2_2.query
    L2_2 = L2_2.await
    L3_2 = "SELECT * FROM okp_v_shorts ORDER BY created_at DESC LIMIT 10"
    L2_2 = L2_2(L3_2)
    L3_2 = L11_1
    L4_2 = L2_2
    return L3_2(L4_2)
  end
  L2_2 = A1_2.startFromId
  if L2_2 then
    L2_2 = MySQL
    L2_2 = L2_2.query
    L2_2 = L2_2.await
    L3_2 = "SELECT * FROM okp_v_shorts WHERE created_at < (SELECT created_at FROM okp_v_posts WHERE id = ?)  ORDER BY created_at DESC LIMIT 10"
    L4_2 = {}
    L5_2 = A1_2.startFromId
    L4_2[1] = L5_2
    L2_2 = L2_2(L3_2, L4_2)
    L3_2 = L11_1
    L4_2 = L2_2
    return L3_2(L4_2)
  end
  L2_2 = {}
  return L2_2
end
L12_1(L13_1, L14_1)
L12_1 = RegisterServerCallback
L13_1 = "v:getComments"
function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = MySQL
  L2_2 = L2_2.query
  L2_2 = L2_2.await
  L3_2 = "SELECT * FROM okp_v_comments WHERE post_id = ? ORDER BY created_at DESC"
  L4_2 = {}
  L5_2 = A1_2
  L4_2[1] = L5_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = ipairs
  L4_2 = L2_2
  L3_2, L4_2, L5_2, L6_2 = L3_2(L4_2)
  for L7_2, L8_2 in L3_2, L4_2, L5_2, L6_2 do
    L9_2 = json
    L9_2 = L9_2.decode
    L10_2 = L8_2.likes
    L9_2 = L9_2(L10_2)
    L8_2.likes = L9_2
  end
  return L2_2
end
L12_1(L13_1, L14_1)
L12_1 = RegisterServerCallback
L13_1 = "v:likeComment"
function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = Phones
  L3_2 = L2_2
  L2_2 = L2_2.getEquippedImei
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2 or L3_2
  if L2_2 then
    L3_2 = L8_1
    L3_2 = L3_2[L2_2]
  end
  if not L3_2 then
    return
  end
  L4_2 = MySQL
  L4_2 = L4_2.prepare
  L4_2 = L4_2.await
  L5_2 = "SELECT likes FROM okp_v_comments WHERE id = ? LIMIT 1"
  L6_2 = {}
  L7_2 = A1_2
  L6_2[1] = L7_2
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    return
  end
  L5_2 = json
  L5_2 = L5_2.decode
  L6_2 = L4_2
  L5_2 = L5_2(L6_2)
  L6_2 = {}
  L7_2 = #L5_2
  L8_2 = ipairs
  L9_2 = L5_2
  L8_2, L9_2, L10_2, L11_2 = L8_2(L9_2)
  for L12_2, L13_2 in L8_2, L9_2, L10_2, L11_2 do
    if L13_2 ~= L3_2 then
      L14_2 = table
      L14_2 = L14_2.insert
      L15_2 = L6_2
      L16_2 = L13_2
      L14_2(L15_2, L16_2)
    end
  end
  L8_2 = #L6_2
  if L7_2 == L8_2 then
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = L6_2
    L10_2 = L3_2
    L8_2(L9_2, L10_2)
  end
  L8_2 = MySQL
  L8_2 = L8_2.prepare
  L8_2 = L8_2.await
  L9_2 = "UPDATE okp_v_comments SET likes = ? WHERE id = ?"
  L10_2 = {}
  L11_2 = json
  L11_2 = L11_2.encode
  L12_2 = L6_2
  L11_2 = L11_2(L12_2)
  L12_2 = A1_2
  L10_2[1] = L11_2
  L10_2[2] = L12_2
  L8_2(L9_2, L10_2)
  return L6_2
end
L12_1(L13_1, L14_1)
L12_1 = RegisterServerCallback
L13_1 = "v:createComment"
function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = Phones
  L3_2 = L2_2
  L2_2 = L2_2.getEquippedImei
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2 or L3_2
  if L2_2 then
    L3_2 = L8_1
    L3_2 = L3_2[L2_2]
  end
  if not L3_2 then
    L4_2 = false
    return L4_2
  end
  L4_2 = {}
  L5_2 = genUUID
  L5_2 = L5_2()
  L4_2.id = L5_2
  L4_2.author = L3_2
  L5_2 = {}
  L4_2.likes = L5_2
  L5_2 = A1_2.text
  L4_2.text = L5_2
  L5_2 = A1_2.postId
  L4_2.post_id = L5_2
  L5_2 = genTimestamp
  L5_2 = L5_2()
  L4_2.created_at = L5_2
  L5_2 = MySQL
  L5_2 = L5_2.prepare
  L5_2 = L5_2.await
  L6_2 = "INSERT INTO okp_v_comments (id, author, text, likes, post_id, created_at) VALUES (?,?,?,?,?,?)"
  L7_2 = {}
  L8_2 = L4_2.id
  L9_2 = L4_2.author
  L10_2 = L4_2.text
  L11_2 = json
  L11_2 = L11_2.encode
  L12_2 = L4_2.likes
  L11_2 = L11_2(L12_2)
  L12_2 = L4_2.post_id
  L13_2 = L4_2.created_at
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L7_2[3] = L10_2
  L7_2[4] = L11_2
  L7_2[5] = L12_2
  L7_2[6] = L13_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = CreateThread
  function L7_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
    L0_3 = MySQL
    L0_3 = L0_3.prepare
    L0_3 = L0_3.await
    L1_3 = "SELECT author FROM okp_v_posts WHERE id = ? LIMIT 1"
    L2_3 = {}
    L3_3 = A1_2.postId
    L2_3[1] = L3_3
    L0_3 = L0_3(L1_3, L2_3)
    L1_3 = L3_2
    if L0_3 ~= L1_3 then
      L1_3 = L6_1
      L2_3 = L1_3
      L1_3 = L1_3.notifyAccount
      L3_3 = L0_3
      L4_3 = {}
      L5_3 = L3_2
      L4_3.title = L5_3
      L5_3 = Locales
      L5_3 = L5_3.commented_on_your_post
      L4_3.message = L5_3
      L1_3(L2_3, L3_3, L4_3)
    end
  end
  L6_2(L7_2)
  if L5_2 then
    L6_2 = L4_2.id
    if L6_2 then
      goto lbl_55
    end
  end
  L6_2 = false
  ::lbl_55::
  return L6_2
end
L12_1(L13_1, L14_1)
L12_1 = RegisterServerCallback
L13_1 = "v:createDM"
function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = Phones
  L3_2 = L2_2
  L2_2 = L2_2.getEquippedImei
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2 or L3_2
  if L2_2 then
    L3_2 = L8_1
    L3_2 = L3_2[L2_2]
  end
  if L3_2 then
    L5_2 = A1_2.target
    L4_2 = L7_1
    L4_2 = L4_2[L5_2]
    if L4_2 then
      L4_2 = A1_2.text
      if L4_2 then
        goto lbl_21
      end
    end
  end
  L4_2 = false
  do return L4_2 end
  ::lbl_21::
  L4_2 = MySQL
  L4_2 = L4_2.prepare
  L4_2 = L4_2.await
  L5_2 = "SELECT id FROM okp_v_chats WHERE (author = ? AND partner = ?) OR (author = ? AND partner = ?)  LIMIT 1"
  L6_2 = {}
  L7_2 = L3_2
  L8_2 = A1_2.target
  L9_2 = A1_2.target
  L10_2 = L3_2
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L6_2[3] = L9_2
  L6_2[4] = L10_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L5_2 = true
    return L5_2
  end
  L5_2 = genUUID
  L5_2 = L5_2()
  L6_2 = genTimestamp
  L6_2 = L6_2()
  L7_2 = {}
  L8_2 = genUUID
  L8_2 = L8_2()
  L7_2.id = L8_2
  L7_2.chat_id = L5_2
  L7_2.author = L3_2
  L8_2 = A1_2.text
  L7_2.text = L8_2
  L7_2.timestamp = L6_2
  L8_2 = {}
  L9_2 = {}
  L9_2.query = "INSERT INTO okp_v_chats (id, author, partner, created_at) VALUES (?,?,?,?)"
  L10_2 = {}
  L11_2 = L5_2
  L12_2 = L3_2
  L13_2 = A1_2.target
  L14_2 = L6_2
  L10_2[1] = L11_2
  L10_2[2] = L12_2
  L10_2[3] = L13_2
  L10_2[4] = L14_2
  L9_2.values = L10_2
  L10_2 = {}
  L10_2.query = "INSERT INTO okokphone_chat_messages (id, chat_id, author, text, timestamp) VALUES (?,?,?,?,?)"
  L11_2 = {}
  L12_2 = L7_2.id
  L13_2 = L7_2.chat_id
  L14_2 = L7_2.author
  L15_2 = L7_2.text
  L16_2 = L6_2
  L11_2[1] = L12_2
  L11_2[2] = L13_2
  L11_2[3] = L14_2
  L11_2[4] = L15_2
  L11_2[5] = L16_2
  L10_2.values = L11_2
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L9_2 = MySQL
  L9_2 = L9_2.transaction
  L9_2 = L9_2.await
  L10_2 = L8_2
  L9_2 = L9_2(L10_2)
  if L9_2 then
    L10_2 = L6_1.users
    L11_2 = A1_2.target
    L10_2 = L10_2[L11_2]
    if L10_2 then
      L10_2 = L10_2.imei
    end
    if L10_2 then
      L11_2 = Phones
      L12_2 = L11_2
      L11_2 = L11_2.pushNotifyViaImei
      L13_2 = L10_2
      L14_2 = {}
      L14_2.app = "v"
      L14_2.title = L3_2
      L15_2 = A1_2.text
      L14_2.message = L15_2
      L14_2.type = "normal"
      L11_2(L12_2, L13_2, L14_2)
    end
  end
  return L9_2
end
L12_1(L13_1, L14_1)
L12_1 = RegisterServerCallback
L13_1 = "v:createShort"
function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = Phones
  L3_2 = L2_2
  L2_2 = L2_2.getEquippedImei
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2 or L3_2
  if L2_2 then
    L3_2 = L8_1
    L3_2 = L3_2[L2_2]
  end
  if not L3_2 then
    L4_2 = false
    return L4_2
  end
  L4_2 = {}
  L4_2.author = L3_2
  L5_2 = genUUID
  L5_2 = L5_2()
  L4_2.id = L5_2
  L4_2.comments = 0
  L5_2 = A1_2.src
  L4_2.src = L5_2
  L5_2 = getTimeMs
  L5_2 = L5_2()
  L4_2.created_at = L5_2
  L5_2 = {}
  L4_2.likes = L5_2
  L5_2 = A1_2.title
  L4_2.title = L5_2
  L5_2 = A1_2.description
  if not L5_2 then
    L5_2 = ""
  end
  L4_2.description = L5_2
  L5_2 = MySQL
  L5_2 = L5_2.prepare
  L5_2 = L5_2.await
  L6_2 = "INSERT INTO okp_v_shorts (id,author, title, description, likes, comments, src, created_at) VALUES (?,?,?,?,?,?,?,?)"
  L7_2 = {}
  L8_2 = L4_2.id
  L9_2 = L4_2.author
  L10_2 = L4_2.title
  L11_2 = L4_2.description
  L12_2 = json
  L12_2 = L12_2.encode
  L13_2 = L4_2.likes
  L12_2 = L12_2(L13_2)
  L13_2 = L4_2.comments
  L14_2 = L4_2.src
  L15_2 = genTimestamp
  L15_2 = L15_2()
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L7_2[3] = L10_2
  L7_2[4] = L11_2
  L7_2[5] = L12_2
  L7_2[6] = L13_2
  L7_2[7] = L14_2
  L7_2[8] = L15_2
  L5_2(L6_2, L7_2)
  L5_2 = L6_1
  L6_2 = L5_2
  L5_2 = L5_2.notifyFollowers
  L7_2 = L3_2
  L8_2 = {}
  L9_2 = Locales
  L9_2 = L9_2.posted_a_new_video
  L10_2 = L9_2
  L9_2 = L9_2.format
  L11_2 = L3_2
  L9_2 = L9_2(L10_2, L11_2)
  L8_2.message = L9_2
  L9_2 = L4_2.title
  L8_2.title = L9_2
  L5_2(L6_2, L7_2, L8_2)
  return L4_2
end
L12_1(L13_1, L14_1)
L12_1 = RegisterServerCallback
L13_1 = "v:getPostsBySearch"
function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = "%"
  L3_2 = A1_2
  L4_2 = "%"
  L2_2 = L2_2 .. L3_2 .. L4_2
  L3_2 = "SELECT * FROM okp_v_posts WHERE text LIKE '%s' OR author LIKE '%s' ORDER BY timestamp DESC"
  L4_2 = L3_2
  L3_2 = L3_2.format
  L5_2 = L2_2
  L6_2 = L2_2
  L7_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  L4_2 = MySQL
  L4_2 = L4_2.query
  L4_2 = L4_2.await
  L5_2 = L3_2
  L4_2 = L4_2(L5_2)
  L5_2 = L10_1
  L6_2 = L4_2
  return L5_2(L6_2)
end
L12_1(L13_1, L14_1)
L12_1 = {}
L12_1.post = "okp_v_posts"
L12_1.short = "okp_v_shorts"
L12_1.comment = "okp_v_comments"
L13_1 = RegisterServerCallback
L14_1 = "v:deleteContent"
function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = Phones
  L3_2 = L2_2
  L2_2 = L2_2.getEquippedImei
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2 or L3_2
  if L2_2 then
    L3_2 = L8_1
    L3_2 = L3_2[L2_2]
  end
  if not L3_2 then
    L4_2 = false
    return L4_2
  end
  L4_2 = A1_2
  if L4_2 then
    L4_2 = L4_2.type
  end
  L5_2 = L12_1
  L4_2 = L5_2[L4_2]
  if not L4_2 then
    L4_2 = false
    return L4_2
  end
  L4_2 = L7_1
  L4_2 = L4_2[L3_2]
  if L4_2 then
    L4_2 = L4_2.moderator
  end
  if L4_2 then
    L4_2 = "DELETE FROM `%s` WHERE id = '%s'"
    L5_2 = L4_2
    L4_2 = L4_2.format
    L7_2 = A1_2.type
    L6_2 = L12_1
    L6_2 = L6_2[L7_2]
    L7_2 = A1_2.id
    L4_2 = L4_2(L5_2, L6_2, L7_2)
    L5_2 = MySQL
    L5_2 = L5_2.prepare
    L5_2 = L5_2.await
    L6_2 = L4_2
    L5_2(L6_2)
  else
    L4_2 = "DELETE FROM `%s` WHERE id = '%s' AND author = ?"
    L5_2 = L4_2
    L4_2 = L4_2.format
    L7_2 = A1_2.type
    L6_2 = L12_1
    L6_2 = L6_2[L7_2]
    L7_2 = A1_2.id
    L4_2 = L4_2(L5_2, L6_2, L7_2)
    L5_2 = MySQL
    L5_2 = L5_2.prepare
    L5_2 = L5_2.await
    L6_2 = L4_2
    L7_2 = {}
    L8_2 = L3_2
    L7_2[1] = L8_2
    L5_2(L6_2, L7_2)
  end
  L4_2 = true
  return L4_2
end
L13_1(L14_1, L15_1)
L13_1 = RegisterServerCallback
L14_1 = "v:donate"
function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = A1_2.amount
  if L2_2 <= 0 then
    L2_2 = false
    return L2_2
  end
  L2_2 = Phones
  L3_2 = L2_2
  L2_2 = L2_2.getEquippedImei
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2 or L3_2
  if L2_2 then
    L3_2 = L8_1
    L3_2 = L3_2[L2_2]
  end
  if not L3_2 then
    L4_2 = false
    return L4_2
  end
  L4_2 = exports
  L5_2 = ResourceName
  L4_2 = L4_2[L5_2]
  L5_2 = L4_2
  L4_2 = L4_2.livestreamGetStreamId
  L6_2 = A0_2
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    L5_2 = false
    return L5_2
  end
  L5_2 = exports
  L6_2 = ResourceName
  L5_2 = L5_2[L6_2]
  L6_2 = L5_2
  L5_2 = L5_2.livestreamGetStreamer
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = Utils
  L7_2 = L6_2
  L6_2 = L6_2.getPlayerObject
  L8_2 = A0_2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = Utils
  L8_2 = L7_2
  L7_2 = L7_2.getPlayerObject
  L9_2 = L5_2
  L7_2 = L7_2(L8_2, L9_2)
  if not L7_2 or not L6_2 then
    L8_2 = false
    return L8_2
  end
  if L6_2 then
    L8_2 = Utils
    L9_2 = L8_2
    L8_2 = L8_2.getAccountMoney
    L10_2 = "bank"
    L11_2 = L6_2
    L8_2 = L8_2(L9_2, L10_2, L11_2)
    if L8_2 then
      goto lbl_58
    end
  end
  L8_2 = 0
  ::lbl_58::
  L9_2 = A1_2.amount
  if L8_2 < L9_2 then
    L9_2 = false
    return L9_2
  end
  L9_2 = Utils
  L10_2 = L9_2
  L9_2 = L9_2.removeAccountMoney
  L11_2 = "bank"
  L12_2 = A1_2.amount
  L13_2 = L6_2
  L9_2(L10_2, L11_2, L12_2, L13_2)
  L9_2 = Utils
  L10_2 = L9_2
  L9_2 = L9_2.addAccountMoney
  L11_2 = "bank"
  L12_2 = A1_2.amount
  L13_2 = L7_2
  L9_2(L10_2, L11_2, L12_2, L13_2)
  L9_2 = TriggerEvent
  L10_2 = "okokPhone:Server:livestream:addDonation"
  L11_2 = L4_2
  L12_2 = L3_2
  L13_2 = A1_2.amount
  L14_2 = A1_2.message
  L9_2(L10_2, L11_2, L12_2, L13_2, L14_2)
  L9_2 = true
  return L9_2
end
L13_1(L14_1, L15_1)
L13_1 = AddEventHandler
L14_1 = "okokPhone:Server:PhoneEquipped"
function L15_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2
  L4_2 = L8_1
  L4_2 = L4_2[A1_2]
  if not L4_2 then
    return
  end
  L5_2 = L6_1.users
  L6_2 = {}
  L6_2.src = A0_2
  L6_2.imei = A1_2
  L6_2.phoneNumber = A2_2
  L5_2[L4_2] = L6_2
end
L13_1(L14_1, L15_1)
L13_1 = AddEventHandler
L14_1 = "onPlayerDropped"
function L15_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L0_2 = tonumber
  L1_2 = source
  L0_2 = L0_2(L1_2)
  L1_2 = pairs
  L2_2 = L6_1.users
  L1_2, L2_2, L3_2, L4_2 = L1_2(L2_2)
  for L5_2, L6_2 in L1_2, L2_2, L3_2, L4_2 do
    L7_2 = L6_2.src
    if L7_2 == L0_2 then
      L7_2 = L6_1.users
      L7_2[L5_2] = nil
    end
  end
  L1_2 = pairs
  L2_2 = L9_1
  L1_2, L2_2, L3_2, L4_2 = L1_2(L2_2)
  for L5_2, L6_2 in L1_2, L2_2, L3_2, L4_2 do
    L7_2 = pairs
    L8_2 = L6_2
    L7_2, L8_2, L9_2, L10_2 = L7_2(L8_2)
    for L11_2, L12_2 in L7_2, L8_2, L9_2, L10_2 do
      if L12_2 == L0_2 then
        L13_2 = L9_1
        L13_2 = L13_2[L5_2]
        L13_2[L11_2] = nil
      end
    end
  end
end
L13_1(L14_1, L15_1)
L13_1 = [[
CREATE TABLE IF NOT EXISTS `okp_v_stories` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `username` varchar(50) NOT NULL,
  `media_src` text NOT NULL,
  `media_type` varchar(50) NOT NULL,
  `caption` varchar(255) DEFAULT NULL,
  `metadata` longtext DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT curtime(),
  `expires_at` datetime NOT NULL DEFAULT curtime(),
  PRIMARY KEY (`id`),
  KEY `username` (`username`),
  CONSTRAINT `FK_okp_v_stories_okp_v_accounts` FOREIGN KEY (`username`) REFERENCES `okp_v_accounts` (`username`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
]]
L14_1 = [[
CREATE TABLE IF NOT EXISTS `okp_v_story_likes` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `story_id` int(10) unsigned NOT NULL,
  `username` varchar(50) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT curtime(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_story_like` (`story_id`, `username`),
  KEY `username` (`username`),
  CONSTRAINT `FK_okp_v_story_likes_stories` FOREIGN KEY (`story_id`) REFERENCES `okp_v_stories` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `FK_okp_v_story_likes_accounts` FOREIGN KEY (`username`) REFERENCES `okp_v_accounts` (`username`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
]]
L15_1 = MySQL
L15_1 = L15_1.ready
function L16_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2
  L0_2 = MySQL
  L0_2 = L0_2.query
  L0_2 = L0_2.await
  L1_2 = "ALTER TABLE okp_v_accounts ADD COLUMN IF NOT EXISTS creator_license VARCHAR(255) DEFAULT NULL"
  L0_2(L1_2)
  L0_2 = pcall
  L1_2 = MySQL
  L1_2 = L1_2.scalar
  L1_2 = L1_2.await
  L2_2 = "SELECT 1 FROM okp_v_stories LIMIT 1"
  L0_2 = L0_2(L1_2, L2_2)
  if not L0_2 then
    L1_2 = MySQL
    L1_2 = L1_2.query
    L1_2 = L1_2.await
    L2_2 = L13_1
    L1_2(L2_2)
  end
  L1_2 = pcall
  L2_2 = MySQL
  L2_2 = L2_2.scalar
  L2_2 = L2_2.await
  L3_2 = "SELECT 1 FROM okp_v_story_likes LIMIT 1"
  L1_2 = L1_2(L2_2, L3_2)
  if not L1_2 then
    L2_2 = MySQL
    L2_2 = L2_2.query
    L2_2 = L2_2.await
    L3_2 = L14_1
    L2_2(L3_2)
  end
  L2_2 = MySQL
  L2_2 = L2_2.rawExecute
  L3_2 = "SELECT * FROM okp_v_accounts"
  function L4_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3
    L1_3 = ipairs
    L2_3 = A0_3
    L1_3, L2_3, L3_3, L4_3 = L1_3(L2_3)
    for L5_3, L6_3 in L1_3, L2_3, L3_3, L4_3 do
      L7_3 = L6_3.username
      L8_3 = L7_3
      L7_3 = L7_3.lower
      L7_3 = L7_3(L8_3)
      L6_3.username = L7_3
      L8_3 = L6_3.username
      L7_3 = L7_1
      L9_3 = {}
      L10_3 = L6_3.username
      L9_3.username = L10_3
      L10_3 = L6_3.name
      L9_3.name = L10_3
      L10_3 = L6_3.avatar
      L9_3.avatar = L10_3
      L10_3 = L6_3.bio
      L9_3.bio = L10_3
      L10_3 = L6_3.created_at
      L9_3.created_at = L10_3
      L10_3 = L6_3.verified
      L10_3 = 1 == L10_3
      L9_3.verified = L10_3
      L10_3 = L6_3.moderator
      L10_3 = 1 == L10_3
      L9_3.moderator = L10_3
      L10_3 = json
      L10_3 = L10_3.decode
      L11_3 = L6_3.followers
      L10_3 = L10_3(L11_3)
      L9_3.followers = L10_3
      L10_3 = json
      L10_3 = L10_3.decode
      L11_3 = L6_3.following
      L10_3 = L10_3(L11_3)
      L9_3.following = L10_3
      L7_3[L8_3] = L9_3
    end
  end
  L2_2(L3_2, L4_2)
  L2_2 = GetResourceKvpString
  L3_2 = "v:loggedIn"
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = json
    L3_2 = L3_2.decode
    L4_2 = L2_2
    L3_2 = L3_2(L4_2)
    L8_1 = L3_2
  end
  L3_2 = pcall
  function L4_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = Config
    L0_3 = L0_3.V
    L0_3 = L0_3.post_length
    if L0_3 then
      L0_3 = MySQL
      L0_3 = L0_3.query
      L0_3 = L0_3.await
      L1_3 = "ALTER TABLE okp_v_posts MODIFY COLUMN `text` VARCHAR("
      L2_3 = Config
      L2_3 = L2_3.V
      L2_3 = L2_3.post_length
      L3_3 = ")"
      L1_3 = L1_3 .. L2_3 .. L3_3
      L0_3(L1_3)
    end
  end
  L3_2(L4_2)
  L3_2 = MySQL
  L3_2 = L3_2.query
  L4_2 = "DELETE FROM okp_v_stories WHERE curtime() > expires_at"
  L3_2(L4_2)
  L3_2 = SetInterval
  function L4_2()
    local L0_3, L1_3
    L0_3 = MySQL
    L0_3 = L0_3.query
    L1_3 = "DELETE FROM okp_v_stories WHERE curtime() > expires_at"
    L0_3(L1_3)
  end
  L5_2 = 108000000
  L3_2(L4_2, L5_2)
end
L15_1(L16_1)
L15_1 = AddEventHandler
L16_1 = "okokPhone:Server:livestream:streamStarted"
function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = MySQL
  L1_2 = L1_2.prepare
  L1_2 = L1_2.await
  L2_2 = "SELECT followers FROM okp_v_accounts WHERE username = ? LIMIT 1"
  L3_2 = {}
  L4_2 = A0_2.username
  L3_2[1] = L4_2
  L1_2 = L1_2(L2_2, L3_2)
  if not L1_2 then
    return
  end
  L2_2 = json
  L2_2 = L2_2.decode
  L3_2 = L1_2
  L2_2 = L2_2(L3_2)
  L1_2 = L2_2
  L2_2 = ipairs
  L3_2 = L1_2
  L2_2, L3_2, L4_2, L5_2 = L2_2(L3_2)
  for L6_2, L7_2 in L2_2, L3_2, L4_2, L5_2 do
    L8_2 = L6_1
    L9_2 = L8_2
    L8_2 = L8_2.notifyAccount
    L10_2 = L7_2
    L11_2 = {}
    L12_2 = Locales
    L12_2 = L12_2.livestream_alert
    L11_2.title = L12_2
    L12_2 = Locales
    L12_2 = L12_2.is_now_livestreaming
    L13_2 = L12_2
    L12_2 = L12_2.format
    L14_2 = A0_2.username
    L12_2 = L12_2(L13_2, L14_2)
    L11_2.message = L12_2
    L8_2(L9_2, L10_2, L11_2)
  end
end
L15_1(L16_1, L17_1)
L15_1 = exports
L16_1 = "v:getUsernameFromSource"
function L17_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = Phones
  L2_2 = L1_2
  L1_2 = L1_2.getEquippedImei
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_2 or L2_2
  if L1_2 then
    L2_2 = L8_1
    L2_2 = L2_2[L1_2]
  end
  return L2_2
end
L15_1(L16_1, L17_1)
