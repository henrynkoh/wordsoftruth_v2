class CreateClips < ActiveRecord::Migration[8.0]
  def change
    create_table :clips do |t|
      t.references :video, null: false, foreign_key: true
      t.string :title
      t.integer :start_time
      t.integer :end_time
      t.string :status

      t.timestamps
    end
  end
end
