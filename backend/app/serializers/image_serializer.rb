# frozen_string_literal: true

class ImageSerializer
  include JSONAPI::Serializer
  attributes :image_type, :filename, :disk, :path, :size, :mime_type, :created_at
end
