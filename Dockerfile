# Use official lightweight Nginx image
FROM nginx:alpine

# Set working directory inside container
WORKDIR /usr/share/nginx/html

# Remove default Nginx static files
RUN rm -rf ./*

# Copy all project files (HTML, CSS, etc.) into the container
COPY . .

# Expose container port 80 (HTTP)
EXPOSE 81


# Nginx default CMD will run automatically, so no need to override
