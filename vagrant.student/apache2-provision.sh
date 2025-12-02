#
# Copiar ficheros de configuración de apache2 que incluyen:
#
# - apache2.conf,
# - apolo.olimpo.test.conf
# - atenea.olimpo.test.conf
#
# tu código aquí

# apolo.olimpo.test.conf
touch /etc/apache2/sites-available/apolo.olimpo.test.conf
cat <<EOF > /etc/apache2/sites-available/apolo.olimpo.test.conf
<VirtualHost *:80>
    ServerName apolo.olimpo.test
    ServerAlias www.apolo.olimpo.test
    DocumentRoot /var/www/apolo.olimpo.test

    <Directory /var/www/apolo.olimpo.test>
        Options +Indexes +FollowSymLinks
        AllowOverride None
        Require all granted
    </Directory>

    ErrorDocument 404 /var/www/apolo.olimpo.test/messages/404.html
    ErrorDocument 403 /var/www/apolo.olimpo.test/messages/403.html

    ErrorLog ${APACHE_LOG_DIR}/var/www/apolo.olimpo.test/logs/apolo.olimpo.test.error.log
    CustomLog ${APACHE_LOG_DIR}/var/www/apolo.olimpo.test/logs/apolo.olimpo.test.access.log combined
</VirtualHost>

EOF

# atenea.olimpo.test.conf
touch /etc/apache2/sites-available/atenea.olimpo.test.conf
cat <<EOF > /etc/apache2/sites-available/atenea.olimpo.test.conf
<VirtualHost *:80>
    ServerName atenea.olimpo.test
    ServerAlias www.atenea.olimpo.test
    DocumentRoot /var/www/atenea.olimpo.test

    <Directory /var/www/atenea.olimpo.test>
        Options -Indexes +FollowSymLinks
        AllowOverride None
        Require all granted
    </Directory>

    ErrorDocument 404 /var/www/atenea.olimpo.test/messages/404.html
    ErrorDocument 403 /var/www/atenea.olimpo.test/messages/404.html

    ErrorLog ${APACHE_LOG_DIR}/var/www/atenea.olimpo.test/logs/atenea.olimpo.test.error.log
    CustomLog ${APACHE_LOG_DIR}/var/www/atenea.olimpo.test/logs/atenea.olimpo.test.access.log combined
</VirtualHost>
EOF


#---------------------------------------------------
#
# Habilitar los servidores virtuales
#

# tu código aquí

a2ensite apolo.olimpo.test.conf
a2ensite atenea.olimpo.test.conf



#
# Reiniciar el servicio
#

# tu código aquí

systemctl reload apache2