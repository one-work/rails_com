module Com
  class PingChannel < ApplicationCable::Channel

    def subscribed
      stream_from "com:session:#{object_id}"
      transmit(
        {
          sessionId: "id#{object_id}",
          url: 'https://one.work'
        }
      )
    end

    def unsubscribed
    end

    def ping
    end

  end
end
