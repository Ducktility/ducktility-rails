class Artist < ApplicationRecord
  belongs_to :group
  has_one_attached :profile_image

  before_save :validate_profile_image_type
  after_commit :schedule_profile_image_conversion, on: [ :create, :update ]

  private

  def validate_profile_image_type
    return unless profile_image.attached? && profile_image.attachment.new_record?

    ext = profile_image.filename.extension&.downcase
    unless %w[jpg jpeg png gif svg webp].include?(ext)
      errors.add(:profile_image, "는 지원되지 않는 이미지 형식입니다.")
      throw :abort
    end
  end

  def schedule_profile_image_conversion
    return unless profile_image.attached?

    ConvertToWebpJob.perform_later(id, self.class.name, "profile_image")
  end
end
