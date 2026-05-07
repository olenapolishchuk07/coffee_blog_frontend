require_relative "boot"
require "rails/all"

Bundler.require(*Rails.groups)

module CoffeeBlog
  class Application < Rails::Application
    config.load_defaults 7.1
    config.autoload_lib(ignore: %w[assets tasks])
    config.time_zone = "Kyiv"
    config.i18n.available_locales = [:en, :uk]
    config.i18n.default_locale = :uk
  end
end
