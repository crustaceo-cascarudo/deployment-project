FROM maven:3.9.11-eclipse-temurin-21-noble
 
ENV DEBIAN_FRONTEND=noninteractive
 
RUN apt-get update
RUN apt-get install -y git
 
RUN mkdir /opt/app
WORKDIR /opt/app
RUN git clone https://github.com/crustaceo-cascarudo/back.git
WORKDIR /opt/app/back
RUN git switch --detach origin/release
RUN mvn clean install -DskipTests
 
EXPOSE 8080

CMD ["java","-jar", "target/back-0.0.1-SNAPSHOT.jar"]

