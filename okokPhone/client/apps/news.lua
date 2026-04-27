local L0_1, L1_1, L2_1, L3_1
L0_1 = Ok
L0_1 = L0_1.require
L1_1 = "config.apps.news"
L0_1 = L0_1(L1_1)
L1_1 = RegisterNUIServerCallback
L2_1 = "news:getArticles"
L1_1(L2_1)
L1_1 = RegisterNUIServerCallback
L2_1 = "news:getImportantArticles"
L1_1(L2_1)
L1_1 = RegisterNUIServerCallback
L2_1 = "news:createArticle"
L1_1(L2_1)
L1_1 = RegisterNUIServerCallback
L2_1 = "news:deleteArticle"
L1_1(L2_1)
L1_1 = RegisterNUIServerCallback
L2_1 = "news:updateArticle"
L1_1(L2_1)
L1_1 = RegisterNUIServerCallback
L2_1 = "news:isReporter"
L1_1(L2_1)
L1_1 = RegisterNuiCallback
L2_1 = "news:getConfig"
function L3_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2
  L3_2 = L0_1
  L2_2(L3_2)
end
L1_1(L2_1, L3_1)
L1_1 = RegisterNUIServerCallback
L2_1 = "news:getAlerts"
L1_1(L2_1)
L1_1 = RegisterNUIServerCallback
L2_1 = "news:hasAlertPermission"
L1_1(L2_1)
L1_1 = RegisterNUIServer
L2_1 = "news:deleteAlert"
L1_1(L2_1)
L1_1 = RegisterNUIServer
L2_1 = "news:createAlert"
L1_1(L2_1)
