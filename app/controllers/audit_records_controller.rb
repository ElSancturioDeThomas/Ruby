# frozen_string_literal: true

class AuditRecordsController < ApplicationController
  def index
    @audit_records = AuditRecord.order(created_at: :desc).limit(200)
  end
end
