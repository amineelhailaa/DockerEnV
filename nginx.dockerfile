 FROM nginx:stable-alpine
 ENV NGINXUSER=laravel
 ENV NGINXGROUP=laravel


#create the file in our small system or container
 RUN mkdir -p /var/www/html/public 

#copy the file in nginx/default.conf to /etc/nginx/conf.d/default.conf in our container
 ADD nginx/default.conf /etc/nginx/conf.d/default.conf


#change the user to my custom user in the cotainer 
RUN sed -i "s/^user  .*/user ${NGINXUSER};/" /etc/nginx/nginx.conf
RUN adduser -g ${NGINXGROUP} -s /bin/sh -D laravel
 