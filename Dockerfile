# Use lightweight Nginx image to serve static HTML
FROM nginx:alpine

# Remove default Nginx static assets
RUN rm -rf /usr/share/nginx/html/*

# Copy your index.html (and any future static assets) to Nginx web root
COPY index.html /usr/share/nginx/html/index.html

# Configure Nginx to listen on port 8080 (Render default)
RUN sed -i 's/listen  *80;/listen 8080;/g' /etc/nginx/conf.d/default.conf

EXPOSE 8080

CMD ["nginx", "-g", "daemon off;"]
