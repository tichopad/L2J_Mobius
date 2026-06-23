#!/bin/bash
# Update Database.ini
sed -i "s|URL = .*|URL = jdbc:mysql://db/l2jmobiusinterlude?useUnicode=true\&characterEncoding=utf-8\&allowPublicKeyRetrieval=true\&useSSL=false\&connectTimeout=10000\&interactiveClient=true\&sessionVariables=wait_timeout=600,interactive_timeout=600\&autoReconnect=true|g" config/Database.ini
sed -i "s|Login = .*|Login = root|g" config/Database.ini
sed -i "s|Password = .*|Password = root|g" config/Database.ini

# Update Server.ini
sed -i "s/LoginserverHostname = .*/LoginserverHostname = 0.0.0.0/g" config/Server.ini
sed -i "s/LoginHostname = .*/LoginHostname = 0.0.0.0/g" config/Server.ini

java --enable-preview $(cat java.cfg) -jar ../libs/LoginServer.jar
