# Build stage for compiling the Frontend app
FROM node:24-alpine AS build
WORKDIR /app
ENV PATH /app/node_modules/.bin:$PATH
COPY package.json ./
COPY package-lock.json ./
RUN npm ci
COPY . ./
RUN npm run build

FROM nginxinc/nginx-unprivileged:stable-alpine-slim AS final
USER nginx
COPY --from=build /app/nginx.conf /etc/nginx/nginx.conf
COPY --from=build /app/build /usr/share/nginx/html
# --------- only for those using react router ----------
# if you are using react router 
# you need to overwrite the default nginx configurations
# remove default nginx configuration file
#RUN rm /etc/nginx/conf.d/default.conf
# replace with custom one
#COPY ./nginx.conf /etc/nginx/conf.d
# --------- /only for those using react router ----------
# COPY /licenses /app/licenses
EXPOSE 8080
CMD ["nginx", "-g", "daemon off;"]