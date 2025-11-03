# Use official nginx image as base
FROM nginx:stable-alpine

# Remove default nginx content
RUN rm -rf /usr/share/nginx/html/*

# Copy our static app into nginx's html folder
COPY ./CI-CD-WebApp /usr/share/nginx/html

# Expose port 80 (nginx)
EXPOSE 80

# Default command (nginx in foreground)
CMD ["nginx", "-g", "daemon off;"]
