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

ActiveRecord::Schema[7.2].define(version: 2026_12_16_195151) do
  create_table "active_storage_attachments", charset: "utf8mb3", force: :cascade do |t|
    t.string "name", null: false
    t.string "record_type", null: false
    t.bigint "record_id", null: false
    t.bigint "blob_id", null: false
    t.datetime "created_at", precision: nil, null: false
    t.index ["blob_id"], name: "index_active_storage_attachments_on_blob_id"
    t.index ["record_type", "record_id", "name", "blob_id"], name: "index_active_storage_attachments_uniqueness", unique: true
  end

  create_table "active_storage_blobs", charset: "utf8mb3", force: :cascade do |t|
    t.string "key", null: false
    t.string "filename", null: false
    t.string "content_type"
    t.text "metadata"
    t.string "service_name", null: false
    t.bigint "byte_size", null: false
    t.string "checksum", null: false
    t.datetime "created_at", precision: nil, null: false
    t.index ["key"], name: "index_active_storage_blobs_on_key", unique: true
  end

  create_table "active_storage_variant_records", charset: "utf8mb3", force: :cascade do |t|
    t.bigint "blob_id", null: false
    t.string "variation_digest", null: false
    t.index ["blob_id", "variation_digest"], name: "index_active_storage_variant_records_uniqueness", unique: true
  end

  create_table "appointment_statuses", id: :integer, charset: "utf8mb3", collation: "utf8mb3_bin", force: :cascade do |t|
    t.string "status"
    t.datetime "created_at", precision: nil
    t.datetime "updated_at", precision: nil
    t.datetime "deleted_at", precision: nil
    t.integer "appointment_id"
  end

  create_table "appointments", id: :integer, charset: "utf8mb3", collation: "utf8mb3_bin", force: :cascade do |t|
    t.integer "sparc_id"
    t.integer "visit_group_id"
    t.integer "visit_group_position"
    t.integer "position"
    t.string "name"
    t.datetime "start_date", precision: nil
    t.datetime "completed_date", precision: nil
    t.datetime "deleted_at", precision: nil
    t.datetime "created_at", precision: nil
    t.datetime "updated_at", precision: nil
    t.string "contents"
    t.string "type", default: "Appointment"
    t.integer "arm_id"
    t.integer "protocols_participant_id"
    t.index ["arm_id"], name: "index_appointments_on_arm_id"
    t.index ["protocols_participant_id"], name: "index_appointments_on_protocols_participant_id"
    t.index ["sparc_id"], name: "index_appointments_on_sparc_id"
    t.index ["type"], name: "index_appointments_on_type"
  end

  create_table "arms", id: :integer, charset: "utf8mb3", collation: "utf8mb3_bin", force: :cascade do |t|
    t.integer "sparc_id"
    t.integer "protocol_id"
    t.string "name"
    t.integer "visit_count"
    t.integer "subject_count"
    t.datetime "created_at", precision: nil
    t.datetime "updated_at", precision: nil
    t.datetime "deleted_at", precision: nil
    t.boolean "marked_for_deletion", default: false
    t.index ["deleted_at"], name: "index_arms_on_deleted_at"
    t.index ["protocol_id"], name: "index_arms_on_protocol_id"
    t.index ["sparc_id"], name: "index_arms_on_sparc_id"
  end

  create_table "column_preferences", charset: "utf8mb3", collation: "utf8mb3_bin", force: :cascade do |t|
    t.bigint "identity_id", null: false
    t.string "column_name", null: false
    t.boolean "visible", null: false
    t.datetime "created_at", precision: nil, null: false
    t.datetime "updated_at", precision: nil, null: false
    t.index ["identity_id", "column_name"], name: "index_column_preferences_on_identity_id_and_column_name", unique: true
    t.index ["identity_id"], name: "index_column_preferences_on_identity_id"
  end

  create_table "components", id: :integer, charset: "utf8mb3", collation: "utf8mb3_bin", force: :cascade do |t|
    t.string "component"
    t.integer "position"
    t.integer "composable_id"
    t.string "composable_type"
    t.boolean "selected", default: false
    t.datetime "created_at", precision: nil
    t.datetime "updated_at", precision: nil
    t.datetime "deleted_at", precision: nil
    t.index ["composable_id", "composable_type"], name: "index_components_on_composable_id_and_composable_type"
  end

  create_table "delayed_jobs", id: :integer, charset: "utf8mb3", collation: "utf8mb3_bin", force: :cascade do |t|
    t.integer "priority", default: 0, null: false
    t.integer "attempts", default: 0, null: false
    t.text "handler", size: :long, null: false
    t.text "last_error"
    t.datetime "run_at", precision: nil
    t.datetime "locked_at", precision: nil
    t.datetime "failed_at", precision: nil
    t.string "locked_by"
    t.string "queue"
    t.datetime "created_at", precision: nil
    t.datetime "updated_at", precision: nil
    t.index ["priority", "run_at"], name: "delayed_jobs_priority"
  end

  create_table "documents", id: :integer, charset: "utf8mb3", collation: "utf8mb3_bin", force: :cascade do |t|
    t.integer "documentable_id"
    t.string "documentable_type"
    t.datetime "deleted_at", precision: nil
    t.datetime "created_at", precision: nil
    t.datetime "updated_at", precision: nil
    t.string "title"
    t.string "state", default: "Processing"
    t.datetime "last_accessed_at", precision: nil
    t.string "original_filename"
    t.string "content_type"
    t.string "report_type"
    t.text "stack_trace"
    t.index ["documentable_id", "documentable_type"], name: "index_documents_on_documentable_id_and_documentable_type"
  end

  create_table "fulfillments", id: :integer, charset: "utf8mb3", collation: "utf8mb3_bin", force: :cascade do |t|
    t.integer "sparc_id"
    t.integer "line_item_id"
    t.datetime "fulfilled_at", precision: nil
    t.decimal "quantity", precision: 10, scale: 2
    t.string "funding_source"
    t.datetime "created_at", precision: nil
    t.datetime "updated_at", precision: nil
    t.datetime "deleted_at", precision: nil
    t.integer "creator_id"
    t.integer "performer_id"
    t.integer "service_id"
    t.string "service_name"
    t.integer "service_cost"
    t.integer "klok_entry_id"
    t.boolean "invoiced"
    t.datetime "invoiced_date", precision: nil
    t.boolean "credited"
    t.float "percent_subsidy"
    t.integer "time_tracking_id"
    t.index ["creator_id"], name: "index_fulfillments_on_creator_id"
    t.index ["klok_entry_id"], name: "index_fulfillments_on_klok_entry_id"
    t.index ["line_item_id"], name: "index_fulfillments_on_line_item_id"
    t.index ["performer_id"], name: "index_fulfillments_on_performer_id"
    t.index ["service_id"], name: "index_fulfillments_on_service_id"
    t.index ["sparc_id"], name: "index_fulfillments_on_sparc_id"
    t.index ["time_tracking_id"], name: "index_fulfillments_on_time_tracking_id"
  end

  create_table "identity_counters", id: :integer, charset: "utf8mb3", collation: "utf8mb3_bin", force: :cascade do |t|
    t.integer "identity_id"
    t.integer "tasks_count", default: 0
    t.datetime "created_at", precision: nil, null: false
    t.datetime "updated_at", precision: nil, null: false
    t.integer "unaccessed_documents_count", default: 0
    t.index ["identity_id"], name: "index_identity_counters_on_identity_id"
  end

  create_table "imports", id: :integer, charset: "utf8mb3", collation: "utf8mb3_bin", force: :cascade do |t|
    t.string "file"
    t.datetime "created_at", precision: nil, null: false
    t.datetime "updated_at", precision: nil, null: false
    t.string "title"
  end

  create_table "klok_entries", id: false, charset: "utf8mb3", collation: "utf8mb3_bin", force: :cascade do |t|
    t.timestamp "created_at"
    t.integer "project_id", null: false
    t.integer "resource_id"
    t.integer "rate"
    t.date "date"
    t.string "start_time_stamp_formatted"
    t.timestamp "start_time_stamp"
    t.integer "entry_id", null: false
    t.integer "duration"
    t.integer "submission_id"
    t.integer "device_id"
    t.text "comments"
    t.string "end_time_stamp_formatted"
    t.timestamp "end_time_stamp"
    t.integer "rollup_to"
    t.boolean "enabled", default: false
  end

  create_table "klok_people", primary_key: "resource_id", charset: "utf8mb3", collation: "utf8mb3_bin", force: :cascade do |t|
    t.string "name"
    t.string "username"
    t.timestamp "created_at"
  end

  create_table "klok_projects", primary_key: "project_id", charset: "utf8mb3", collation: "utf8mb3_bin", force: :cascade do |t|
    t.string "contact_email"
    t.integer "path"
    t.string "code"
    t.string "contact_phone"
    t.timestamp "updated_at"
    t.string "project_type"
    t.string "name"
    t.integer "parent_id"
    t.timestamp "created_at"
    t.string "contact_name"
    t.integer "rollup_to"
  end

  create_table "line_items", id: :integer, charset: "utf8mb3", collation: "utf8mb3_bin", force: :cascade do |t|
    t.integer "sparc_id"
    t.integer "arm_id"
    t.integer "service_id"
    t.datetime "created_at", precision: nil
    t.datetime "updated_at", precision: nil
    t.datetime "deleted_at", precision: nil
    t.integer "subject_count", default: 0
    t.decimal "quantity_requested", precision: 10, scale: 2, default: "0.0"
    t.string "quantity_type"
    t.datetime "started_at", precision: nil
    t.integer "protocol_id"
    t.string "name"
    t.string "account_number"
    t.string "contact_name"
    t.index ["arm_id"], name: "index_line_items_on_arm_id"
    t.index ["deleted_at"], name: "index_line_items_on_deleted_at"
    t.index ["service_id"], name: "index_line_items_on_service_id"
    t.index ["sparc_id"], name: "index_line_items_on_sparc_id"
  end

  create_table "notes", id: :integer, charset: "utf8mb3", collation: "utf8mb3_bin", force: :cascade do |t|
    t.integer "identity_id"
    t.text "comment"
    t.datetime "deleted_at", precision: nil
    t.datetime "created_at", precision: nil
    t.datetime "updated_at", precision: nil
    t.integer "notable_id"
    t.string "notable_type"
    t.string "reason"
    t.string "kind", default: "note"
    t.index ["identity_id"], name: "index_notes_on_identity_id"
    t.index ["notable_id", "notable_type"], name: "index_notes_on_notable_id_and_notable_type"
  end

  create_table "notifications", id: :integer, charset: "utf8mb3", collation: "utf8mb3_bin", force: :cascade do |t|
    t.integer "sparc_id"
    t.string "action"
    t.string "callback_url"
    t.datetime "created_at", precision: nil
    t.datetime "updated_at", precision: nil
    t.string "kind"
    t.index ["sparc_id"], name: "index_notifications_on_sparc_id"
  end

  create_table "participants", id: :integer, charset: "utf8mb3", collation: "utf8mb3_bin", force: :cascade do |t|
    t.string "first_name", collation: "utf8mb3_unicode_ci"
    t.string "last_name", collation: "utf8mb3_unicode_ci"
    t.string "mrn"
    t.date "date_of_birth"
    t.string "gender"
    t.string "ethnicity"
    t.string "race"
    t.string "address"
    t.string "phone"
    t.datetime "deleted_at", precision: nil
    t.datetime "created_at", precision: nil
    t.datetime "updated_at", precision: nil
    t.integer "total_cost"
    t.string "city"
    t.string "state"
    t.string "zipcode"
    t.string "middle_initial", limit: 1
    t.boolean "deidentified", default: false
    t.index ["deleted_at"], name: "index_participants_on_deleted_at"
    t.index ["mrn"], name: "index_participants_on_mrn"
  end

  create_table "procedure_groups", charset: "utf8mb3", collation: "utf8mb3_bin", force: :cascade do |t|
    t.integer "appointment_id"
    t.integer "sparc_core_id"
    t.datetime "start_time", precision: nil
    t.datetime "end_time", precision: nil
    t.datetime "created_at", precision: nil, null: false
    t.datetime "updated_at", precision: nil, null: false
    t.index ["appointment_id"], name: "fk_rails_e5c5e38225"
  end

  create_table "procedures", id: :integer, charset: "utf8mb3", collation: "utf8mb3_bin", force: :cascade do |t|
    t.integer "sparc_id"
    t.integer "appointment_id"
    t.string "service_name"
    t.integer "service_cost"
    t.integer "service_id"
    t.string "status", default: "unstarted"
    t.datetime "completed_date", precision: nil
    t.string "billing_type"
    t.integer "sparc_core_id"
    t.string "sparc_core_name"
    t.datetime "deleted_at", precision: nil
    t.datetime "created_at", precision: nil
    t.datetime "updated_at", precision: nil
    t.integer "visit_id"
    t.integer "performer_id"
    t.datetime "incompleted_date", precision: nil
    t.boolean "invoiced"
    t.datetime "invoiced_date", precision: nil
    t.string "funding_source"
    t.boolean "credited"
    t.float "percent_subsidy"
    t.integer "position"
    t.index ["appointment_id"], name: "index_procedures_on_appointment_id"
    t.index ["completed_date"], name: "index_procedures_on_completed_date"
    t.index ["service_id"], name: "index_procedures_on_service_id"
    t.index ["sparc_id"], name: "index_procedures_on_sparc_id"
    t.index ["visit_id"], name: "index_procedures_on_visit_id"
  end

  create_table "protocols", id: :integer, charset: "utf8mb3", collation: "utf8mb3_bin", force: :cascade do |t|
    t.integer "sparc_id"
    t.string "sponsor_name"
    t.string "udak_project_number"
    t.datetime "start_date", precision: nil
    t.datetime "end_date", precision: nil
    t.datetime "recruitment_start_date", precision: nil
    t.datetime "recruitment_end_date", precision: nil
    t.datetime "created_at", precision: nil
    t.datetime "updated_at", precision: nil
    t.datetime "deleted_at", precision: nil
    t.integer "study_cost"
    t.integer "sub_service_request_id"
    t.integer "unaccessed_documents_count", default: 0
    t.index ["deleted_at"], name: "index_protocols_on_deleted_at"
    t.index ["sparc_id"], name: "index_protocols_on_sparc_id"
    t.index ["sub_service_request_id"], name: "index_protocols_on_sub_service_request_id"
  end

  create_table "protocols_participants", charset: "utf8mb3", force: :cascade do |t|
    t.bigint "protocol_id"
    t.bigint "participant_id"
    t.bigint "arm_id"
    t.integer "sparc_id"
    t.string "status"
    t.datetime "deleted_at", precision: nil
    t.datetime "created_at", precision: nil, null: false
    t.datetime "updated_at", precision: nil, null: false
    t.string "external_id"
    t.string "recruitment_source"
    t.boolean "deletable", default: true
    t.index ["arm_id"], name: "index_protocols_participants_on_arm_id"
    t.index ["participant_id"], name: "index_protocols_participants_on_participant_id"
    t.index ["protocol_id", "participant_id"], name: "index_protocols_participants_on_protocol_id_and_participant_id"
    t.index ["protocol_id"], name: "index_protocols_participants_on_protocol_id"
  end

  create_table "sessions", id: :integer, charset: "utf8mb3", collation: "utf8mb3_bin", force: :cascade do |t|
    t.string "session_id", null: false
    t.text "data"
    t.datetime "created_at", precision: nil
    t.datetime "updated_at", precision: nil
    t.index ["session_id"], name: "index_sessions_on_session_id", unique: true
    t.index ["updated_at"], name: "index_sessions_on_updated_at"
  end

  create_table "tasks", id: :integer, charset: "utf8mb3", collation: "utf8mb3_bin", force: :cascade do |t|
    t.date "due_at"
    t.boolean "complete", default: false
    t.datetime "deleted_at", precision: nil
    t.datetime "created_at", precision: nil
    t.datetime "updated_at", precision: nil
    t.integer "identity_id"
    t.integer "assignee_id"
    t.string "assignable_type"
    t.integer "assignable_id"
    t.text "body"
    t.index ["assignable_id", "assignable_type"], name: "index_tasks_on_assignable_id_and_assignable_type"
    t.index ["assignee_id"], name: "index_tasks_on_assignee_id"
    t.index ["identity_id"], name: "index_tasks_on_identity_id"
  end

  create_table "time_tracking_protocols", charset: "utf8mb3", force: :cascade do |t|
    t.integer "identity_id"
    t.integer "protocol_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "working_title"
    t.boolean "favorite", default: false
  end

  create_table "time_trackings", charset: "utf8mb3", force: :cascade do |t|
    t.integer "protocol_id"
    t.integer "sub_service_request_id"
    t.integer "line_item_id"
    t.integer "identity_id"
    t.date "date"
    t.datetime "started_at"
    t.datetime "ended_at"
    t.decimal "quantity", precision: 10, scale: 2
    t.string "comments"
    t.string "text"
    t.string "status"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "component_name"
  end

  create_table "users", id: :integer, charset: "utf8mb3", collation: "utf8mb3_bin", force: :cascade do |t|
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.string "reset_password_token"
    t.datetime "reset_password_sent_at", precision: nil
    t.datetime "remember_created_at", precision: nil
    t.integer "sign_in_count", default: 0, null: false
    t.datetime "current_sign_in_at", precision: nil
    t.datetime "last_sign_in_at", precision: nil
    t.string "current_sign_in_ip"
    t.string "last_sign_in_ip"
    t.datetime "created_at", precision: nil
    t.datetime "updated_at", precision: nil
    t.string "first_name"
    t.string "last_name"
    t.string "time_zone", default: "Eastern Time (US & Canada)"
    t.integer "tasks_count", default: 0
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["reset_password_token"], name: "index_users_on_reset_password_token", unique: true
  end

  create_table "versions", id: :integer, charset: "utf8mb3", collation: "utf8mb3_bin", force: :cascade do |t|
    t.string "item_type", null: false
    t.integer "item_id", null: false
    t.string "event", null: false
    t.string "whodunnit"
    t.text "object"
    t.datetime "created_at", precision: nil
    t.text "object_changes"
    t.index ["item_type", "item_id"], name: "index_versions_on_item_type_and_item_id"
  end

  create_table "visit_groups", id: :integer, charset: "utf8mb3", collation: "utf8mb3_bin", force: :cascade do |t|
    t.integer "sparc_id"
    t.integer "arm_id"
    t.integer "position"
    t.string "name"
    t.integer "day"
    t.integer "window_before", default: 0
    t.integer "window_after", default: 0
    t.datetime "created_at", precision: nil
    t.datetime "updated_at", precision: nil
    t.datetime "deleted_at", precision: nil
    t.index ["arm_id"], name: "index_visit_groups_on_arm_id"
    t.index ["deleted_at"], name: "index_visit_groups_on_deleted_at"
    t.index ["position"], name: "index_visit_groups_on_position"
    t.index ["sparc_id"], name: "index_visit_groups_on_sparc_id"
  end

  create_table "visits", id: :integer, charset: "utf8mb3", collation: "utf8mb3_bin", force: :cascade do |t|
    t.integer "sparc_id"
    t.integer "line_item_id"
    t.integer "visit_group_id"
    t.integer "research_billing_qty"
    t.integer "insurance_billing_qty"
    t.integer "effort_billing_qty"
    t.datetime "created_at", precision: nil
    t.datetime "updated_at", precision: nil
    t.datetime "deleted_at", precision: nil
    t.index ["deleted_at"], name: "index_visits_on_deleted_at"
    t.index ["line_item_id"], name: "index_visits_on_line_item_id"
    t.index ["sparc_id"], name: "index_visits_on_sparc_id"
    t.index ["visit_group_id"], name: "index_visits_on_visit_group_id"
  end

  add_foreign_key "active_storage_attachments", "active_storage_blobs", column: "blob_id"
  add_foreign_key "active_storage_variant_records", "active_storage_blobs", column: "blob_id"
  add_foreign_key "procedure_groups", "appointments"
end
