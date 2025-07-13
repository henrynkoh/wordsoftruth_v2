class CreateCaptions < ActiveRecord::Migration[8.0]
  def change
    create_table :captions do |t|
      t.references :clip, null: false, foreign_key: true
      t.text :text
      t.string :language
      t.jsonb :styles

      t.timestamps
    end
  end
end
