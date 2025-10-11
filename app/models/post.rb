class Post < ApplicationRecord
  has_rich_text :content

  default_scope { order(Arel.sql("published_at DESC NULLS FIRST")) }

  validates :title, presence: true
  validates :slug, uniqueness: true

  before_create :set_published_at
  before_validation :generate_slug, on: :create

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

  private

  def generate_slug
    return if slug.present?
    return unless title.present?

    date_prefix = (published_at || Time.current).strftime("%Y-%m-%d")
    self.slug = "#{date_prefix}-#{title.parameterize}"
  end

  def set_published_at
    self.published_at ||= Time.current
  end
end
