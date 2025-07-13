class CreateGeneratedVideos < ActiveRecord::Migration[8.0]
  def change
    create_table :generated_videos do |t|
      t.references :script, null: false, foreign_key: true
      t.string :status

      t.timestamps
    end
  end
end
