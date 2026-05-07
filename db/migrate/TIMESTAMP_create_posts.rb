# db/migrate/TIMESTAMP_create_posts.rb
# Якщо posts таблиця вже є — цей файл НЕ потрібен.
# Якщо ні — перейменуй файл на: YYYYMMDDHHMMSS_create_posts.rb

class CreatePosts < ActiveRecord::Migration[7.0]
  def change
    create_table :posts do |t|
      t.string  :title,    null: false
      t.text    :body,     null: false
      t.string  :category, default: 'other'

      t.timestamps
    end
  end
end
