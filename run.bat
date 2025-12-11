REM choco install openssl
REM npm install -g http-server
REM openssl req -x509 -newkey rsa:2048 -keyout key.pem -out cert.pem -days 365 -nodes -subj "/CN=localhost"

http-server . -S -C cert.pem -K key.pem -p 8443
pause