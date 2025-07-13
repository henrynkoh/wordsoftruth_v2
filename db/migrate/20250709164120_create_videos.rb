class CreateVideos < ActiveRecord::Migration[8.0]
  def change
    create_table :videos do |t|
      t.references :input_source, null: false, foreign_key: true
      t.string :title
      t.string :status
      t.integer :duration

      t.timestamps
    end
  end
end
