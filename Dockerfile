# Build the WAR from source
FROM maven:3.9-eclipse-temurin-8 AS build
WORKDIR /app
COPY maven-settings.xml pom.xml ./
COPY src ./src
RUN mvn -q -B -s maven-settings.xml package

# Run it on Tomcat 9
FROM tomcat:9.0-jdk17-temurin
RUN rm -rf /usr/local/tomcat/webapps/*
COPY --from=build /app/target/EcommProj-1.0-SNAPSHOT.war /usr/local/tomcat/webapps/ROOT.war
ENV PORT=8080
EXPOSE 8080
CMD ["sh", "-c", "sed -i \"s/port=\\\"8080\\\"/port=\\\"$PORT\\\"/\" conf/server.xml && catalina.sh run"]
