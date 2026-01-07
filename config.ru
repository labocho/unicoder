require "#{File.dirname(__FILE__)}/application"

class Utf8PathInfo
  def initialize(app)
    @app = app
  end

  def call(env)
    %w[PATH_INFO SCRIPT_NAME].each do |key|
      value = env[key]
      next unless value && value.encoding == Encoding::ASCII_8BIT

      env[key] = value.dup.force_encoding(Encoding::UTF_8)
    end
    @app.call(env)
  end
end

use Utf8PathInfo
run Sinatra::Application
