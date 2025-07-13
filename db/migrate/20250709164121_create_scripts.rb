class CreateScripts < ActiveRecord::Migration[8.0]
  def change
    create_table :scripts do |t|
      t.references :input_source, null: false, foreign_key: true
      t.text :content

      t.timestamps
    end
  end
end
