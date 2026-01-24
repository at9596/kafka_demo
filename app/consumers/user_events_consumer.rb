require "json"

class UserEventsConsumer
  def self.start
    consumer = KAFKA.consumer(group_id: "user-events-group")
    consumer.subscribe("user_events")

    consumer.each_message do |message|
      payload = JSON.parse(message.value)

      case payload["event"]
      when "user_created"
        puts "🔥 User Created Event Received:"
        puts payload["data"]
      end
    end
  end
end