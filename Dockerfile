# 1단계: Railway 서버 안에서 직접 자바 코드를 가져와 포장(Build)하기
FROM maven:3.8.5-openjdk-17 AS builder
WORKDIR /app
COPY pom.xml .
COPY src ./src
RUN mvn clean package -DskipTests

# 2단계: 완성된 포장 파일(.war)을 톰캣 서버에 깔끔하게 올리기
FROM tomcat:10.1-jdk17
COPY --from=builder /app/target/*.war /usr/local/tomcat/webapps/ROOT.war