# frozen_string_literal: true

module PaginationHelper
  extend ActiveSupport::Concern

  DEFAULT_PER_PAGE = 25
  MAX_PER_PAGE     = 100

  def paginate(scope)
    page     = [params.fetch(:page, 1).to_i, 1].max
    per_page = [[params.fetch(:per_page, DEFAULT_PER_PAGE).to_i, 1].max, MAX_PER_PAGE].min
    total    = scope.count

    records = scope.offset((page - 1) * per_page).limit(per_page)

    meta = {
      current_page:  page,
      per_page:      per_page,
      total:         total,
      total_pages:   (total.to_f / per_page).ceil,
      has_next_page: page * per_page < total,
      has_prev_page: page > 1
    }

    [records, meta]
  end
end
