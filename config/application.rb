require_relative "boot"

require "rails"
require "active_model/railtie"
require "active_record/railtie"
require "action_controller/railtie"
require "action_view/railtie"

Bundler.require(*Rails.groups)

module Clinicbook
  class Application < Rails::Application
    config.load_defaults 7.2

    # University of Hail clinic runs on Saudi time
    config.time_zone = "Riyadh"
  end
end
