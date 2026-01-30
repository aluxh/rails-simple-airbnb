class Flat < ApplicationRecord
  validates :name, presence: true
  validates :number_of_guests, numericality: { only_integer: true, greater_than_or_equal_to: 1, less_than_or_equal_to: 6 }
end
