class Link < ApplicationRecord
 has_many :views, dependent: :destroy

  validates :url, presence: true

  after_save_commit if: :url_previously_changed? do
    MetadataJob.perform_later(to_param)
  end

  scope :recent_first, -> { order(created_at: :desc) }

  def self.find(id)
    super ShortCode.decode(id)
  end

  def to_param
    ShortCode.encode(id)
  end

  def domain
    URI(url).host rescue StandardError URI::InvalidURIError

  end
end
