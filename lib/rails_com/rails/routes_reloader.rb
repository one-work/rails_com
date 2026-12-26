# frozen_string_literal: true
module RailsCom::Rails
  module RoutesReloader

    def warn_about_missing_controllers
    end

  end
end

Rails::Application::RoutesReloader.prepend RailsCom::Rails::RoutesReloader
