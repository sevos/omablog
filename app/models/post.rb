class Post < ApplicationRecord
  has_rich_text :content

  validates :title, presence: true
  validates :slug, uniqueness: true

  before_validation :generate_slug, on: :create
  before_create :set_published_at

  scope :published, -> { where("published_at <= ?", Time.current) }

  def excerpt(length: 200)
    return nil if content.blank?

    # Extract the first non-empty paragraph from the rich text content
    doc = Nokogiri::HTML::DocumentFragment.parse(content.to_s)

    # Find first paragraph with actual text content
    first_paragraph = doc.css("p").find do |p|
      p.text.strip.present?
    end

    return nil unless first_paragraph

    text = first_paragraph.text.strip
    text.length > length ? "#{text[0...length].strip}..." : text
  end

  def to_param
    slug
  end

  private

  def generate_slug
    self.slug ||= title.parameterize if title.present?
  end

  def set_published_at
    self.published_at ||= Time.current
  end
end
