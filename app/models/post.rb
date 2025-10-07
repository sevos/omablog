class Post < ApplicationRecord
  has_rich_text :content

  validates :slug, uniqueness: true

  before_validation :generate_slug, on: :create

  def excerpt
    return nil if content.blank?

    # Extract the first paragraph from the rich text content
    doc = Nokogiri::HTML::DocumentFragment.parse(content.to_s)
    first_paragraph = doc.css("p").first
    first_paragraph&.text&.strip
  end

  def to_param
    slug
  end

  private

  def generate_slug
    self.slug ||= title.parameterize if title.present?
  end
end
