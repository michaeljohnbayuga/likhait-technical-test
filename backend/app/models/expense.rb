class Expense < ApplicationRecord
  belongs_to :category

  scope :by_year_and_month, ->(year, month) {
    start_date = Date.new(year.to_i, month.to_i, 1)
    end_date = start_date.end_of_month
    where(created_at: start_date.beginning_of_day..end_date.end_of_day)
  }
end
