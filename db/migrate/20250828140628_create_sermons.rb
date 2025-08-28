class CreateSermons < ActiveRecord::Migration[8.0]
  def change
    create_table :sermons do |t|
      t.string :title
      t.string :preacher
      t.date :date
      t.string :audio_url
      t.string :video_url
      t.string :thumbnail

      t.timestamps
    end
  end
end
