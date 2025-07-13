class Video < ApplicationRecord
  belongs_to :input_source
  has_many :clips, dependent: :destroy
  has_one_attached :file

  validates :title, presence: true
  validates :status, presence: true
  validates :file, presence: true, if: :completed?

  enum status: { pending: 'pending', processing: 'processing', completed: 'completed', failed: 'failed' }

  after_create :process_video

  private

  def process_video
    ProcessVideoJob.perform_later(self)
  end
end 