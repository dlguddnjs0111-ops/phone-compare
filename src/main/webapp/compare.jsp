<%--
  Created by IntelliJ IDEA.
  User: 이형원
  Date: 26. 5. 26.
  Time: 오후 2:42
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>📱 스마트폰 스펙 비교</title>
    <style>
        /* [1] 배경 그라데이션 설정 */
        body {
            background: linear-gradient(135deg, #0f172a, #1e1b4b, #311042);
            color: #ffffff;
            font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, sans-serif;
            min-height: 100vh;
            margin: 0;
            padding: 40px;
            display: flex;
            justify-content: center;
            align-items: center;
        }

        /* [2] 메인 유리 카드 스타일 */
        .glass-card {
            background: rgba(255, 255, 255, 0.1);
            backdrop-filter: blur(12px);
            -webkit-backdrop-filter: blur(12px); /* Safari 브라우저 호환용 */
            border: 1px solid rgba(255, 255, 255, 0.18);
            border-radius: 16px;
            box-shadow: 0 8px 32px 0 rgba(0, 0, 0, 0.3);
            padding: 40px;
            text-align: center;
        }

        /* [3] 마우스 올렸을 때 슥 떠오르는 효과 */
        .glass-card:hover {
            transform: translateY(-5px);
            transition: transform 0.3s ease;
        }
    </style>
</head>
<body>

<div class="glass-card" style="max-width: 800px; width: 100%;">
    <h1 style="margin-top: 0; font-size: 2.5rem;">📱 스마트폰 스펙 비교</h1>
    <p style="color: #cbd5e1; margin-bottom: 30px;">원하는 제조사를 선택하여 기종별 성능 점수를 한눈에 비교해 보세요.</p>

    <div style="margin-bottom: 35px;">
        <button onclick="filterBrand('All')" style="background: rgba(255,255,255,0.2); border: 1px solid rgba(255,255,255,0.4); color: white; padding: 12px 24px; border-radius: 8px; font-weight: bold; cursor: pointer; margin: 5px; transition: 0.2s;">전체보기</button>
        <button onclick="filterBrand('Apple')" style="background: #000000; border: 1px solid rgba(255,255,255,0.2); color: white; padding: 12px 24px; border-radius: 8px; font-weight: bold; cursor: pointer; margin: 5px; transition: 0.2s;">Apple</button>
        <button onclick="filterBrand('Samsung')" style="background: #1428a6; border: 1px solid rgba(255,255,255,0.2); color: white; padding: 12px 24px; border-radius: 8px; font-weight: bold; cursor: pointer; margin: 5px; transition: 0.2s;">Samsung</button>
    </div>

    <div id="phone-list" style="display: grid; grid-template-columns: 1fr 1fr; gap: 20px; text-align: left;">
    </div>
</div>

<script>
    // 1. 변수 이름 오류 해결: '3dmark' -> 'score3d' 로 변경
    const phones = [
        { name: '아이폰 15 프로', brand: 'Apple', antutu: '1,550,000 점', score3d: '4,200 점' },
        { name: '갤럭시 S24 울트라', brand: 'Samsung', antutu: '1,610,000 점', score3d: '4,800 점' },
        { name: '아이폰 14', brand: 'Apple', antutu: '1,250,000 점', score3d: '3,100 점' },
        { name: '갤럭시 S23', brand: 'Samsung', antutu: '1,340,000 점', score3d: '3,800 점' }
    ];

    function displayPhones(filteredPhones) {
        const listContainer = document.getElementById('phone-list');
        listContainer.innerHTML = '';

        filteredPhones.forEach(phone => {
            const card = document.createElement('div');
            card.style.background = 'rgba(255, 255, 255, 0.05)';
            card.style.padding = '20px';
            card.style.borderRadius = '12px';
            card.style.border = '1px solid rgba(255, 255, 255, 0.1)';
            card.style.boxShadow = '0 4px 16px 0 rgba(0, 0, 0, 0.1)';

            // 2. JSP 문법 충돌 해결: $ 앞에 \ (역슬래시)를 붙여서 톰캣 서버가 건드리지 못하게 방어!
            card.innerHTML = `
                    <h3 style="margin-top: 0; margin-bottom: 12px; color: #38bdf8; font-size: 1.3rem;">\${phone.name}</h3>
                    <p style="margin: 6px 0; color: #e2e8f0;"><b>제조사:</b> \${phone.brand}</p>
                    <p style="margin: 6px 0; color: #e2e8f0;"><b>Antutu 점수:</b> \${phone.antutu}</p>
                    <p style="margin: 6px 0; color: #e2e8f0;"><b>3DMark 점수:</b> \${phone.score3d}</p>
                `;
            listContainer.appendChild(card);
        });
    }

    function filterBrand(brand) {
        if (brand === 'All') {
            displayPhones(phones);
        } else {
            const filtered = phones.filter(p => p.brand === brand);
            displayPhones(filtered);
        }
    }

    displayPhones(phones);
</script>

</body>
</html>
