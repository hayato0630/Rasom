<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!doctype html>
<html lang="ja">
<head>
<meta charset="utf-8">
<title>送信完了</title>
<style>
  body{font-family:"Noto Sans JP",sans-serif;background:#f5f7fa;padding:40px;color:#222;}
  .card{max-width:600px;margin:0 auto;background:#fff;padding:24px;border-radius:12px;box-shadow:0 6px 20px rgba(0,0,0,0.08)}
  a{color:#1976d2}
  
  .btn-back{
  display:inline-block;
  padding:12px 24px;
  background:#1976d2;
  color:#fff;
  text-decoration:none;
  border-radius:8px;
  font-weight:bold;
  box-shadow:0 4px 10px rgba(0,0,0,0.15);
  transition:0.25s;
}

.btn-back:hover{
  background:#0d5bb5;
  transform:translateY(-2px);
  box-shadow:0 6px 14px rgba(0,0,0,0.20);
}

.btn-back:active{
  transform:translateY(0);
  box-shadow:0 3px 8px rgba(0,0,0,0.18);
}
  
</style>
</head>
<body>
  <div class="card">
    <h2>申込が完了しました</h2>
    <p>氏名：<strong>${param.fullName != null ? param.fullName : request.getAttribute("name")}</strong></p>
    <p>ご提出ありがとうございました。本人確認の結果はメールでお知らせします。</p>
<p><a class="btn-back" href="${pageContext.request.contextPath}/index3.html">← ホームへ戻る</a></p>
  </div>
</body>
</html>
