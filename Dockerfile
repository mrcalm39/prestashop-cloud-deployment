
FROM prestashop/prestashop:8-apache

# Preserve the original PrestaShop startup script in /tmp.
# Create another copy in a stable executable location.
RUN cp /tmp/docker_run.sh /usr/local/bin/prestashop-start.sh \
    && chmod +x /usr/local/bin/prestashop-start.sh \
    && sed -i 's/Listen 80/Listen 10000/' /etc/apache2/ports.conf \
    && sed -i 's/<VirtualHost \*:80>/<VirtualHost *:10000>/' \
       /etc/apache2/sites-available/000-default.conf

# Use the copied startup script.
CMD ["/usr/local/bin/prestashop-start.sh"]

EXPOSE 10000
