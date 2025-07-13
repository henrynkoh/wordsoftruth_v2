class ProcessVideoJob < ApplicationJob
  queue_as :default

  def perform(video)
    video.update!(status: 'processing')
    
    # Extract audio and transcribe
    audio_path = extract_audio(video)
    transcription = transcribe_audio(audio_path)
    
    # Generate clips
    generate_clips(video)
    
    # Create script from transcription
    video.input_source.create_script!(content: transcription)
    
    video.update!(status: 'completed')
  rescue StandardError => e
    video.update!(status: 'failed')
    raise e
  ensure
    cleanup(audio_path)
  end

  private

  def extract_audio(video)
    output_path = Rails.root.join('tmp', "audio_#{video.id}.mp3")
    system("ffmpeg -i #{video.file.blob.download} -q:a 0 -map a #{output_path}")
    output_path
  end

  def transcribe_audio(audio_path)
    response = HTTParty.post(
      'https://api.openai.com/v1/audio/transcriptions',
      headers: {
        'Authorization' => "Bearer #{ENV['OPENAI_API_KEY']}"
      },
      body: {
        file: File.open(audio_path),
        model: 'whisper-1'
      }
    )
    response['text']
  end

  def generate_clips(video)
    # For now, create a single clip of the first 60 seconds
    clip = video.clips.create!(
      title: "Clip 1",
      start_time: 0,
      end_time: 60,
      status: 'processing'
    )

    output_path = Rails.root.join('tmp', "clip_#{clip.id}.mp4")
    system("ffmpeg -i #{video.file.blob.download} -t 60 -c copy #{output_path}")
    
    clip.file.attach(
      io: File.open(output_path),
      filename: "clip_#{clip.id}.mp4"
    )
    
    clip.update!(status: 'completed')
    File.delete(output_path) if File.exist?(output_path)
  end

  def cleanup(audio_path)
    File.delete(audio_path) if audio_path && File.exist?(audio_path)
  end
end 