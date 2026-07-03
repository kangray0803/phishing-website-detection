# 釣魚網站偵測系統 Phishing Website Detection System

以 ResNet-50 為基礎的 AI 模型結合 Java Web 前端,偵測輸入網址是否為釣魚網站。

## 系統架構

- **前端**: HTML5, CSS3, JavaScript, jQuery
- **後端**: JSP + Apache Tomcat 9
- **AI 模型**: Python, PyTorch, ResNet-50

## 運作流程

1. `101_main.html` — 使用者輸入網址
2. `loading.html` — 顯示進度動畫,ajax 輪詢後端
3. `201_sendURL.jsp` — 將網址寫入檔案,呼叫 Python 模型執行,讀取結果
4. `result.jsp` — 顯示最終判斷結果(safe / phishing)

## 模型權重下載

由於 GitHub 檔案大小限制,模型權重請至此下載:
[下載模型 (Google Drive)](https://drive.google.com/drive/folders/1i6eU1Hnu9orNIUNBeo6DFXMA3UvFD2lF?usp=sharing)

## 注意事項

- 必須透過 `http://localhost:8080/...` 存取,直接開啟 HTML 檔案會導致 ajax 失效
- 工作目錄需設為專案根目錄,確保 Python 相對路徑正確解析

## 授權
- 「本專案為自製作業」
