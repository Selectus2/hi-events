# frozen_string_literal: true

class EventSerializer
  include JSONAPI::Serializer
  attributes :title, :description, :status, :currency, :timezone,
             :start_date, :end_date, :location, :short_id,
             :location_details, :ticket_quantity_available, :created_at, :updated_at
  belongs_to :organizer, serializer: OrganizerSerializer, if: proc { |record| record.organizer_id.present? }
  has_one    :event_setting, serializer: EventSettingSerializer, if: proc { |record| record.event_setting.present? }
end
