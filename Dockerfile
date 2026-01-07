FROM ruby:4.0.0

WORKDIR /app

COPY Gemfile Gemfile.lock ./
RUN bundle install

COPY . .

EXPOSE 9292
CMD ["bundle", "exec", "puma", "config.ru", "-b", "tcp://0.0.0.0:9292"]
