# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2026_02_17_081338) do
  create_table "audit_records", force: :cascade do |t|
    t.string "action"
    t.integer "auditable_id", null: false
    t.string "auditable_type", null: false
    t.text "changes_json"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "whodunit"
    t.index ["auditable_type", "auditable_id"], name: "index_audit_records_on_auditable"
  end

  create_table "food_preferences", force: :cascade do |t|
    t.string "category"
    t.datetime "created_at", null: false
    t.text "notes"
    t.datetime "updated_at", null: false
    t.integer "user_id", null: false
    t.string "value"
    t.index ["user_id"], name: "index_food_preferences_on_user_id"
  end

  create_table "users", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "email"
    t.string "name"
    t.datetime "updated_at", null: false
  end

  add_foreign_key "food_preferences", "users"
end
