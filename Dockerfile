FROM schoolofdevops/maven:spring

ENV http_proxy="127.0.0.1:3128"
ENV https_proxy="127.0.0.1:3128"
ENV no_proxy="localhost,127.0.0.1,::1"


WORKDIR /app

COPY . .
#RUN cat settings.xml

#RUN mvn ./mvnw package -DskipTests 
# --settings settings.xml
RUN mvn spring-javaformat:apply  --settings settings.xml -X
# -Dhttp.proxyHost=127.0.0.1 -Dhttp.proxyPort=3128 -Dhttps.proxyHost=127.0.0.1 -Dhttps.proxyPort=3128 -X
#--settings ./settings.xml
# 
RUN mvn package -DskipTests --settings settings.xml
RUN mv target/spring-petclinic-1.5.2.jar /run/petclinic.jar

EXPOSE 8080

CMD java -jar /run/petclinic.jar