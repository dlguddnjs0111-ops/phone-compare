<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
  <title>📱 회원가입 - 핸드폰 스펙 비교</title>
  <style>
    /* 기존 일관된 우주 감성 배경 */
    body {
      background: linear-gradient(135deg, #0f172a, #1e1b4b, #311042);
      color: #ffffff;
      font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, sans-serif;
      min-height: 100vh;
      margin: 0;
      display: flex;
      justify-content: center;
      align-items: center;
    }

    /* 유리 카드 스타일 */
    .glass-card {
      background: rgba(255, 255, 255, 0.1);
      backdrop-filter: blur(12px);
      -webkit-backdrop-filter: blur(12px);
      border: 1px solid rgba(255, 255, 255, 0.18);
      border-radius: 16px;
      box-shadow: 0 8px 32px 0 rgba(0, 0, 0, 0.3);
      padding: 40px;
      width: 100%;
      max-width: 400px;
      text-align: center;
    }

    /* 입력창 디자인 */
    .input-group {
      margin-bottom: 20px;
      text-align: left;
    }

    .input-group label {
      display: block;
      margin-bottom: 8px;
      color: #cbd5e1;
      font-size: 0.9rem;
    }

    .input-group input {
      width: 100%;
      padding: 12px;
      border-radius: 8px;
      border: 1px solid rgba(255, 255, 255, 0.2);
      background: rgba(255, 255, 255, 0.05);
      color: white;
      font-size: 1rem;
      outline: none;
      box-sizing: border-box;
    }

    .input-group input:focus {
      border-color: #38bdf8;
      background: rgba(255, 255, 255, 0.1);
    }

    /* 회원가입 버튼 디자인 */
    .submit-btn {
      width: 100%;
      background: #38bdf8;
      color: #0f172a;
      border: none;
      padding: 14px;
      border-radius: 8px;
      font-weight: bold;
      font-size: 1rem;
      cursor: pointer;
      transition: 0.2s;
      margin-top: 10px;
    }

    .submit-btn:hover {
      background: #7dd3fc;
      transform: scale(1.02);
    }
  </style>
</head>
<body>

<div class="glass-card">
  <h2 style="margin-top: 0; margin-bottom: 10px; color: #38bdf8;">📝 회원가입</h2>
  <p style="color: #94a3b8; font-size: 0.9rem; margin-bottom: 30px;">정보를 입력하여 회원가입을 완료하세요.</p>

  <form action="signupAction.jsp" method="post">
    <div class="input-group">
      <label for="id">아이디</label>
      <input type="text" id="id" name="id" placeholder="사용할 아이디 입력" required>
    </div>

    <div class="input-group">
      <label for="password">비밀번호</label>
      <input type="password" id="id" name="password" placeholder="비밀번호 입력" required>
    </div>

    <button type="submit" class="submit-btn">가입하기</button>
  </form>
</div>

</body>
</html>
