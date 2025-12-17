<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
    // ===== パラメータ =====
    String userName = request.getParameter("name") != null ? request.getParameter("name") : "会員様";
    String fee = request.getParameter("fee") != null ? request.getParameter("fee") : "500,000";
    long remainingSeconds = 24*60*60; // 24時間

    String msg = "会員登録が完了しました。登録料 " + fee + "円。支払期限まであと";

    // ===== 登録日時 (サーバー時刻) =====
    java.text.SimpleDateFormat sdf = new java.text.SimpleDateFormat("yyyy/MM/dd HH:mm:ss");
    String registerTime = sdf.format(new java.util.Date());

    // ===== クライアントIP（IPv4優先） =====
    String ip = request.getHeader("X-Forwarded-For");

    if(ip == null || ip.length() == 0 || "unknown".equalsIgnoreCase(ip)){
        ip = request.getRemoteAddr();  // 通常の取得
    } else {
        // 複数あれば最初のIPを採用
        ip = ip.split(",")[0].trim();
    }

    // IPv6 アドレスなら IPv4 だけ抜く（::ffff:192.168.0.1 形式の対応）
    if(ip.contains(":") && ip.contains(".")){
        ip = ip.substring(ip.lastIndexOf(':') + 1);
    }
%>
<!doctype html>
<html lang="ja">
<head>
<meta charset="utf-8" />
<meta name="viewport" content="width=device-width, initial-scale=1" />
<title>重要なお知らせ</title>

<style>
/* ===============================
   暗め × 危険警告デザイン
   =============================== */
:root{
  --bg: #0c0c0c;
  --card: #1b1b1b;
  --danger: #ff3b3b;
  --danger-dark: #b10000;
  --accent: #c62828;
  --muted: #bbbbbb;
  --shadow: 0 0 22px rgba(255,0,0,0.25);
}

html,body{
  height:100%;
  margin:0;
  font-family:"Noto Sans JP","Hiragino Kaku Gothic Pro",Meiryo,sans-serif;
  background:var(--bg);
  color:#eee;
}

.wrap{
  min-height:100%;
  display:flex;
  align-items:center;
  justify-content:center;
  padding:32px;
}

.card{
  width:920px;
  max-width:96%;
  background:var(--card);
  border-radius:8px;
  box-shadow:var(--shadow);
  overflow:hidden;
  border-top:8px solid var(--danger);
}

.card header{
  display:flex;
  align-items:center;
  padding:20px 24px;
  border-bottom:1px solid #333;
}

.logo{
  font-weight:700;
  color:#ff5555;
  margin-right:12px;
}

.title{
  font-size:20px;
  color:#ffefef;
}

.body{
  display:flex;
  gap:24px;
  padding:24px;
  align-items:flex-start;
}

.left{
  flex:1;
}

.notice{
  background:rgba(50,0,0,0.45);
  border:1px solid var(--danger-dark);
  padding:16px;
  border-radius:6px;
  margin-bottom:14px;
}

.notice h2{
  margin:0 0 8px 0;
  color:var(--danger);
  text-shadow:0 0 8px rgba(255,0,0,0.5);
}

.countdown{
  font-size:26px;
  font-weight:700;
  color:#ff4444;
  text-shadow:0 0 10px rgba(255,0,0,0.7);
}

.info{
  color:var(--muted);
  margin-top:8px;
  line-height:1.7;
}

.actions{
  display:flex;
  gap:12px;
  margin-top:16px;
}

.btn{
  padding:10px 16px;
  border-radius:6px;
  border:0;
  cursor:pointer;
  font-weight:600;
}

.btn-close{
  background:#444;
  color:#eee;
}

.btn-contact{
  background:#c62828;
  color:#fff;
  box-shadow:0 0 10px rgba(255,0,0,0.4);
}

.small{
  font-size:13px;
  color:#cccccc;
}

.right{
  width:320px;
}

aside{
  background:#222;
  border-radius:6px;
  padding:16px;
  box-shadow:0 0 14px rgba(255,0,0,0.15);
  border:1px solid #330000;
}

aside h4{
  margin:0 0 8px 0;
  color:#ff6666;
}

footer{
  padding:12px 20px;
  border-top:1px solid #333;
  background:#111;
  font-size:13px;
  color:#888;
}

@media (max-width:800px){
  .body{ flex-direction:column; }
  .right{ width:100%; }
}
</style>

</head>
<body>
<div class="wrap">
  <div class="card">
    <header>
      <div class="logo">KITSEC / 体験</div>
      <div class="title">重要なお知らせ — ご確認ください</div>
    </header>

    <div class="body">
      <div class="left">
        <div class="notice">
          <h2><%= userName %> 様 — ご登録ありがとうございます</h2>
          <p class="small"><%= msg %></p>
          <p class="countdown" id="countdown">-- : -- : --</p>

          <p class="info">
            登録ID: <strong>U-<%= (int)(Math.random()*9000+1000) %></strong><br>
            登録料: <strong><%= fee %>円</strong><br>
            登録日時: <strong><%= registerTime %></strong><br>
            アクセス元IP（IPv4）: <strong><%= ip %></strong>
          </p>

          <div class="actions">
            <button class="btn btn-close" onclick="window.close()">閉じる</button>
            <button class="btn btn-contact" onclick="contact()">お問い合わせ</button>
          </div>

          
          
        </div>

      </div>

      <div class="right">
        <aside>
          <h4>支払い方法</h4>
          <ul class="small">
            <li>電話：0123-456-789</li>
            <li>メール：info@example.local</li>
          </ul>
          <button class="btn btn-contact" style="width:100%; margin-top:12px;"
                  onclick="contact()">詳しく知る</button>
        </aside>
      </div>
    </div>

  </div>
</div>

<script>
// === カウントダウン ===
let remaining = <%= remainingSeconds %>;

function formatTime(s){
  const h = Math.floor(s/3600);
  const m = Math.floor((s%3600)/60);
  const sec = s%60;
  return String(h).padStart(2,'0') + " : " +
         String(m).padStart(2,'0') + " : " +
         String(sec).padStart(2,'0');
}

function tick(){
  const el = document.getElementById('countdown');
  el.textContent = formatTime(remaining);
  if(remaining <= 0){
    clearInterval(timer);
    el.textContent = "期限切れ";
  }
  remaining--;
}

tick();
const timer = setInterval(tick, 1000);

// === 問い合わせ（デモ） ===
function contact(){
  alert("これはデモです。実際の問い合わせはできません。");
}
</script>

</body>
</html>