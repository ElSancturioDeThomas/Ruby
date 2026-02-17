class AuditRecord < ApplicationRecord
  belongs_to :auditable, polymorphic: true
end
