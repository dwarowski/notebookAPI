# Этап 1: билд гемов
FROM ruby:3.4.5-alpine AS builder

RUN apk add --no-cache \
  build-base \
  postgresql-dev \
  tzdata \
  git \
  yaml-dev

WORKDIR /app

ENV RAILS_ENV=production
ENV BUNDLE_WITHOUT="development:test"

COPY Gemfile Gemfile.lock ./
RUN bundle config set without 'development test'
RUN bundle install --retry=3

COPY . .

FROM ruby:3.4.5-alpine

RUN apk add --no-cache \
  postgresql-client \
  tzdata \
  bash

WORKDIR /app

COPY --from=builder /usr/local/bundle /usr/local/bundle
COPY --from=builder /app /app


# Создаем пользователя без root
RUN addgroup -g 1000 app && \
    adduser -D -u 1000 -G app app && \
    chown -R app:app /app
USER app

EXPOSE 3000

ENV RAILS_ENV=production
CMD ["bin/rails", "server"]
