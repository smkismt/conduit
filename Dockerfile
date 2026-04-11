FROM ruby:3.4.9-slim-trixie

RUN apt-get update -qq && \
  apt-get install -y  --no-install-recommends build-essential libyaml-dev git libpq-dev vim && \
  apt-get clean && rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY Gemfile /app/
RUN bundle install

COPY . /app

CMD ["rails", "server", "-b", "0.0.0.0"]

