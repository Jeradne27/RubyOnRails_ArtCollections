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

ActiveRecord::Schema[8.0].define(version: 2026_12_10_224134) do
  create_table "arts", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "collection_memberships", force: :cascade do |t|
    t.integer "painting_id", null: false
    t.integer "collection_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["collection_id", "painting_id"], name: "index_collection_memberships_on_collection_id_and_painting_id", unique: true
    t.index ["collection_id"], name: "index_collection_memberships_on_collection_id"
    t.index ["painting_id"], name: "index_collection_memberships_on_painting_id"
  end

  create_table "collections", force: :cascade do |t|
    t.string "name"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "le_louvre_galleries", force: :cascade do |t|
    t.string "artTitle"
    t.string "artist"
    t.integer "dateCreated"
    t.string "locationCreated"
    t.string "lastCollection"
    t.string "medium"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "met_galleries", force: :cascade do |t|
    t.string "artTitle"
    t.string "artist"
    t.integer "dateCreated"
    t.string "locationCreated"
    t.string "lastCollection"
    t.string "medium"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "oldenzeel_galleries", force: :cascade do |t|
    t.string "artTitle"
    t.string "artist"
    t.integer "dateCreated"
    t.string "locationCreated"
    t.string "lastCollection"
    t.string "medium"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "paintings", force: :cascade do |t|
    t.string "title"
    t.string "artist"
    t.integer "year_created"
    t.string "location_created"
    t.string "medium"
    t.string "last_known_collection"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  add_foreign_key "collection_memberships", "collections"
  add_foreign_key "collection_memberships", "paintings"
end
