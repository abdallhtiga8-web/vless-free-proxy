FROM alpine:latest

# تحديث وتثبيت الأدوات الأساسية (مثل curl و unzip)
RUN apk update && apk add curl unzip

# تحميل أحدث إصدار من Xray وتثبيته
RUN curl -L -H "Cache-Control: no-cache" -o /tmp/xray.zip https://github.com/XTLS/Xray-core/releases/latest/download/xray-linux-64.zip && \
    unzip /tmp/xray.zip -d /usr/local/bin/ && \
    chmod +x /usr/local/bin/xray && \
    rm -f /tmp/xray.zip

# نسخ ملف التكوين إلى داخل الحاوية
COPY config.json /usr/local/etc/xray/config.json

# تعريف المنفذ الداخلي الذي ستستمع إليه الحاوية
EXPOSE 8080

# نقطة الدخول: تشغيل Xray
CMD ["/usr/local/bin/xray", "-config", "/usr/local/etc/xray/config.json"]
