# https://www.youtube.com/watch?v=gDd61JzcZLU
module DesignSystemHelper
  # Typography
  def title_class
    "text-2xl font-bold leading-9"
  end

  def body_5_class
    "text-sm font-medium leading-6"
  end

  def body_4_class
    "text-xl font-semibold leading-loose"
  end

  def body_4_medium_class
    "text-base font-medium leading-snug"
  end

  def body_3_class
    "text-base font-semibold leading-snug"
  end

  def body_3_medium_class
    "text-base font-medium leading-snug"
  end

  def body_2_class
    "text-sm font-semibold leading-tight"
  end

  def body_1_class
    "text-sm font-normal leading-tight"
  end

  def caption_2_class
    "text-xs font-normal underline leading-none"
  end

  def caption_1_class
    "text-xs font-normal leading-none"
  end

  def divider_l_class
    "w-[393px] h-1 relative bg-gray-50"
  end

  def divider_m_class
    "w-[353px] h-0.5 relative bg-gray-50"
  end

  def team_gallery_card_class
    "w-16 flex flex-col justify-start items-center gap-2"
  end

  def team_gallery_card_image_class
    "w-14 h-14 rounded-[9.62px] object-cover"
  end

  def team_gallery_card_text_class
    body_1_class
  end

  def team_card_class
    "w-44 flex flex-col justify-start items-center gap-1"
  end

  def team_card_image_class
    "w-44 aspect-square object-cover"
  end

  def team_card_text_class
    body_5_class
  end
end
