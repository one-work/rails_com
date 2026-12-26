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
      logger.debug "\e[35m  ENV: #{ENV.to_h}  \e[0m"
    end

    def unsubscribed
    end

    def ping
    end

    private
    def url
      "https://3000-#{ENV['AGENT_RUNTIME_SANDBOX_ID']}.ap-guangzhou.tencentags.com"
    end

  end
end
