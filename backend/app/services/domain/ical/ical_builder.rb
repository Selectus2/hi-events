# frozen_string_literal: true

class Domain::Ical::IcalBuilder
  def initialize(event)
    @event = event
  end

  def build
    lines = [
      "BEGIN:VCALENDAR", "VERSION:2.0", "PRODID:-//Hi.Events//EN",
      "CALSCALE:GREGORIAN", "METHOD:PUBLISH", "BEGIN:VEVENT",
      "UID:#{@event.short_id}@hi.events", "DTSTAMP:#{fmt(Time.current)}"
    ]
    lines << "DTSTART;TZID=#{@event.timezone}:#{fmt(@event.start_date)}" if @event.start_date
    lines << "DTEND;TZID=#{@event.timezone}:#{fmt(@event.end_date)}"     if @event.end_date
    lines << "SUMMARY:#{esc(@event.title)}"
    lines << "DESCRIPTION:#{esc(@event.description.to_s.gsub("\n", "\\n"))}"
    lines << "LOCATION:#{esc(location_string)}" if @event.location_details.present?
    lines += ["END:VEVENT", "END:VCALENDAR"]
    lines.join("\r\n")
  end

  private

  def fmt(dt) = dt.utc.strftime("%Y%m%dT%H%M%SZ")
  def esc(s)  = s.to_s.gsub(",", "\\,").gsub(";", "\\;")
  def location_string
    loc = @event.location_details
    [loc["venue_name"], loc["address_line_1"], loc["city"], loc["country"]].compact.join(", ")
  end
end
