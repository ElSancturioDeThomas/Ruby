class CreateAuditRecords < ActiveRecord::Migration[8.1]
  def change
    create_table :audit_records do |t|
      t.references :auditable, polymorphic: true, null: false
      t.string :action
      t.text :changes_json
      t.string :whodunit

      t.timestamps
    end
  end
end
