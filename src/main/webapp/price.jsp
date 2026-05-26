<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
  <title>🤖 AI 스마트폰 맞춤 추천</title>
  <style>
    body {
      background: linear-gradient(135deg, #0f172a, #1e1b4b, #311042);
      color: #ffffff;
      font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, sans-serif;
      min-height: 100vh;
      margin: 0;
      display: flex;
      flex-direction: column;
      align-items: center;
      padding: 40px 20px;
    }

    .glass-card {
      background: rgba(255, 255, 255, 0.1);
      backdrop-filter: blur(12px);
      border: 1px solid rgba(255, 255, 255, 0.18);
      border-radius: 16px;
      box-shadow: 0 8px 32px 0 rgba(0, 0, 0, 0.3);
      padding: 40px;
      width: 100%;
      max-width: 500px;
      text-align: center;
      margin-bottom: 30px;
    }

    .input-group {
      margin-bottom: 20px;
      text-align: left;
    }

    .input-group label {
      display: block;
      margin-bottom: 8px;
      color: #cbd5e1;
    }

    .input-group input {
      width: 100%;
      padding: 12px;
      border-radius: 8px;
      border: 1px solid rgba(255, 255, 255, 0.2);
      background: rgba(255, 255, 255, 0.05);
      color: white;
      box-sizing: border-box;
    }

    .submit-btn {
      width: 100%;
      background: #a855f7; /* AI 느낌을 주는 보라색 버튼 */
      color: white;
      border: none;
      padding: 14px;
      border-radius: 8px;
      font-weight: bold;
      font-size: 1rem;
      cursor: pointer;
      transition: 0.2s;
    }

    .submit-btn:hover {
      background: #c084fc;
    }

    /* AI가 추천해준 결과가 뜰 공간 */
    #resultArea {
      width: 100%;
      max-width: 500px;
      display: flex;
      flex-direction: column;
      gap: 15px;
    }

    /* 추천된 폰 카드 디자인 */
    .phone-card {
      background: rgba(255, 255, 255, 0.05);
      border: 1px solid rgba(255, 255, 255, 0.1);
      border-radius: 12px;
      padding: 20px;
      display: flex;
      align-items: center;
      gap: 20px;
    }

    .phone-card img {
      width: 80px;
      height: 80px;
      border-radius: 8px;
      object-fit: cover;
    }
  </style>
</head>
<body>

<div class="glass-card">
  <h2 style="margin-top: 0; color: #a855f7;">🤖 AI 스마트폰 추천</h2>
  <p style="color: #94a3b8; font-size: 0.9rem;">예산과 원하는 스타일을 적어주시면 AI가 딱 맞는 폰을 찾아드립니다!</p>

  <div class="input-group">
    <label for="budget">💰 예산 (만원)</label>
    <input type="number" id="budget" placeholder="예: 150">
  </div>

  <div class="input-group">
    <label for="style">✨ 원하는 스타일</label>
    <input type="text" id="style" placeholder="예: 카메라가 좋고 가벼운 폰">
  </div>

  <button class="submit-btn" onclick="getAIRecommendation()">맞춤 추천받기</button>
</div>

<div id="resultArea"></div>

<script>
  function getAIRecommendation() {
    const budget = document.getElementById('budget').value;
    const style = document.getElementById('style').value;

    // 서블릿으로 데이터 전송 (fetch)
    fetch('RecommendServlet', {
      method: 'POST',
      headers: {
        'Content-Type': 'application/x-www-form-urlencoded',
      },
      body: 'budget=' + budget + '&style=' + style
    })
            .then(response => response.json())
            .then(data => {
              const resultArea = document.getElementById('resultArea');
              resultArea.innerHTML = ''; // 기존 내용 지우기

              // 받아온 데이터를 예쁜 카드로 만들어서 화면에 끼워 넣기
              data.forEach(phone => {
                const card = `
                        <div class="phone-card">
                            <img src="\${phone.image}" alt="스마트폰 이미지">
                            <div>
                                <h3 style="margin: 0 0 10px 0; color: #38bdf8;">\${phone.title}</h3>
                                <p style="margin: 0; color: #cbd5e1;">\${phone.price}원</p>
                            </div>
                        </div>
                    `;
                resultArea.innerHTML += card;
              });
            })
            .catch(error => alert('AI 추천을 불러오는 데 실패했습니다!'));
  }
</script>

</body>
</html>