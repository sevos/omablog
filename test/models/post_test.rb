require "test_helper"

class PostTest < ActiveSupport::TestCase
  test "should require title" do
    post = Post.new
    assert_not post.valid?
    assert_includes post.errors[:title], "can't be blank"
  end

  test "should be valid with title" do
    post = Post.new(title: "Valid Post")
    assert post.valid?
  end

  test "should generate slug from title on create" do
    post = Post.new(title: "My First Blog Post")
    post.save
    expected_date = post.published_at.strftime("%Y-%m-%d")
    assert_equal "#{expected_date}-my-first-blog-post", post.slug
  end

  test "should handle special characters in slug" do
    post = Post.create(title: "Hello World! It's 2025")
    expected_date = post.published_at.strftime("%Y-%m-%d")
    assert_equal "#{expected_date}-hello-world-it-s-2025", post.slug
  end

  test "should not generate slug if already set" do
    post = Post.create(title: "New Post", slug: "custom-slug")
    assert_equal "custom-slug", post.slug
  end

  test "should validate uniqueness of slug" do
    Post.create(title: "First Post", slug: "test-slug")
    duplicate = Post.new(title: "Second Post", slug: "test-slug")

    assert_not duplicate.valid?
    assert_includes duplicate.errors[:slug], "has already been taken"
  end

  test "should extract excerpt from rich text content" do
    post = Post.create(
      title: "Test Post",
      content: "<p>First paragraph content.</p><p>Second paragraph content.</p>"
    )

    assert_equal "First paragraph content.", post.excerpt
  end

  test "should return nil for excerpt when content is empty" do
    post = Post.create(title: "Empty Post")
    assert_nil post.excerpt
  end

  test "should strip HTML tags from excerpt" do
    post = Post.create(
      title: "Test Post",
      content: "<p><strong>Bold</strong> and <em>italic</em> text.</p>"
    )

    assert_equal "Bold and italic text.", post.excerpt
  end

  test "should skip empty paragraphs in excerpt" do
    post = Post.create(
      title: "Test Post",
      content: "<h3>Heading</h3><p><br></p><p>First real paragraph.</p>"
    )

    assert_equal "First real paragraph.", post.excerpt
  end

  test "should truncate long excerpts" do
    long_text = "A" * 300
    post = Post.create(
      title: "Test Post",
      content: "<p>#{long_text}</p>"
    )

    excerpt = post.excerpt(length: 100)
    assert excerpt.length <= 104 # 100 + "..."
    assert excerpt.end_with?("...")
  end

  test "should not truncate short excerpts" do
    post = Post.create(
      title: "Test Post",
      content: "<p>Short text.</p>"
    )

    assert_equal "Short text.", post.excerpt(length: 100)
  end

  test "should set published_at to current time on create when nil" do
    post = Post.create(title: "New Post")
    assert_not_nil post.published_at
    assert_in_delta Time.current, post.published_at, 1.second
  end

  test "should preserve published_at when explicitly set" do
    future_time = 2.days.from_now
    post = Post.create(title: "Future Post", published_at: future_time)
    assert_equal future_time.to_i, post.published_at.to_i
  end

  test "should use published_at date in slug when explicitly set" do
    publish_date = Date.new(2025, 10, 6)
    post = Post.create(title: "Hotwire Deepdive", published_at: publish_date)
    assert_equal "2025-10-06-hotwire-deepdive", post.slug
  end
end
