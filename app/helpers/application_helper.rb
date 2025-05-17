module ApplicationHelper
  def blob_url(blob)
    return unless blob&.attached?
    rails_blob_url(blob, host: request.base_url)
  end
end
