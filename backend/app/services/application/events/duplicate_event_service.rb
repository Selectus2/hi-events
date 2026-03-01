# frozen_string_literal: true

module Application
  module Events
    class DuplicateEventService
      def initialize(event)
        @event = event
      end

      def call
        new_event = nil

        ActiveRecord::Base.transaction do
          new_event = @event.dup
          new_event.title    = "#{@event.title} (Copy)"
          new_event.status   = "DRAFT"
          new_event.short_id = ShortId.generate
          new_event.save!

          duplicate_settings(new_event)
          duplicate_products(new_event)
          duplicate_questions(new_event)
          duplicate_promo_codes(new_event)
        end

        new_event
      end

      private

      def duplicate_settings(new_event)
        return unless @event.event_setting

        settings = @event.event_setting.dup
        settings.event = new_event
        settings.save!
      end

      def duplicate_products(new_event)
        @event.products.each do |product|
          new_product = product.dup
          new_product.event = new_event
          new_product.save!

          product.product_prices.each do |price|
            new_price = price.dup
            new_price.product = new_product
            new_price.save!
          end
        end
      end

      def duplicate_questions(new_event)
        @event.questions.each do |question|
          new_question = question.dup
          new_question.event = new_event
          new_question.save!
        end
      end

      def duplicate_promo_codes(new_event)
        @event.promo_codes.each do |promo|
          new_promo = promo.dup
          new_promo.event = new_event
          new_promo.save!
        end
      end
    end
  end
end
