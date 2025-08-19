# PROOVEDCODE FRONTEND DOCKERFILE


# BUILD STAGE

FROM node:22-alpine AS builder

WORKDIR /app

COPY package*.json ./

RUN npm install

COPY . .

COPY .env .env

RUN npm run build


# RUN STAGE

FROM nginx:1.28-alpine

RUN addgroup --system app && adduser --system app --ingroup app

COPY --from=builder /app/build /usr/share/nginx/html

RUN chown -R app:app /usr/share/nginx/html

USER app

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
