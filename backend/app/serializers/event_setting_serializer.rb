# frozen_string_literal: true

class EventSettingSerializer
  include JSONAPI::Serializer
  attributes :pre_checkout_message, :post_checkout_message, :ticket_page_message,
             :continue_button_text, :email_footer_message, :support_email,
             :require_attendee_details, :order_timeout_in_minutes,
             :website_url, :maps_url, :homepage_background_color,
             :homepage_primary_text_color, :homepage_primary_color,
             :homepage_secondary_text_color, :homepage_secondary_color,
             :is_online_event, :online_event_connection_details,
             :allow_search_engine_indexing, :seo_title, :seo_description, :seo_keywords,
             :notify_organizer_of_new_orders, :price_display_mode,
             :hide_getting_started_page, :show_share_buttons,
             :is_invoicing_enabled, :default_payment_provider,
             :allow_orders_awaiting_offline_payment_to_check_in,
             :social_media_handles, :show_social_media_handles, :location_details
end
