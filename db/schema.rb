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

ActiveRecord::Schema[8.0].define(version: 2025_07_09_164127) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "captions", force: :cascade do |t|
    t.bigint "clip_id", null: false
    t.text "text"
    t.string "language"
    t.jsonb "styles"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["clip_id"], name: "index_captions_on_clip_id"
  end

  create_table "clips", force: :cascade do |t|
    t.bigint "video_id", null: false
    t.string "title"
    t.integer "start_time"
    t.integer "end_time"
    t.string "status"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["video_id"], name: "index_clips_on_video_id"
  end

  create_table "generated_videos", force: :cascade do |t|
    t.bigint "script_id", null: false
    t.string "status"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["script_id"], name: "index_generated_videos_on_script_id"
  end

  create_table "input_sources", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.string "source_type"
    t.text "source_data"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["user_id"], name: "index_input_sources_on_user_id"
  end

  create_table "scripts", force: :cascade do |t|
    t.bigint "input_source_id", null: false
    t.text "content"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["input_source_id"], name: "index_scripts_on_input_source_id"
  end

  create_table "users", force: :cascade do |t|
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.string "reset_password_token"
    t.datetime "reset_password_sent_at"
    t.datetime "remember_created_at"
    t.string "youtube_access_token"
    t.string "youtube_refresh_token"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["reset_password_token"], name: "index_users_on_reset_password_token", unique: true
  end

  create_table "videos", force: :cascade do |t|
    t.bigint "input_source_id", null: false
    t.string "title"
    t.string "status"
    t.integer "duration"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["input_source_id"], name: "index_videos_on_input_source_id"
  end

  add_foreign_key "captions", "clips"
  add_foreign_key "clips", "videos"
  add_foreign_key "generated_videos", "scripts"
  add_foreign_key "input_sources", "users"
  add_foreign_key "scripts", "input_sources"
  add_foreign_key "videos", "input_sources"
end
