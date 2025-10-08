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
    blog = Blog.new(author_name: "Test Author", password: "password123")
    assert blog.valid?
  end

  test "should allow creating first instance" do
    blog = Blog.new(author_name: "Test Author", password: "password123")
    assert blog.save
  end

  test "should prevent creating second instance" do
    Blog.create!(author_name: "First Author", password: "password123")
    second_blog = Blog.new(author_name: "Second Author", password: "password123")

    assert_not second_blog.valid?
    assert_includes second_blog.errors[:base], "Only one blog instance is allowed"
  end

  test "should allow updating existing instance" do
    blog = Blog.create!(author_name: "Test Author", password: "password123")
    blog.title = "Updated Title"
    blog.subtitle = "Updated Subtitle"

    assert blog.valid?
    assert blog.save
  end

  test "should require password on create" do
    blog = Blog.new(author_name: "Test Author")
    assert_not blog.valid?
    assert_includes blog.errors[:password], "can't be blank"
  end

  test "should authenticate with correct password" do
    blog = Blog.create!(author_name: "Test Author", password: "password123")
    assert blog.authenticate("password123")
  end

  test "should not authenticate with incorrect password" do
    blog = Blog.create!(author_name: "Test Author", password: "password123")
    assert_not blog.authenticate("wrongpassword")
  end

  test "should require password confirmation to match" do
    blog = Blog.new(author_name: "Test Author", password: "password123", password_confirmation: "different")
    assert_not blog.valid?
    assert_includes blog.errors[:password_confirmation], "doesn't match Password"
  end

  test "should require password to be at least 6 characters" do
    blog = Blog.new(author_name: "Test Author", password: "short")
    assert_not blog.valid?
    assert_includes blog.errors[:password], "is too short (minimum is 6 characters)"
  end

  test "should allow updating without password" do
    blog = Blog.create!(author_name: "Test Author", password: "password123")
    blog.title = "Updated Title"
    assert blog.valid?
    assert blog.save
  end

  test "should allow updating password" do
    blog = Blog.create!(author_name: "Test Author", password: "password123")
    blog.password = "newpassword123"
    blog.password_confirmation = "newpassword123"
    assert blog.valid?
    assert blog.save
    assert blog.authenticate("newpassword123")
  end
end
