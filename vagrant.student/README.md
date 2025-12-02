# Laboratorio web 1: Sitios virtuales

## Utilización

Ejecutaremos:

   vagrant up

Tendremos dos máquinas virtuales:

- `dns`

- `web`

## Contenido

Contiene los siguientes archivos:

- `README.md`, este fichero

- `Vagrantfile`, proyecto de Vagrant

- `apache2-provision.sh` con la provisión del servidor web

- `dns-provision.sh` con la provisión del servidor DNS

Contiene los subdirectorios:

- `files/apolo.olimpo.test` raíz de documentos web de dicho sitio.

- `files/atenea.olimpo.test` raíz de documentos web de dicho sitio.

- `files/mercurio.olimpo.test` configuración servidor web

- `files/ns1.olimpo.test` configuración servidor DNS

Cambios realizados:

- /vagrant.student/files/ns1.olimpo.test/olimpo.test.dns: Se han agregado las dos líneas de alias de para mercurio.olimpo.test desde apolo.olimpo.test y atenea.olimpo.test.

- Se ha creado /vagrant.student/files/apolo.olimpo.test/messages/404.html.

- Se ha creado /vagrant.student/files/apolo.olimpo.test/logs para almacenar los dos archivos de logs de errores de apolo.

- Se ha agregado a /apache2-provision.sh la configuracion de apache para apolo. Se agrega el +Indexes para cumplir que muestre el listado al no solicitar nada.

- Se ha configurado atenea, con sus especificaciones. 

- Se ha configurado la máquina host para que lea la dirección, agregándola desde /etc/hosts