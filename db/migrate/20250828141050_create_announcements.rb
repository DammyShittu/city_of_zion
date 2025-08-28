class CreateAnnouncements < ActiveRecord::Migration[8.0]
  def change
    create_table :announcements do |t|
      t.string :name
      t.text :description
      t.date :date
      t.string :video_url
      t.string :thumbnail

      t.timestamps
    end
  end
end
