class KafkaProducer
  TOPIC = "user_events"
  def self.publish(event_name, payload)
    event = {
      event: event_name,
      data: payload,
      timestamp: Time.now.utc.iso8601
    }
    KAFKA.deliver_message(event.to_json, topic: TOPIC)
  end
end