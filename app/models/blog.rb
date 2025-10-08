class Blog < ApplicationRecord
  has_secure_password validations: false

  validates :title, presence: true
  validates :author_name, presence: true
  validates :password, presence: true, on: :create
  validates :password, confirmation: true, allow_blank: true
  validates :password, length: { minimum: 6 }, allow_blank: true
  validate :singleton_guard, on: :create

  before_save :fetch_theme_colors, if: :theme_name_changed?

  def available_themes
    GithubTheme.available_themes
  end

  def theme_color(color_key)
    theme_colors&.dig(color_key.to_s)
  end

  private

  def singleton_guard
    if Blog.exists?
      errors.add(:base, "Only one blog instance is allowed")
    end
  end

  def fetch_theme_colors
    if theme_name.present?
      colors = GithubTheme.theme_colors(theme_name)
      self.theme_colors = colors if colors.present?
    else
      self.theme_colors = nil
    end
  end
end
