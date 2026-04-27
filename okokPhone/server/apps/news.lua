local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = Config
L0_1 = L0_1.News
function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = IsPlayerAceAllowed
  L3_2 = tostring
  L4_2 = A0_2
  L3_2 = L3_2(L4_2)
  L4_2 = L0_1.ace_permission
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L2_2 = true
    return L2_2
  end
  L2_2 = Utils
  L3_2 = L2_2
  L2_2 = L2_2.getPlayerJobInfo
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = ipairs
  L4_2 = L0_1.whitelisted_jobs
  L3_2, L4_2, L5_2, L6_2 = L3_2(L4_2)
  for L7_2, L8_2 in L3_2, L4_2, L5_2, L6_2 do
    L9_2 = L2_2.name
    if L9_2 == L8_2 then
      L9_2 = true
      return L9_2
    end
  end
  L3_2 = false
  return L3_2
end
function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = MySQL
  L1_2 = L1_2.prepare
  L1_2 = L1_2.await
  L2_2 = "INSERT INTO okp_news_articles (featured, important, title, body, author) VALUES (?,?,?,?,?)"
  L3_2 = {}
  L4_2 = A0_2.featured
  if L4_2 then
    L4_2 = 1
    if L4_2 then
      goto lbl_14
    end
  end
  L4_2 = 0
  ::lbl_14::
  L5_2 = A0_2.important
  if L5_2 then
    L5_2 = 1
    if L5_2 then
      goto lbl_21
    end
  end
  L5_2 = 0
  ::lbl_21::
  L6_2 = A0_2.title
  L7_2 = A0_2.body
  L8_2 = A0_2.author
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L3_2[3] = L6_2
  L3_2[4] = L7_2
  L3_2[5] = L8_2
  L1_2(L2_2, L3_2)
end
createArticle = L2_1
L2_1 = RegisterServerCallback
L3_1 = "news:isReporter"
function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = Utils
  L2_2 = L1_2
  L1_2 = L1_2.getPlayerObject
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  if not L1_2 then
    L2_2 = false
    return L2_2
  end
  L2_2 = L1_1
  L3_2 = A0_2
  L4_2 = L1_2
  return L2_2(L3_2, L4_2)
end
L2_1(L3_1, L4_1)
L2_1 = RegisterServerCallback
L3_1 = "news:getArticles"
function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A1_2.from
  L3_2 = type
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  if "number" ~= L3_2 then
    return
  end
  L3_2 = "SELECT * FROM okp_news_articles order by id DESC LIMIT 20"
  L4_2 = "SELECT * FROM okp_news_articles WHERE id < %s ORDER BY id DESC LIMIT 5"
  L5_2 = L4_2
  L4_2 = L4_2.format
  L6_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = MySQL
  L5_2 = L5_2.query
  L5_2 = L5_2.await
  L6_2 = L3_2 or L6_2
  if 0 ~= L2_2 or not L3_2 then
    L6_2 = L4_2
  end
  L5_2 = L5_2(L6_2)
  return L5_2
end
L2_1(L3_1, L4_1)
L2_1 = RegisterServerCallback
L3_1 = "news:getImportantArticles"
function L4_1()
  local L0_2, L1_2
  L0_2 = MySQL
  L0_2 = L0_2.query
  L0_2 = L0_2.await
  L1_2 = "SELECT * FROM okp_news_articles WHERE important = 1 ORDER BY id DESC"
  return L0_2(L1_2)
