class ArtistApplication < ApplicationRecord
  belongs_to :group_application
  has_one_attached :profile_image
end
