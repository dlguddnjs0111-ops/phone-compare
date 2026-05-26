<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*" %>
<%@ page import="util.DBUtil" %>
<%
  // 1. 한글 깨짐 방지
  request.setCharacterEncoding("UTF-8");

  // 2. 사용자가 login.jsp 화면에서 입력한 아이디와 비번 가져오기
  String userId = request.getParameter("id");
  String userPassword = request.getParameter("password");

  Connection conn = null;
  PreparedStatement pstmt = null;
  ResultSet rs = null; // 검색 결과를 담을 바구니

  try {
    // 3. 만능 열쇠로 MySQL 창고 문 열기
    conn = DBUtil.getConnection();

    // 4. [핵심] DB 창고에서 아이디와 비번이 완벽히 일치하는 회원이 있는지 검색(SELECT)하는 SQL 명령어!
    String sql = "SELECT * FROM users WHERE id = ? AND password = ?";
    pstmt = conn.prepareStatement(sql);
    pstmt.setString(1, userId);
    pstmt.setString(2, userPassword);

    // 5. 검색 실행! (결과를 rs 바구니에 담습니다)
    rs = pstmt.executeQuery();

    // rs.next()는 "바구니에 일치하는 회원 정보가 있니?" 라고 묻는 것입니다.
    if (rs.next()) {
      // 정보가 있다면 로그인 성공!
      // session(세션)이라는 브라우저 임시 저장소에 로그인 상태를 기록해 둡니다.
      session.setAttribute("userID", userId);
%>
<script>
  alert("🎉 로그인 대성공! 환영합니다.");
  location.href = "compare.jsp"; // 성공하면 메인 비교 화면으로 이동!
</script>
<%
} else {
  // 정보가 없다면 로그인 실패! (아이디가 없거나 비번이 틀림)
%>
<script>
  alert("❌ 로그인 실패! 아이디나 비밀번호를 다시 확인해 주세요.");
  history.back(); // 이전 로그인 화면으로 쫓아냄
</script>
<%
  }
} catch (Exception e) {
  e.printStackTrace();
%>
<script>
  alert("❌ 서버 오류가 발생했습니다.");
  history.back();
</script>
<%
  } finally {
    // 6. 다 쓴 문과 바구니 닫기 (메모리 정리)
    if (rs != null) rs.close();
    if (pstmt != null) pstmt.close();
    if (conn != null) conn.close();
  }
%>