FROM node:alpine AS build
WORKDIR /app
# 의존성 파일만 먼저 복사 / 의존성 설치
COPY package.json package-lock.json ./
RUN npm install --silent
# 소스 전체 복사 / build 파일 생성
COPY . /app
RUN npm run build

FROM nginx:alpine
# build 결과물 Nginx 기본루트로 복사 / 커스텀 Nginx설정 적용 (/api 프록시 등)
COPY --from=build ./app/build /usr/share/nginx/html
COPY ./nginx/nginx.conf /etc/nginx/conf.d/default.conf
# 컨테이너 시작 시 Nginx 실행, 포그라운드 실행 (Docker 컨테이너에서 필수)
ENTRYPOINT ["nginx", "-g", "daemon off;"]