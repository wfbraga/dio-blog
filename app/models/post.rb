class Post < ApplicationRecord
   scope :published, -> { where("published_at <= ?", Time.current) }
end
