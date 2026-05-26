<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*" %>
<%@ page import="util.DBUtil" %>
<%
  // 1. 한글 깨짐 방지 (혹시 모를 한글 아이디/비번을 위해)
  request.setCharacterEncoding("UTF-8");

  // 2. 사용자가 방금 signup.jsp 화면에서 입력한 데이터 가로채기!
  String userId = request.getParameter("id");
  String userPassword = request.getParameter("password");

  Connection conn = null;
  PreparedStatement pstmt = null;

  try {
    // 3. 아까 깎아둔 만능 열쇠로 MySQL 창고 문 열기
    conn = DBUtil.getConnection();

    // 4. users 표(테이블)에 아이디와 비번을 집어넣는 SQL 명령어 작성
    String sql = "INSERT INTO users (id, password) VALUES (?, ?)";
    pstmt = conn.prepareStatement(sql);
    pstmt.setString(1, userId);
    pstmt.setString(2, userPassword);

    // 5. 명령어 실행! (진짜로 DB에 저장되는 순간)
    int result = pstmt.executeUpdate();

    if (result > 0) {
      // 저장이 성공하면, 사용자에게 알림창을 띄우고 다시 비교 사이트 메인 화면으로 돌려보냅니다.
%>
<script>
  alert("🎉 회원가입이 완료되었습니다! 환영합니다!");
  location.href = "compare.jsp"; // 회원가입 완료 후 이동할 화면
</script>
<%
  }
} catch (Exception e) {
  // 혹시 아이디가 이미 있거나 에러가 나면 뒤로가기 시킴
  e.printStackTrace();
%>
<script>
  alert("❌ 회원가입 실패! 이미 존재하는 아이디이거나 오류가 발생했습니다.");
  history.back();
</script>
<%
  } finally {
    // 6. 다 쓴 문 닫기 (메모리 정리)
    if (pstmt != null) pstmt.close();
    if (conn != null) conn.close();
  }
%>