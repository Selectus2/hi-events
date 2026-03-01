class CreateEventSettings < ActiveRecord::Migration[7.2]
  def change
    create_table :event_settings do |t|
      t.references :event, null: false, foreign_key: { on_delete: :cascade }
      t.text    :pre_checkout_message
      t.text    :post_checkout_message
      t.text    :ticket_page_message
      t.string  :continue_button_text, limit: 100
      t.text    :email_footer_message
      t.string  :support_email, limit: 255
      t.boolean :require_attendee_details, default: true, null: false
      t.integer :order_timeout_in_minutes, default: 15, null: false
      t.string  :website_url, limit: 400
      t.string  :maps_url, limit: 400
      t.string  :homepage_background_color, limit: 20
      t.string  :homepage_body_background_color, limit: 100
      t.string  :homepage_background_type, limit: 30, default: "COLOR"
      t.string  :homepage_primary_text_color, limit: 20
      t.string  :homepage_primary_color, limit: 20
      t.string  :homepage_secondary_text_color, limit: 20
      t.string  :homepage_secondary_color, limit: 20
      t.jsonb   :location_details
      t.text    :online_event_connection_details
      t.boolean :is_online_event, default: false, null: false
      t.boolean :allow_search_engine_indexing, default: true, null: false
      t.string  :seo_title, limit: 255
      t.string  :seo_description, limit: 255
      t.string  :seo_keywords, limit: 255
      t.jsonb   :social_media_handles
      t.boolean :show_social_media_handles
      t.boolean :notify_organizer_of_new_orders, default: true, null: false
      t.string  :price_display_mode, default: "INCLUSIVE", null: false, limit: 255
      t.boolean :hide_getting_started_page, default: false, null: false
      t.boolean :show_share_buttons, default: true, null: false
      t.boolean :allow_orders_awaiting_offline_payment_to_check_in, default: false
      # Invoicing settings
      t.boolean :is_invoicing_enabled,     default: false
      t.text    :invoice_footer_message
      t.text    :invoice_label
      t.string  :invoice_prefix,           limit: 20
      t.integer :invoice_start_number,     default: 1
      t.boolean :require_billing_address,  default: true
      t.string  :organization_name
      t.text    :organization_address
      t.text    :invoice_tax_details
      t.text    :offline_payment_instructions
      t.integer :invoice_payment_terms_days
      t.text    :invoice_notes
      t.jsonb   :payment_providers,        default: ["STRIPE"]
      t.string  :default_payment_provider, default: "STRIPE"
      t.string  :product_page_message
      t.timestamp :deleted_at
      t.timestamps null: false
    end

    add_index :event_settings, :event_id
  end
end
