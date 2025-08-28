json.extract! announcement, :id, :name, :description, :date, :video_url, :thumbnail, :created_at, :updated_at
json.url announcement_url(announcement, format: :json)
