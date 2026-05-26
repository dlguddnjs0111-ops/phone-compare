package servlet;

import com.google.gson.JsonArray;
import com.google.gson.JsonObject;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

// 프론트엔드에서 fetch로 이 주소를 호출합니다!
@WebServlet("/RecommendServlet")
public class RecommendServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // 한글 깨짐 방지 세팅
        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json;charset=UTF-8");

        // 사용자가 화면에서 입력한 예산과 스타일 가져오기
        String budget = request.getParameter("budget");
        String style = request.getParameter("style");

        // ==========================================================
        // 📍 진짜 AI API를 연결하는 대신, 감쪽같은 가짜(Mocking) 추천 결과를 만듭니다.
        // ==========================================================
        JsonArray resultList = new JsonArray();

        // 첫 번째 추천 폰
        JsonObject phone1 = new JsonObject();
        phone1.addProperty("title", "✨ AI 추천: 애플 아이폰 15 프로");
        phone1.addProperty("price", "예상가 1,450,000");
        phone1.addProperty("image", "https://via.placeholder.com/150/0f172a/ffffff?text=iPhone+15+Pro");

        // 두 번째 추천 폰
        JsonObject phone2 = new JsonObject();
        phone2.addProperty("title", "✨ AI 추천: 삼성 갤럭시 S24 울트라");
        phone2.addProperty("price", "예상가 1,590,000");
        phone2.addProperty("image", "https://via.placeholder.com/150/38bdf8/000000?text=Galaxy+S24+Ultra");

        resultList.add(phone1);
        resultList.add(phone2);

        // 프론트엔드로 추천 결과(JSON)를 전송!
        response.getWriter().write(resultList.toString());
    }
}