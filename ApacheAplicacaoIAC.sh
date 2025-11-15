#!/bin/bash
echo "Iniciando atualização..."
apt upgrade -y
echo "Instalando o apache"
apt install apache2 -y
echo "Instalando o unzip"
apt install unzip -y
echo "baixando o site exemplo via URL"
wget -P /tmp/ https://github.com/denilsonbonatti/linux-site-dio/archive/refs/heads/main.zip
echo "descomprimindo arquivos"
unzip /tmp/main.zip -d /tmp/
echo "Copiando arquivos para o diretorio padrão do apache HTTP"
cp -R /tmp/linux-site-dio-main/* /var/www/html/
echo "Processo finalizado..."


