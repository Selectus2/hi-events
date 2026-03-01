# frozen_string_literal: true

module Filterable
  extend ActiveSupport::Concern

  SAFE_OPERATORS = %w[eq ne lt lte gt gte like ilike in].freeze

  class_methods do
    # params: { first_name: { op: "like", val: "John" }, status: { op: "eq", val: "COMPLETED" } }
    def filter_by(filter_params)
      return all if filter_params.blank?

      scope = all
      filter_params.each do |column, opts|
        col = column.to_s
        next unless column_names.include?(col)

        op  = opts[:op].to_s.downcase
        val = opts[:val]
        next unless SAFE_OPERATORS.include?(op)

        case op
        when "like"  then scope = scope.where("#{table_name}.#{col} LIKE ?", "%#{val}%")
        when "ilike" then scope = scope.where("#{table_name}.#{col} ILIKE ?", "%#{val}%")
        when "in"    then scope = scope.where(col => val.to_s.split(","))
        when "ne"    then scope = scope.where.not(col => val)
        else              scope = scope.where("#{table_name}.#{col} #{op_to_sql(op)} ?", val)
        end
      end
      scope
    end

    def sort_by_param(sort_param)
      return order(created_at: :desc) if sort_param.blank?

      column, direction = sort_param.to_s.split(":")
      return order(created_at: :desc) unless column_names.include?(column)

      direction = direction&.downcase == "asc" ? :asc : :desc
      order(column => direction)
    end

    private

    def op_to_sql(op)
      { "eq" => "=", "lt" => "<", "lte" => "<=", "gt" => ">", "gte" => ">=" }.fetch(op, "=")
    end
  end
end
