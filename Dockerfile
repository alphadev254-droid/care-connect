FROM node:22-bookworm-slim AS builder

WORKDIR /app

COPY package.json package-lock.json ./

RUN npm ci --include=dev

COPY . .

ARG VITE_API_URL
ARG VITE_APP_NAME
ARG VITE_PAYCHANGU_PUBLIC_KEY
ARG VITE_RESCHEDULE_CUTOFF_HOURS
ARG VITE_MAX_RESCHEDULES_PER_APPOINTMENT
ARG VITE_CANCELLATION_CUTOFF_HOURS

RUN npm run build

FROM nginx:alpine

COPY --from=builder /app/dist /usr/share/nginx/html

COPY nginx.conf /etc/nginx/conf.d/default.conf

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
