# frozen_string_literal: true

module Domain
  module Webhooks
    class WebhookDispatchService
      MAX_RETRIES = 3

      def initialize(webhook:, payload:)
        @webhook = webhook
        @payload = payload
      end

      def dispatch
        log = WebhookLog.create!(
          webhook:    @webhook,
          event_type: @payload[:event],
          payload:    @payload,
          status:     "PENDING"
        )

        begin
          conn = Faraday.new do |f|
            f.options.timeout      = 10
            f.options.open_timeout = 5
          end

          response = conn.post(@webhook.url) do |req|
            req.headers["Content-Type"]  = "application/json"
            req.headers["X-Hi-Events-Signature"] = generate_signature
            req.body = @payload.to_json
          end

          log.update!(
            status:      response.success? ? "SUCCESS" : "FAILED",
            http_status: response.status,
            response:    response.body.truncate(5000)
          )

          response.success?
        rescue Faraday::Error => e
          log.update!(status: "FAILED", response: e.message)
          false
        end
      end

      private

      def generate_signature
        secret = @webhook.secret.presence || ""
        OpenSSL::HMAC.hexdigest("SHA256", secret, @payload.to_json)
      end
    end
  end
end
