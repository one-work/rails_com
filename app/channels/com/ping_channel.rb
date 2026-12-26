module Com
  class PingChannel < ApplicationCable::Channel

    def subscribed
      stream_from "com:session:#{object_id}"
      transmit(
        {
          sessionId: "id#{object_id}",
          url: url
        }
      )
      logger.debug "\e[35m  ENV: #{url}  \e[0m"
    end

    def unsubscribed
    end

    def ping
    end

    private
    def url
      req = connection.request
      "#{req.protocol}://#{req.host_with_port}"
    end

  end
end
