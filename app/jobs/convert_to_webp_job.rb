# app/jobs/convert_to_webp_job.rb
class ConvertToWebpJob < ApplicationJob
  queue_as :default

  def perform(record_id, record_class, attachment_name)
    record = record_class.constantize.find_by(id: record_id)
    return unless record

    attachment = record.send(attachment_name)
    return unless attachment.attached?

    require "image_processing/vips"

    webp = ImageProcessing::Vips
             .source(attachment)
             .convert("webp")
             .call

    attachment.purge
    record.send(attachment_name).attach(
      io: File.open(webp.path),
      filename: "#{SecureRandom.hex}.webp",
      content_type: "image/webp"
    )
  end
end
