class User < ApplicationRecord
  include Auditable

  has_many :food_preferences, dependent: :destroy
  has_many :audit_records, as: :auditable

  validates :name, presence: true
end
