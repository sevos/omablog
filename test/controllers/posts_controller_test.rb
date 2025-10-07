require "test_helper"

class PostsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @post = Post.create(
      title: "Test Post",
      content: "<p>Test content</p>"
    )
  end

  test "should get index" do
    get posts_url
    assert_response :success
    assert_select "h2", @post.title
    assert_select "h1", "Blog"
  end

  test "should get index with turbo_stream format" do
    get posts_url, as: :turbo_stream
    assert_response :success
    assert_match "turbo-stream", response.body
  end

  test "should paginate posts" do
    # Create enough posts to trigger pagination (default first page is 15)
    20.times do |i|
      Post.create(title: "Post #{i}", content: "<p>Content #{i}</p>")
    end

    get posts_url
    assert_response :success
    # Should show first page of results
    assert_select "article", count: 15
  end

  test "should get new" do
    get new_post_url
    assert_response :success
  end

  test "should create post" do
    assert_difference("Post.count") do
      post posts_url, params: { post: { title: "New Post", content: "<p>New content</p>" } }
    end

    assert_redirected_to post_url(Post.last)
  end

  test "should show post using slug" do
    get post_url(@post)
    assert_response :success
    assert_select "h1", @post.title
  end

  test "should get edit" do
    get edit_post_url(@post)
    assert_response :success
  end

  test "should update post" do
    patch post_url(@post), params: { post: { title: "Updated Title" } }
    assert_redirected_to post_url(@post)

    @post.reload
    assert_equal "Updated Title", @post.title
  end

  test "should destroy post" do
    assert_difference("Post.count", -1) do
      delete post_url(@post)
    end

    assert_redirected_to posts_url
  end

  test "should only show published posts on index" do
    # Create a future post
    future_post = Post.create(
      title: "Future Post",
      content: "<p>Future content</p>",
      published_at: 2.days.from_now
    )

    get posts_url
    assert_response :success

    # Should show the published post from setup
    assert_select "h2", text: @post.title, count: 1

    # Should NOT show future posts
    assert_select "h2", text: future_post.title, count: 0
  end

  test "should show past published posts on index" do
    past_post = Post.create(
      title: "Past Post",
      content: "<p>Past content</p>",
      published_at: 2.days.ago
    )

    get posts_url
    assert_response :success

    assert_select "h2", text: past_post.title, count: 1
  end
end
