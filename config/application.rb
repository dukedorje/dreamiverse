require_relative "boot"

require "rails/all"
require 'net/http'
require 'open-uri'
require 'digest/sha1'

# Require the gems listed in Gemfile, including any gems
# you've limited to :test, :development, or :production.
Bundler.require(*Rails.groups)

def sha1(string)
  Digest::SHA1.hexdigest string if string.is_a? String
end

# Console Only #
def show_sql
  ActiveRecord::Base.logger = Logger.new(STDOUT)
end

if Object.const_defined?(:Wirble)
  Wirble.init
  Wirble.colorize
end

class DreamLogFormatter < Logger::Formatter
  Format = "[%s(%d)%5s] %s\n" #.encode("ASCII")
  def call(severity, time, progname, msg)
    Format % [time.to_s(:short), $$, severity, msg2str(msg)]
  end
end

MailJetSmtpSettings = {
  address: "in.mailjet.com",
  port: 587,
  user_name: "bd8679e217fe4e656961aebb32796048",
  password: "2246a9925a8909660f1167613810fc43",
  enable_starttls_auto: true
}


module Dreamcatcher
  class Application < Rails::Application
    # Initialize configuration defaults for originally generated Rails version.
    config.load_defaults 5.0

    # Configuration for the application, engines, and railties goes here.
    #
    # These settings can be overridden in specific environments using the files
    # in config/environments, which are processed later.
    #
    # config.time_zone = "Central Time (US & Canada)"
    # config.eager_load_paths << Rails.root.join("extras")

    config.autoload_paths += %W(#{config.root}/lib)
    config.time_zone = "Pacific Time (US & Canada)"
    config.action_mailer.smtp_settings = MailJetSmtpSettings

    config.sass.preferred_syntax = :sass
    config.sass.line_comments = false
    config.sass.cache = false
  end
end
