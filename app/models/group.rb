class Group < ApplicationRecord
  has_one_attached :logo

  before_save :validate_logo_type
  after_commit :schedule_logo_conversion, on: [ :create, :update ]

  enum :group_type, {
    female_solo: 0,
    male_solo: 1,
    coed_group: 2,
    girl_group: 3,
    boy_group: 4
  }

  def self.group_type_korean
    {
      0 => "여자 솔로",
      1 => "남자 솔로",
      2 => "혼성그룹",
      3 => "걸그룹",
      4 => "보이그룹"
    }
  end

  def group_type_korean
    case group_type
    when 0
      "여자 솔로"
    when 1
      "남자 솔로"
    when 2
      "혼성그룹"
    when 3
      "걸그룹"
    when 4
      "보이그룹"
    else
      "알 수 없음"
    end
  end

  private

  def validate_logo_type
    return unless logo.attached? && logo.attachment.new_record?

    # 확장자 필터링만 진행 (WebP는 자동 변환 예정)
    ext = logo.filename.extension&.downcase
    unless %w[jpg jpeg png gif svg webp].include?(ext)
      errors.add(:logo, "는 지원되지 않는 이미지 형식입니다.")
      throw :abort
    end
  end

  def schedule_logo_conversion
    return unless logo.attached?

    ConvertToWebpJob.perform_later(id, self.class.name, "logo")
  end
end
