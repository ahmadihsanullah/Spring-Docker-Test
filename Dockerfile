FROM openjdk:22-jdk
ADD target/RestDemoWithDocker-0.0.1-SNAPSHOT.jar RestDemoWithDocker-0.0.1-SNAPSHOT.jar
ENTRYPOINT ["java", "-jar", "/RestDemoWithDocker-0.0.1-SNAPSHOT.jar"]