FROM nginx:alpine
RUN rm -rf /usr/share/nginx/html/
COPY Calculator.html /usr/share/nginx/html/index.html
COPY Calculator.css /usr/share/nginx/html/Calculator.css
COPY Calculator.js /usr/share/nginx/html/Calculator.js
EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
