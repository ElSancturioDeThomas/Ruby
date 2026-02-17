# frozen_string_literal: true

module Auditable
  extend ActiveSupport::Concern

  included do
    after_create :audit_create
    after_update :audit_update
    before_destroy :capture_attributes_for_audit
    after_destroy :audit_destroy

    attr_accessor :_audit_destroyed_attributes
  end

  class_methods do
    def whodunit
      Thread.current[:audit_whodunit] || "System"
    end

    def whodunit=(value)
      Thread.current[:audit_whodunit] = value
    end
  end

  private

  def audit_create
    create_audit_record(action: "create", changes: attributes.except("created_at", "updated_at"))
  end

  def audit_update
    return if saved_changes.empty?

    create_audit_record(action: "update", changes: saved_changes)
  end

  def capture_attributes_for_audit
    self._audit_destroyed_attributes = attributes.dup
  end

  def audit_destroy
    create_audit_record(
      action: "destroy",
      changes: _audit_destroyed_attributes || {},
      auditable_type: self.class.name,
      auditable_id: id
    )
  end

  def create_audit_record(action:, changes:, auditable_type: nil, auditable_id: nil)
    attrs = {
      action: action,
      changes_json: changes.to_json,
      whodunit: self.class.whodunit
    }
    if auditable_type && auditable_id
      attrs[:auditable_type] = auditable_type
      attrs[:auditable_id] = auditable_id
    else
      attrs[:auditable] = self
    end
    AuditRecord.create!(attrs)
  rescue => e
    Rails.logger.error "[Auditable] Failed to create audit record: #{e.message}"
  end
end