end
L2_1(L3_1, L4_1)
L2_1 = RegisterServerCallback
L3_1 = "news:createArticle"
function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = Utils
  L3_2 = L2_2
  L2_2 = L2_2.getPlayerObject
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2 or L3_2
  if L2_2 then
    L3_2 = Utils
    L4_2 = L3_2
    L3_2 = L3_2.getCharacterName
    L5_2 = L2_2
    L3_2 = L3_2(L4_2, L5_2)
  end
  if not L2_2 then
    L4_2 = false
    return L4_2
  end
  L4_2 = L1_1
  L5_2 = A0_2
  L6_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 or not L3_2 then
    L4_2 = false
    return L4_2
  end
  L4_2 = MySQL
  L4_2 = L4_2.insert
  L4_2 = L4_2.await
  L5_2 = "INSERT INTO okp_news_articles (featured, important, title, body, author) VALUES (?,?,?,?,?)"
  L6_2 = {}
  L7_2 = A1_2.featured
  if L7_2 then
    L7_2 = 1
    if L7_2 then
      goto lbl_38
    end
  end
  L7_2 = 0
  ::lbl_38::
  L8_2 = A1_2.important
  if L8_2 then
    L8_2 = 1
    if L8_2 then
      goto lbl_45
    end
  end
  L8_2 = 0
  ::lbl_45::
  L9_2 = A1_2.title
  L10_2 = A1_2.body
  L11_2 = L3_2
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L6_2[3] = L9_2
  L6_2[4] = L10_2
  L6_2[5] = L11_2
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    L5_2 = false
    return L5_2
  end
  L5_2 = {}
  L5_2.id = L4_2
  L6_2 = A1_2.featured
  L5_2.featured = L6_2
  L6_2 = A1_2.important
  L5_2.important = L6_2
  L6_2 = A1_2.title
  L5_2.title = L6_2
  L6_2 = A1_2.body
  L5_2.body = L6_2
  L5_2.author = L3_2
  L6_2 = os
  L6_2 = L6_2.time
  L6_2 = L6_2()
  L6_2 = L6_2 * 1000
  L5_2.created_at = L6_2
  L6_2 = CreateThread
  function L7_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3
    L0_3 = pairs
    L1_3 = Phones
    L1_3 = L1_3.equipped
    L0_3, L1_3, L2_3, L3_3 = L0_3(L1_3)
    for L4_3, L5_3 in L0_3, L1_3, L2_3, L3_3 do
      L6_3 = L5_3.src
      L7_3 = A0_2
      if L6_3 ~= L7_3 then
        L6_3 = Phones
        L7_3 = L6_3
        L6_3 = L6_3.pushNotifyViaImei
        L8_3 = L5_3.imei
        L9_3 = {}
        L9_3.app = "news"
        L10_3 = Locales
        L10_3 = L10_3.new_article
        L9_3.title = L10_3
        L10_3 = A1_2.title
        L9_3.message = L10_3
        L6_3(L7_3, L8_3, L9_3)
      end
    end
  end
  L6_2(L7_2)
  return L5_2
end
L2_1(L3_1, L4_1)
L2_1 = RegisterServerCallback
L3_1 = "news:deleteArticle"
function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = Utils
  L3_2 = L2_2
  L2_2 = L2_2.getPlayerObject
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = L1_1
  L4_2 = A0_2
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L4_2 = false
    return L4_2
  end
  L4_2 = MySQL
  L4_2 = L4_2.prepare
  L4_2 = L4_2.await
  L5_2 = "DELETE FROM okp_news_articles WHERE id = ?"
  L6_2 = {}
  L7_2 = A1_2
  L6_2[1] = L7_2
  L4_2(L5_2, L6_2)
  L4_2 = true
  return L4_2
end
L2_1(L3_1, L4_1)
L2_1 = RegisterServerCallback
L3_1 = "news:updateArticle"
function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = Utils
  L3_2 = L2_2
  L2_2 = L2_2.getPlayerObject
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = L1_1
  L4_2 = A0_2
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L4_2 = false
    return L4_2
  end
  L4_2 = MySQL
  L4_2 = L4_2.prepare
  L4_2 = L4_2.await
  L5_2 = "UPDATE okp_news_articles SET title = ?, body = ?, featured = ?, important = ? WHERE id = ?"
  L6_2 = {}
  L7_2 = A1_2.title
  L8_2 = A1_2.body
  L9_2 = A1_2.featured
  if L9_2 then
    L9_2 = 1
    if L9_2 then
      goto lbl_32
    end
  end
  L9_2 = 0
  ::lbl_32::
  L10_2 = A1_2.important
  if L10_2 then
    L10_2 = 1
    if L10_2 then
      goto lbl_39
    end
  end
  L10_2 = 0
  ::lbl_39::
  L11_2 = A1_2.id
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L6_2[3] = L9_2
  L6_2[4] = L10_2
  L6_2[5] = L11_2
  L4_2(L5_2, L6_2)
  L4_2 = true
  return L4_2
end
L2_1(L3_1, L4_1)
L2_1 = json
L2_1 = L2_1.decode
L3_1 = GetResourceKvpString
L4_1 = "okokPhone:news:alerts"
L3_1 = L3_1(L4_1)
if not L3_1 then
  L3_1 = "{\"count\":0, \"list\":[]}"
end
L2_1 = L2_1(L3_1)
L3_1 = {}
L4_1 = ipairs
L5_1 = L0_1.alerts_jobs
L4_1, L5_1, L6_1, L7_1 = L4_1(L5_1)
for L8_1, L9_1 in L4_1, L5_1, L6_1, L7_1 do
  L10_1 = L9_1.name
  L11_1 = L9_1.minimum_grade
  L3_1[L10_1] = L11_1
