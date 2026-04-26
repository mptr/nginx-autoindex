ARG NGINX_BASE_VERSION

FROM nginxinc/nginx-unprivileged:$NGINX_BASE_VERSION
USER root

RUN <<-EOF
    apk add nginx-mod-http-xslt-filter;
    cp /etc/nginx/nginx.conf /etc/nginx/nginx.conf.old;
    echo "load_module /etc/nginx/modules/ngx_http_xslt_filter_module.so;" > /etc/nginx/nginx.conf;
    cat /etc/nginx/nginx.conf.old >> /etc/nginx/nginx.conf;
    rm /etc/nginx/nginx.conf.old;
EOF

COPY default.conf /etc/nginx/conf.d/default.conf
COPY autoindex.xslt /etc/nginx/autoindex.xslt

USER nginx
