FROM prestashop/prestashop:8-apache AS prestashop_base

FROM prestashop_base

# Explicitly copy the PrestaShop startup script
COPY --from=prestashop_base /tmp/docker_run.sh /tmp/docker_run.sh

# Verify the script exists and configure Apache
RUN test -f /tmp/docker_run.sh \
    && chmod +x /tmp/docker_run.sh \
    && sed -i 's/Listen 80/Listen 10000/' /etc/apache2/ports.conf \
    && sed -i 's/<VirtualHost \*:80>/<VirtualHost *:10000>/' \
       /etc/apache2/sites-available/000-default.conf

EXPOSE 10000
