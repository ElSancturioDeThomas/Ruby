class FoodPreference < ApplicationRecord
  include Auditable

  belongs_to :user
  has_many :audit_records, as: :auditable

  validates :category, presence: true
end
