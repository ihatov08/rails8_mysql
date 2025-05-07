# syntax=docker/dockerfile:1
# check=error=true

# This Dockerfile is designed for production, not development. Use with Kamal or build'n'run by hand:
# docker build -t sample_app .
# docker run -d -p 80:80 -e RAILS_MASTER_KEY=<value from config/master.key> --name sample_app sample_app

# For a containerized dev environment, see Dev Containers: https://guides.rubyonrails.org/getting_started_with_devcontainer.html

# Make sure RUBY_VERSION matches the Ruby version in .ruby-version
ARG RUBY_VERSION=3.3.2
FROM docker.io/library/ruby:$RUBY_VERSION-slim AS base

# Install base packages
RUN apt-get update -qq && \
    apt-get install --no-install-recommends -y curl default-mysql-client libjemalloc2 libvips ruby-dev build-essential libjemalloc-dev libgmp-dev --no-install-recommends libmariadb-dev && \
    rm -rf /var/lib/apt/lists /var/cache/apt/archives

WORKDIR /apps8-d2

COPY Gemfile /apps8-d2/Gemfile
COPY Gemfile.lock /apps8-d2/Gemfile.lock

RUN bundle install

COPY . .

EXPOSE 3000

# Start the main process.
CMD ["rails", "server", "-b", "0.0.0.0"]