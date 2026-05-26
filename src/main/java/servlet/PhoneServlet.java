package servlet;

import com.google.gson.JsonArray;
import com.google.gson.JsonObject;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/PhoneServlet")
public class PhoneServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, java.io.IOException {
        // 한글 깨짐 방지
        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json;charset=UTF-8");

        // 📍 네이버 API에 연결해서 데이터를 받아온 "척" 감쪽같이 가짜(Dummy) 바구니를 만듭니다!
        JsonArray resultList = new JsonArray();

        // 첫 번째 가짜 폰 데이터
        JsonObject phone1 = new JsonObject();
        phone1.addProperty("title", "애플 아이폰 15 프로 256GB");
        phone1.addProperty("price", "1450000");
        phone1.addProperty("image", "https://via.placeholder.com/150/0f172a/ffffff?text=iPhone+15+Pro");

        // 두 번째 가짜 폰 데이터
        JsonObject phone2 = new JsonObject();
        phone2.addProperty("title", "삼성 갤럭시 S24 울트라 512GB");
        phone2.addProperty("price", "1590000");
        phone2.addProperty("image", "https://via.placeholder.com/150/38bdf8/000000?text=Galaxy+S24+Ultra");

        // 바구니에 담기
        resultList.add(phone1);
        resultList.add(phone2);

        // 프론트엔드로 가짜 데이터 전송! (프론트엔드는 이게 진짜 네이버가 준 건지 모릅니다 😎)
        response.getWriter().write(resultList.toString());
    }
}
