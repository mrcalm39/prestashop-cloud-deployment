FROM prestashop/prestashop:8-apache

RUN cp -a /tmp /opt/ps \
    && sed -i 's#/tmp/#/opt/ps/#g' /opt/ps/docker_run.sh \
    && sed -i 's/Listen 80/Listen 10000/' /etc/apache2/ports.conf \
    && sed -i 's/<VirtualHost \*:80>/<VirtualHost *:10000>/' \
       /etc/apache2/sites-available/000-default.conf

EXPOSE 10000

CMD ["/opt/ps/docker_run.sh"]
