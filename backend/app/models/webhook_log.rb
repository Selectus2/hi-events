# frozen_string_literal: true

class WebhookLog < ApplicationRecord
  belongs_to :webhook
end
