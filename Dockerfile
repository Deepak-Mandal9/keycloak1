FROM eclipse-temurin:21-jre

WORKDIR /opt

COPY keycloak-26.6.2 /opt/keycloak

RUN chmod +x /opt/keycloak/bin/kc.sh
RUN /opt/keycloak/bin/kc.sh build

EXPOSE 8080

ENTRYPOINT ["/bin/sh","-c"]
CMD ["/opt/keycloak/bin/kc.sh start --http-port=${PORT:-8080}"]