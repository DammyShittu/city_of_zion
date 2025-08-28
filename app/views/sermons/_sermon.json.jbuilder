json.extract! sermon, :id, :title, :preacher, :date, :audio_url, :video_url, :created_at, :updated_at
json.url sermon_url(sermon, format: :json)
