class CreateInputSources < ActiveRecord::Migration[8.0]
  def change
    create_table :input_sources do |t|
      t.references :user, null: false, foreign_key: true
      t.string :source_type
      t.text :source_data

      t.timestamps
    end
  end
end
