<%@page contentType="text/plain"%>
<%@page pageEncoding="utf-8"%>
<%@page import="java.io.*"%>

<%
    request.setCharacterEncoding("UTF-8");
    String url = request.getParameter("url");

    if (url == null || url.trim().isEmpty()) {
        out.print("請輸入網址！");
    } else {
        // 寫入
        FileWriter fw = new FileWriter("F:/Web_html/ioFile/input.txt");
        fw.write(url);
        fw.close();

        // 執行 Python
        Runtime rt = Runtime.getRuntime();
        String[] cmd = {"python", "F:/Web_html/301_main_readFile.py"};
        File workDir = new File("F:/Web_html/");
        Process proc = rt.exec(cmd, null, workDir);

        // 把 Python 的錯誤訊息讀出來
        BufferedReader errReader = new BufferedReader(
            new InputStreamReader(proc.getErrorStream())
        );
        StringBuilder errMsg = new StringBuilder();
        String errLine;
        while ((errLine = errReader.readLine()) != null) {
            errMsg.append(errLine).append("<br>");
        }

        proc.waitFor();

        // 印出 Python 錯誤
        if (errMsg.length() > 0) {
            out.print("Python 錯誤：<br>" + errMsg.toString());
        } else {
            // 讀取
            BufferedReader br = new BufferedReader(new FileReader("F:/Web_html/ioFile/output.txt"));
            String result = br.readLine();
            br.close();

            if (result.equals("phishing")) {
                out.print("phishing");
            } else {
                out.print("safe");
            }
        }
    }
%>