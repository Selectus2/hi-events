# frozen_string_literal: true

class GenerateExportJob < ApplicationJob
  queue_as :exports

  def perform(resource:, event_id:, format: "csv", user_id:)
    event = Event.find(event_id)
    user  = User.find(user_id)

    data, content_type, extension = generate(event, resource, format)

    blob = ActiveStorage::Blob.create_and_upload!(
      io:           StringIO.new(data),
      filename:     "#{resource}-#{event.short_id}-#{Date.today}.#{extension}",
      content_type: content_type
    )

    url = Rails.application.routes.url_helpers.rails_blob_url(blob, only_path: false)
    UserMailer.export_ready(user: user, blob_url: url).deliver_now
  end

  private

  def generate(event, resource, format)
    if format == "xlsx"
      exporter_class = case resource
                       when "attendees" then Exporters::AttendeesXlsxExporter
                       when "orders"    then Exporters::OrdersXlsxExporter
                       else raise ArgumentError, "No XLSX exporter for: #{resource}"
                       end
      [exporter_class.new(event).export,
       "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet",
       "xlsx"]
    else
      exporter_class = case resource
                       when "attendees"        then Exporters::AttendeesCsvExporter
                       when "orders"           then Exporters::OrdersCsvExporter
                       when "question_answers" then Exporters::QuestionAnswersCsvExporter
                       else raise ArgumentError, "Unknown resource: #{resource}"
                       end
      [exporter_class.new(event).export, "text/csv", "csv"]
    end
  end
end
