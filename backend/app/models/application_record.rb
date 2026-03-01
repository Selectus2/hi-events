# frozen_string_literal: true

class ApplicationRecord < ActiveRecord::Base
  primary_abstract_class

  # Make discard use deleted_at column (matching Laravel schema)
  include Discard::Model
  self.discard_column = :deleted_at

  default_scope -> { kept }
end
