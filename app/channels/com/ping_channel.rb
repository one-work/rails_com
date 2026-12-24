module Com
  class PingChannel < ApplicationCable::Channel

    def subscribed
      stream_from "com:session:#{object_id}"
    end

    def unsubscribed
    end

  end
end
