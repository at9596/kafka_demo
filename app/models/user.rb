class User < ApplicationRecord
  after_create_commit :publish_created_event

  private

  def publish_created_event
    KafkaProducer.publish("user_created", { user_id: id, email: email })
  end
end
