FROM eclipse-temurin:21-jre

WORKDIR /opt

COPY keycloak-26.6.2 /opt/keycloak

RUN chmod +x /opt/keycloak/bin/kc.sh

RUN /opt/keycloak/bin/kc.sh build

EXPOSE 8080

ENTRYPOINT ["/opt/keycloak/bin/kc.sh"]
CMD ["start"]