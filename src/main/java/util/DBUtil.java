package util;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBUtil {
    // 1. 우리가 찾아갈 MySQL 창고 주소 (3306 포트의 phonedb 창고)
    private static final String URL = "jdbc:mysql://localhost:3306/phonedb?serverTimezone=UTC";

    // 2. MySQL 아이디 (보통 root 입니다)
    private static final String USER = "root";

    // 3. 🚨 [매우 중요] MySQL 설치할 때 설정했던 본인의 진짜 비밀번호를 적어주세요!
    private static final String PASSWORD = "Hyun6732~~";

    // 데이터베이스와 연결해주는 만능 열쇠 함수
    public static Connection getConnection() {
        Connection conn = null;
        try {
            // 아까 pom.xml에서 다운받은 통역사 부르기
            Class.forName("com.mysql.cj.jdbc.Driver");
            // 통역사를 통해 아이디/비번을 주고 창고 문 열기
            conn = DriverManager.getConnection(URL, USER, PASSWORD);
        } catch (Exception e) {
            System.out.println("❌ DB 연결 중 에러 발생: " + e.getMessage());
        }
        return conn;
    }

    // 💡 연결이 진짜 잘 되는지 테스트해보기 위한 실행 버튼
    public static void main(String[] args) {
        Connection testConn = getConnection();
        if (testConn != null) {
            System.out.println("✅ 대성공! MySQL 데이터베이스와 완벽하게 연결되었습니다!");
        } else {
            System.out.println("❌ 연결 실패! 비밀번호나 주소를 다시 확인해주세요.");
        }
    }
}
