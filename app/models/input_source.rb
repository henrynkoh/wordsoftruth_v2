class InputSource < ApplicationRecord
  belongs_to :user
  has_one :video, dependent: :destroy
  has_one :script, dependent: :destroy
  has_one_attached :source_file

  validates :source_type, presence: true, inclusion: { in: %w[url youtube_link text_file] }
  validates :source_data, presence: true, unless: :source_file_attached?
  validates :source_file, presence: true, if: -> { source_type == 'text_file' }

  enum source_type: { url: 'url', youtube_link: 'youtube_link', text_file: 'text_file' }

  after_create :process_input

  private

  def source_file_attached?
    source_file.attached?
  end

  def process_input
    ProcessInputJob.perform_later(self)
  end
end 