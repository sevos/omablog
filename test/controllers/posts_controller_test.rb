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
end
