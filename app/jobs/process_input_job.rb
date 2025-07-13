class ProcessInputJob < ApplicationJob
  queue_as :default

  def perform(input_source)
    case input_source.source_type
    when 'url'
      process_url(input_source)
    when 'youtube_link'
      process_youtube_link(input_source)
    when 'text_file'
      process_text_file(input_source)
    end
  end

  private

  def process_url(input_source)
    response = HTTParty.get(input_source.source_data)
    raise 'Invalid URL' unless response.success?

    video = input_source.create_video!(
      title: "URL Video #{input_source.id}",
      status: 'processing'
    )
    video.file.attach(
      io: StringIO.new(response.body),
      filename: "video_#{input_source.id}.mp4"
    )
  end

  def process_youtube_link(input_source)
    output_path = Rails.root.join('tmp', "youtube_#{input_source.id}.mp4")
    system("yt-dlp -o #{output_path} #{input_source.source_data}")

    video = input_source.create_video!(
      title: "YouTube Video #{input_source.id}",
      status: 'processing'
    )
    video.file.attach(
      io: File.open(output_path),
      filename: "video_#{input_source.id}.mp4"
    )
    File.delete(output_path) if File.exist?(output_path)
  end

  def process_text_file(input_source)
    text = input_source.source_file.download
    input_source.create_script!(content: text)
  end
end 