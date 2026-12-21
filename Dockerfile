FROM nginx:1.27-alpine

# Copy custom non-root Nginx configuration and static site
COPY nginx.conf /etc/nginx/nginx.conf
COPY html/ /usr/share/nginx/html/

# Ensure non-root user owns the web root and cache directories
RUN chown -R nginx:nginx /usr/share/nginx/html /var/cache/nginx /var/log/nginx

# Run as non-root user (best practice)
USER nginx

EXPOSE 8080

# Built-in container health monitoring
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
  CMD wget -qO- http://127.0.0.1:8080/health || exit 1