end
function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = Utils
  L2_2 = L1_2
  L1_2 = L1_2.getPlayerObject
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  if not L1_2 then
    L2_2 = false
    return L2_2
  end
  L2_2 = Utils
  L3_2 = L2_2
  L2_2 = L2_2.getPlayerJobInfo
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L3_2 = false
    return L3_2
  end
  L4_2 = L2_2.name
  L3_2 = L3_1
  L3_2 = L3_2[L4_2]
  if L3_2 then
    L4_2 = L2_2.name
    L3_2 = L3_1
    L3_2 = L3_2[L4_2]
    L4_2 = L2_2.grade
    if not (L3_2 > L4_2) then
      goto lbl_30
    end
  end
  L3_2 = false
  do return L3_2 end
  ::lbl_30::
  L3_2 = true
  return L3_2
end
L5_1 = RegisterNetEventOK
L6_1 = "news:createAlert"
function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = L4_1
  L2_2 = tonumber
  L3_2 = source
  L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2 = L2_2(L3_2)
  L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
  if not L1_2 then
    return
  end
  L1_2 = L2_1.count
  L1_2 = L1_2 + 1
  L2_1.count = L1_2
  L1_2 = L2_1.count
  A0_2.id = L1_2
  L1_2 = table
  L1_2 = L1_2.insert
  L2_2 = L2_1.list
  L3_2 = 1
  L4_2 = A0_2
  L1_2(L2_2, L3_2, L4_2)
  L1_2 = SetResourceKvp
  L2_2 = "okokPhone:news:alerts"
  L3_2 = json
  L3_2 = L3_2.encode
  L4_2 = L2_1
  L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2 = L3_2(L4_2)
  L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
  L1_2 = pairs
  L2_2 = Phones
  L2_2 = L2_2.equipped
  L1_2, L2_2, L3_2, L4_2 = L1_2(L2_2)
  for L5_2, L6_2 in L1_2, L2_2, L3_2, L4_2 do
    L7_2 = L6_2.src
    L8_2 = source
    if L7_2 ~= L8_2 then
      L7_2 = Phones
      L8_2 = L7_2
      L7_2 = L7_2.pushNotifyViaImei
      L9_2 = L6_2.imei
      L10_2 = {}
      L10_2.app = "news"
      L11_2 = A0_2.title
      L10_2.title = L11_2
      L11_2 = A0_2.description
      L10_2.message = L11_2
      L11_2 = "amber-"
      L12_2 = A0_2.level
      L11_2 = L11_2 .. L12_2
      L10_2.type = L11_2
      L7_2(L8_2, L9_2, L10_2)
    end
  end
  L1_2 = TriggerClientEvent
  L2_2 = "okokPhone:Client:newAlert"
  L3_2 = -1
  L4_2 = A0_2
  L1_2(L2_2, L3_2, L4_2)
  L1_2 = TriggerEvent
  L2_2 = "okokPhone:Server:newAlert"
  L3_2 = A0_2
  L1_2(L2_2, L3_2)
end
L5_1(L6_1, L7_1)
L5_1 = RegisterNetEventOK
L6_1 = "news:deleteAlert"
function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L4_1
  L2_2 = tonumber
  L3_2 = source
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  if not L1_2 then
    return
  end
  L1_2 = Ok
  L1_2 = L1_2.array
  L1_2 = L1_2.filter
  L2_2 = L2_1.list
  function L3_2(A0_3)
    local L1_3, L2_3
    L1_3 = A0_3.id
    L2_3 = A0_2
    L1_3 = L1_3 ~= L2_3
    return L1_3
  end
  L1_2 = L1_2(L2_2, L3_2)
  L2_1.list = L1_2
  L1_2 = SetResourceKvp
  L2_2 = "okokPhone:news:alerts"
  L3_2 = json
  L3_2 = L3_2.encode
  L4_2 = L2_1
  L3_2, L4_2 = L3_2(L4_2)
  L1_2(L2_2, L3_2, L4_2)
end
L5_1(L6_1, L7_1)
L5_1 = RegisterServerCallback
L6_1 = "news:getAlerts"
function L7_1()
  local L0_2, L1_2
  L0_2 = L2_1.list
  return L0_2
end
L5_1(L6_1, L7_1)
L5_1 = RegisterServerCallback
L6_1 = "news:hasAlertPermission"
function L7_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L4_1
  L2_2 = tonumber
  L3_2 = A0_2
  L2_2, L3_2 = L2_2(L3_2)
  return L1_2(L2_2, L3_2)
end
L5_1(L6_1, L7_1)
