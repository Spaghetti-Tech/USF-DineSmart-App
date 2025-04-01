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

ActiveRecord::Schema[8.0].define(version: 2025_03_31_223409) do
  create_table "meals", force: :cascade do |t|
    t.string "name"
    t.text "description"
    t.decimal "price", precision: 8, scale: 2
    t.integer "calories"
    t.string "ingredients"
    t.string "restaurant_name"
    t.float "rating"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "serving_size"
    t.integer "calories_from_fat"
    t.float "total_fat"
    t.float "saturated_fat"
    t.float "trans_fat"
    t.integer "cholesterol"
    t.integer "sodium"
    t.integer "carbohydrates"
    t.float "fiber"
    t.float "sugars"
    t.float "protein"
  end

  create_table "menu_items", force: :cascade do |t|
    t.string "product_id"
    t.string "marketing_name"
    t.text "description"
    t.decimal "price"
    t.integer "calories"
    t.text "ingredients"
    t.string "category"
    t.string "image_url"
    t.integer "menu_id", null: false
    t.integer "period_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.boolean "is_gluten_free"
    t.boolean "is_vegan"
    t.boolean "is_vegetarian"
    t.index ["menu_id"], name: "index_menu_items_on_menu_id"
    t.index ["period_id"], name: "index_menu_items_on_period_id"
  end

  create_table "menu_periods", force: :cascade do |t|
    t.string "period_id"
    t.string "name"
    t.boolean "is_active"
    t.integer "menu_id", null: false
    t.datetime "start_time"
    t.datetime "end_time"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["menu_id"], name: "index_menu_periods_on_menu_id"
  end

  create_table "menu_products", force: :cascade do |t|
    t.string "product_id"
    t.string "marketing_name"
    t.text "description"
    t.string "image_url"
    t.decimal "price"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "menu_period_id"
    t.integer "menu_id"
    t.string "restaurant_name"
    t.integer "reviews_count"
    t.decimal "average_rating"
  end

  create_table "menus", force: :cascade do |t|
    t.string "menu_id"
    t.string "name"
    t.string "location_id"
    t.datetime "start_date"
    t.datetime "end_date"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "nutrition_facts", force: :cascade do |t|
    t.string "name"
    t.string "value"
    t.string "unit"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "menu_product_id", null: false
    t.index ["menu_product_id"], name: "index_nutrition_facts_on_menu_product_id"
  end

  create_table "reviews", force: :cascade do |t|
    t.string "content"
    t.integer "rating"
    t.integer "user_id", null: false
    t.integer "menu_product_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["menu_product_id"], name: "index_reviews_on_menu_product_id"
    t.index ["user_id"], name: "index_reviews_on_user_id"
  end

  create_table "users", force: :cascade do |t|
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.string "reset_password_token"
    t.datetime "reset_password_sent_at"
    t.datetime "remember_created_at"
    t.string "confirmation_token"
    t.datetime "confirmed_at"
    t.datetime "confirmation_sent_at"
    t.string "unconfirmed_email"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "name"
    t.string "otp_secret"
    t.integer "consumed_timestep"
    t.boolean "otp_required_for_login"
    t.index ["confirmation_token"], name: "index_users_on_confirmation_token", unique: true
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["reset_password_token"], name: "index_users_on_reset_password_token", unique: true
  end

  add_foreign_key "menu_items", "menus"
  add_foreign_key "menu_items", "periods"
  add_foreign_key "menu_periods", "menus"
  add_foreign_key "nutrition_facts", "menu_products"
  add_foreign_key "reviews", "menu_products"
  add_foreign_key "reviews", "users"
end
