# 1. Usa la imagen oficial de Tomcat 10.1 con Amazon Corretto 17
FROM tomcat:10.1-jdk17-corretto

RUN yum install -y git curl wget && \
    yum clean all && \
    rm -rf /var/cache/yum

COPY mysql-connector-j-8.4.0.jar /usr/local/tomcat/lib/

# 3. Copia tu archivo .war compatible con Jakarta EE
COPY TELITO_BODEGUERO.war /usr/local/tomcat/webapps/ROOT.war

HEALTHCHECK --interval=30s --timeout=10s --start-period=40s --retries=3 \
    CMD curl -f http://localhost:8080/ || exit 1

# 4. Expón el puerto 8080
EXPOSE 8080

# 5. Define el comando para iniciar el servidor
CMD ["catalina.sh", "run"]