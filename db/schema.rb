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

ActiveRecord::Schema[7.0].define(version: 2023_09_02_222558) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "plpgsql"

  create_table "authentications", force: :cascade do |t|
    t.string "provider", limit: 255
    t.string "uid", limit: 255
    t.integer "user_id"
    t.datetime "created_at", precision: nil
    t.datetime "updated_at", precision: nil
    t.boolean "default_sharing", default: false
    t.index ["provider", "uid"], name: "index_authentications_on_provider_and_uid"
    t.index ["user_id"], name: "index_authentications_on_user_id"
  end

  create_table "blacklist_words", force: :cascade do |t|
    t.string "word", limit: 255
    t.string "kind", limit: 255
    t.index ["word"], name: "index_black_list_words_on_word"
  end

  create_table "books", force: :cascade do |t|
    t.string "title", limit: 255
    t.integer "user_id"
    t.integer "cover_image_id"
    t.string "color", limit: 255
    t.integer "sharing_level"
    t.integer "commenting_level"
    t.datetime "created_at", precision: nil
    t.datetime "updated_at", precision: nil
  end

  create_table "comments", force: :cascade do |t|
    t.text "body"
    t.integer "user_id"
    t.integer "entry_id"
    t.integer "image_id"
    t.datetime "created_at", precision: nil
    t.datetime "updated_at", precision: nil
  end

  create_table "contacts", force: :cascade do |t|
    t.string "email_address", limit: 255
    t.integer "user_id"
    t.boolean "open_source"
    t.boolean "corporate"
    t.boolean "evolutionary"
    t.datetime "created_at", precision: nil, null: false
    t.datetime "updated_at", precision: nil, null: false
  end

  create_table "countries", force: :cascade do |t|
    t.string "iso2", limit: 2
    t.string "iso3", limit: 3
    t.string "name", limit: 255
    t.index ["iso2"], name: "index_countries_on_iso2"
  end

  create_table "dictionaries", force: :cascade do |t|
    t.string "name", limit: 255
    t.string "attribution", limit: 255
    t.datetime "created_at", precision: nil
    t.datetime "updated_at", precision: nil
  end

  create_table "emotions", force: :cascade do |t|
    t.string "name", limit: 255
  end

  create_table "entries", force: :cascade do |t|
    t.text "body"
    t.string "title", limit: 255
    t.string "tags", limit: 255
    t.integer "user_id"
    t.datetime "created_at", precision: nil
    t.datetime "updated_at", precision: nil
    t.string "type", limit: 255, default: "dream"
    t.integer "sharing_level"
    t.datetime "dreamed_at", precision: nil
    t.integer "main_image_id"
    t.integer "location_id"
    t.string "book_list", limit: 255
    t.integer "starlight", default: 0
    t.integer "cumulative_starlight", default: 0
    t.integer "uniques", default: 0
    t.integer "new_comment_count", default: 0
    t.integer "book_id"
  end

  create_table "entries_images", id: false, force: :cascade do |t|
    t.integer "entry_id"
    t.integer "image_id"
  end

  create_table "entry_accesses", force: :cascade do |t|
    t.integer "user_id"
    t.integer "entry_id"
    t.integer "level", default: 20
  end

  create_table "follows", force: :cascade do |t|
    t.integer "user_id"
    t.integer "following_id"
    t.index ["user_id", "following_id"], name: "index_follows_on_user_id_and_following_id", unique: true
  end

  create_table "hits", force: :cascade do |t|
    t.integer "user_id"
    t.string "ip_address", limit: 15
    t.string "url_path", limit: 255
    t.datetime "created_at", precision: nil
    t.datetime "updated_at", precision: nil
    t.index ["url_path", "ip_address"], name: "index_hits_on_url_path_and_ip_address"
  end

  create_table "images", force: :cascade do |t|
    t.string "section", limit: 255
    t.string "category", limit: 255
    t.string "genre", limit: 255
    t.string "title", limit: 255
    t.string "artist", limit: 255
    t.string "album", limit: 255
    t.string "location", limit: 255
    t.integer "year"
    t.text "notes"
    t.integer "uploaded_by_id"
    t.string "geotag", limit: 255
    t.text "tags"
    t.boolean "public"
    t.datetime "created_at", precision: nil
    t.datetime "updated_at", precision: nil
    t.string "format", limit: 10
    t.integer "size"
    t.integer "width"
    t.integer "height"
    t.string "original_filename", limit: 255
    t.string "source_url", limit: 255
    t.boolean "enabled"
    t.string "attribution", limit: 255
    t.string "image_path", limit: 255
  end

  create_table "links", force: :cascade do |t|
    t.string "url", limit: 255, null: false
    t.string "title", limit: 255
    t.integer "owner_id"
    t.string "owner_type", limit: 255
    t.datetime "created_at", precision: nil
    t.datetime "updated_at", precision: nil
    t.index ["owner_id", "owner_type"], name: "index_links_on_owner_id_and_owner_type"
  end

  create_table "starlights", force: :cascade do |t|
    t.integer "entity_id"
    t.string "entity_type", limit: 255
    t.integer "value", default: 0, null: false
    t.datetime "created_at", precision: nil
    t.datetime "updated_at", precision: nil
  end

  create_table "tags", force: :cascade do |t|
    t.integer "entry_id"
    t.string "entry_type", limit: 255, default: "Dream"
    t.integer "noun_id"
    t.string "noun_type", limit: 255, default: "What"
    t.integer "position", default: 0
    t.string "kind", limit: 255, default: "custom", null: false
    t.integer "intensity"
  end

  create_table "users", force: :cascade do |t|
    t.string "username", limit: 255
    t.string "name", limit: 255
    t.string "email", limit: 255
    t.integer "image_id"
    t.datetime "created_at", precision: nil
    t.datetime "updated_at", precision: nil
    t.string "encrypted_password", limit: 255
    t.string "seed_code", limit: 255
    t.string "phone", limit: 255
    t.string "skype", limit: 255
    t.integer "default_location_id"
    t.integer "default_sharing_level"
    t.boolean "follow_authorization", default: false
    t.boolean "ubiquity", default: false, null: false
    t.integer "auth_level", default: 0
    t.integer "starlight", default: 0
    t.integer "cumulative_starlight", default: 0
    t.string "stream_filter", limit: 255, default: "--- {}\n\n"
    t.string "default_landing_page", limit: 255, default: "stream"
    t.string "default_entry_type", limit: 255, default: "dream"
    t.index ["seed_code"], name: "index_users_on_seed_code"
    t.index ["username"], name: "index_users_on_username", unique: true
  end

  create_table "users_wheres", id: false, force: :cascade do |t|
    t.integer "user_id"
    t.integer "where_id"
    t.index ["user_id", "where_id"], name: "index_users_wheres_on_user_id_and_where_id"
  end

  create_table "view_preferences", force: :cascade do |t|
    t.string "theme", limit: 255
    t.integer "image_id"
    t.integer "viewable_id"
    t.string "viewable_type", limit: 255
    t.datetime "created_at", precision: nil
    t.datetime "updated_at", precision: nil
    t.string "bedsheet_attachment", limit: 255, default: "scroll"
    t.string "font_size", limit: 255, default: "medium"
    t.string "menu_style", limit: 255, default: "float"
    t.index ["viewable_id", "viewable_type"], name: "index_view_preferences_on_viewable_id_and_viewable_type"
  end

  create_table "whats", force: :cascade do |t|
    t.string "name", limit: 255
    t.integer "starlight", default: 0
    t.integer "cumulative_starlight", default: 0
    t.integer "image_id"
  end

  create_table "wheres", force: :cascade do |t|
    t.string "name", limit: 255
    t.string "city", limit: 255
    t.string "province", limit: 255
    t.string "country", limit: 255
    t.decimal "latitude", precision: 10, scale: 6
    t.decimal "longitude", precision: 10, scale: 6
  end

  create_table "whos", force: :cascade do |t|
    t.string "name", limit: 255
    t.bigint "user"
    t.string "user_type", limit: 255
  end

  create_table "words", force: :cascade do |t|
    t.string "name", limit: 255
    t.text "definition"
    t.string "attribution", limit: 255
    t.integer "dictionary_id"
    t.index ["name"], name: "index_words_on_name"
  end

end
