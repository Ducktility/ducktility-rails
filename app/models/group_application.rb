class GroupApplication < ApplicationRecord
  has_one_attached :logo
  has_many :artist_applications
  accepts_nested_attributes_for :artist_applications, allow_destroy: true

  enum :status, {
    pending: 0,
    approved: 1,
    rejected: 2
  }

  def self.status_korean
    {
      0 => "대기",
      1 => "승인",
      2 => "거절"
    }
  end

  def status_korean
    case status
    when 0
      "대기"
    when 1
      "승인"
    when 2
      "거절"
    end
  end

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
end
