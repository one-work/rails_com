module RailsCom::ActionDispatch
  module RouteSet

    def missing_controller_messages
      []
    end

  end
end

ActionDispatch::Routing::RouteSet.prepend RailsCom::ActionDispatch::RouteSet
