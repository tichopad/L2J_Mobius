#!/bin/bash
# Update Database.ini
sed -i "s|URL = .*|URL = jdbc:mysql://db/l2jmobiusinterlude?useUnicode=true\&characterEncoding=utf-8\&allowPublicKeyRetrieval=true\&useSSL=false\&connectTimeout=10000\&interactiveClient=true\&sessionVariables=wait_timeout=600,interactive_timeout=600\&autoReconnect=true|g" config/Database.ini
sed -i "s|Login = .*|Login = root|g" config/Database.ini
sed -i "s|Password = .*|Password = root|g" config/Database.ini

# Update Server.ini
sed -i "s/LoginHost = .*/LoginHost = login/g" config/Server.ini
sed -i "s/GameserverHostname = .*/GameserverHostname = 0.0.0.0/g" config/Server.ini

# Generate ipconfig.xml
if [ -n "$HOST_IP" ]; then
    echo "<?xml version=\"1.0\" encoding=\"UTF-8\"?>
<gameserver address=\"$HOST_IP\" xmlns:xsi=\"http://www.w3.org/2001/XMLSchema-instance\" xsi:noNamespaceSchemaLocation=\"../data/xsd/ipconfig.xsd\">
    <define subnet=\"127.0.0.0/8\" address=\"127.0.0.1\" />
    <define subnet=\"10.0.0.0/8\" address=\"$HOST_IP\" />
    <define subnet=\"172.16.0.0/12\" address=\"$HOST_IP\" />
    <define subnet=\"192.168.0.0/16\" address=\"$HOST_IP\" />
</gameserver>" > config/ipconfig.xml
else
    cp config/default-ipconfig.xml config/ipconfig.xml
fi

java --enable-preview $(cat java.cfg) -jar ../libs/GameServer.jar
