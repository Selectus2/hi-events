# frozen_string_literal: true

class Api::V1::EventSettingsController < Api::V1::BaseController
  before_action :set_event

  def show
    authorize! :read, @event
    setting = @event.event_setting || @event.create_event_setting!
    render json: { data: serialize(setting) }
  end

  def update
    authorize! :update, @event
    setting = @event.event_setting || @event.build_event_setting
    if setting.update(setting_params)
      render json: { data: serialize(setting) }
    else
      render json: { errors: setting.errors.full_messages }, status: :unprocessable_entity
    end
  end

  private

  def set_event
    @event = Event.find(params[:event_id])
  end

  def setting_params
    params.require(:event_setting).permit(
      :pre_checkout_message, :post_checkout_message, :ticket_page_message,
      :continue_button_text, :email_footer_message, :support_email,
      :require_attendee_details, :order_timeout_in_minutes,
      :website_url, :maps_url, :is_online_event, :online_event_connection_details,
      :allow_search_engine_indexing, :seo_title, :seo_description, :seo_keywords,
      :notify_organizer_of_new_orders, :price_display_mode,
      :hide_getting_started_page, :show_share_buttons,
      :is_invoicing_enabled, :invoice_footer_message, :invoice_label,
      :default_payment_provider, :allow_orders_awaiting_offline_payment_to_check_in,
      :homepage_background_color, :homepage_primary_color, :homepage_primary_text_color,
      :homepage_secondary_color, :homepage_secondary_text_color, :show_social_media_handles,
      location_details: {}, social_media_handles: {}
    )
  end
end
