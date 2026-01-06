# Fluentd stage
FROM amazonlinux:2

RUN yum update -y; \
    yum install -y curl sudo;

RUN curl -fsSL https://fluentd.cdn.cncf.io/sh/install-amazon2-fluent-package5.sh | sh

# CMD ["fluentd", "-c", "/fluentd/etc/fluent.conf"]