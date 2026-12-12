# Stage 1: Build
# Pinned to the build platform so the static output is produced natively once
# for all target architectures instead of under emulation.
FROM --platform=$BUILDPLATFORM docker.io/library/node:lts-alpine AS build
WORKDIR /app
COPY package*.json ./
RUN npm install
COPY . .
RUN npm run build

# Stage 2: Runtime (one image per target platform)
FROM docker.io/library/nginx:alpine
# Copy the build output from Astro 
COPY --from=build /app/dist /usr/share/nginx/html
EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
