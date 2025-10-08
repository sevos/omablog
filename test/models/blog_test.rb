require "test_helper"

class BlogTest < ActiveSupport::TestCase
  setup do
    # Clear any existing blogs for tests that need to create new ones
    Blog.delete_all
  end

  test "should have default title" do
    blog = Blog.new
    assert_equal "My Omablog", blog.title
  end

  test "should have default subtitle" do
    blog = Blog.new
    assert_equal "Thoughts, ideas, and stories", blog.subtitle
  end

  test "should be valid with required fields" do
    blog = Blog.new(author_name: "Test Author")
    assert blog.valid?
  end

  test "should allow creating first instance" do
    blog = Blog.new(author_name: "Test Author")
    assert blog.save
  end

  test "should prevent creating second instance" do
    Blog.create!(author_name: "First Author")
    second_blog = Blog.new(author_name: "Second Author")

    assert_not second_blog.valid?
    assert_includes second_blog.errors[:base], "Only one blog instance is allowed"
  end

  test "should allow updating existing instance" do
    blog = Blog.create!(author_name: "Test Author")
    blog.title = "Updated Title"
    blog.subtitle = "Updated Subtitle"

    assert blog.valid?
    assert blog.save
  end
end
