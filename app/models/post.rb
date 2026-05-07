class Post < ApplicationRecord
  CATEGORIES = %w[recipes ingredients places other].freeze

  validates :title,    presence: { message: "не може бути порожнім" }
  validates :body,     presence: { message: "не може бути порожнім" }
  validates :category, inclusion: { in: CATEGORIES, message: "невірна категорія" }

  scope :by_category, ->(cat) { where(category: cat) if cat.present? }
end
