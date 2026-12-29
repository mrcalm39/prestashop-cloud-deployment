FROM prestashop/prestashop:8-apache

RUN cp -a /tmp /opt/ps \
    && sed -i 's#/tmp/#/opt/ps/#g' /opt/ps/docker_run.sh \
    && mkdir /opt/wait \
    && echo 'Installing PrestaShop, please wait.' > /opt/wait/index.html \
    && sed -i '1a php -S 0.0.0.0:10000 -t /opt/wait & WAIT_PID=$!' /opt/ps/docker_run.sh \
    && sed -i 's#exec apache2-foreground#kill $WAIT_PID; sleep 2; exec apache2-foreground#' /opt/ps/docker_run.sh \
    && grep -q 'kill $WAIT_PID' /opt/ps/docker_run.sh \
    && sed -i 's/Listen 80/Listen 10000/' /etc/apache2/ports.conf \
    && sed -i 's/<VirtualHost \*:80>/<VirtualHost *:10000>/' \
       /etc/apache2/sites-available/000-default.conf

EXPOSE 10000

CMD ["/opt/ps/docker_run.sh"]
