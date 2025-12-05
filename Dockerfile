# Base image
FROM ubuntu:22.04

# Install Nginx and Vim
RUN apt-get update && \
    apt-get install -y nginx vim && \
    apt-get clean

# Remove default nginx html content
RUN rm -rf /var/www/html/*

# Copy your static website files into nginx root
COPY ./static-website/ /var/www/html/

# Expose HTTP port
EXPOSE 80

# Start Nginx in foreground
CMD ["nginx", "-g", "daemon off;"]
