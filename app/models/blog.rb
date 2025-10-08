class Blog < ApplicationRecord
  validates :title, presence: true
  validates :author_name, presence: true
  validate :singleton_guard, on: :create

  private

  def singleton_guard
    if Blog.exists?
      errors.add(:base, "Only one blog instance is allowed")
    end
  end
end
