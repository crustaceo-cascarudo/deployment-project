FROM node:22.19.0 AS build

RUN apt-get update && apt-get install -y git
 
RUN mkdir /opt/app
WORKDIR /opt/app
RUN git clone https://github.com/crustaceo-cascarudo/front-admin.git
WORKDIR /opt/app/front-admin
RUN git switch --detach origin/release
RUN npm ci
RUN npm run build --prod

FROM nginx:1.28.0-alpine3.21
COPY --from=build /opt/app/front-admin/dist/front-admin/browser/ /usr/share/nginx/html
EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]

