<%@page contentType="text/html"%>
<%@page pageEncoding="utf-8"%>
<!DOCTYPE html>
<html lang="zh-TW">
<head>
    <meta charset="UTF-8">
    <title>偵測結果</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            text-align: center;
            padding-top: 80px;
            background: #f5f5f5;
        }

        .card {
            display: inline-block;
            background: #fff;
            border-radius: 16px;
            padding: 48px 64px;
            box-shadow: 0 4px 24px rgba(0,0,0,0.08);
        }

        .icon { font-size: 64px; margin-bottom: 16px; }

        .title {
            font-size: 26px;
            font-weight: bold;
            margin-bottom: 12px;
        }

        .safe  { color: #1D9E75; }
        .phishing { color: #e74c3c; }
        .error { color: #888; }

        .url-text {
            color: #888;
            font-size: 13px;
            margin-bottom: 32px;
            word-break: break-all;
            max-width: 400px;
        }

        .btn {
            display: inline-block;
            margin-top: 24px;
            padding: 10px 28px;
            border-radius: 8px;
            background: #4a90d9;
            color: white;
            text-decoration: none;
            font-size: 14px;
        }

        .btn:hover { background: #357abd; }
    </style>
</head>
<body>
<%
    request.setCharacterEncoding("UTF-8");
    String result = request.getParameter("result");
    String url    = request.getParameter("url");
    if (result == null) result = "error";
    if (url    == null) url    = "";
%>

<div class="card">
    <%
        if (result.trim().equals("safe")) {
    %>
        <div class="icon">✅</div>
        <div class="title safe">這是安全網站</div>
    <%
        } else if (result.trim().equals("phishing")) {
    %>
        <div class="icon">⚠️</div>
        <div class="title phishing">這是釣魚網站！</div>
    <%
        } else {
    %>
        <div class="icon">❌</div>
        <div class="title error">偵測失敗</div>
    <%
        }
    %>
    <p class="url-text"><%= url %></p>
    <a class="btn" href="101_main.html">重新檢測</a>
</div>

</body>
</html>
