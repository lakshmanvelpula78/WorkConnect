FROM tomcat:10.1-jdk21-temurin

COPY WorkConnect.war /usr/local/tomcat/webapps/WorkConnect.war

EXPOSE 8080

CMD ["catalina.sh", "run"]