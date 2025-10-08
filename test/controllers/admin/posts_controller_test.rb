require "test_helper"

class Admin::PostsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @post = Post.create(
      title: "Test Post",
      content: "<p>Test content</p>"
    )

    # Ensure a blog exists with password and authenticate
    Blog.delete_all
    @blog = Blog.create!(
      author_name: "Test Author",
      password: "password123",
      password_confirmation: "password123"
    )
    post admin_sessions_path, params: { password: "password123" }
  end

  test "should redirect to login when not authenticated" do
    # Clear session
    delete admin_sessions_path

    get admin_posts_url
    assert_redirected_to new_admin_sessions_path
  end

  test "should get index" do
    get admin_posts_url
    assert_response :success
  end

  test "should get new" do
    get new_admin_post_url
    assert_response :success
  end

  test "should create post" do
    assert_difference("Post.count") do
      post admin_posts_url, params: { post: { title: "New Post", content: "<p>New content</p>" } }
    end

    assert_redirected_to admin_posts_url
  end

  test "should get edit" do
    get edit_admin_post_url(@post.id)
    assert_response :success
  end

  test "should update post" do
    patch admin_post_url(@post.id), params: { post: { title: "Updated Title" } }
    assert_redirected_to admin_posts_url

    @post.reload
    assert_equal "Updated Title", @post.title
  end

  test "should destroy post" do
    assert_difference("Post.count", -1) do
      delete admin_post_url(@post.id)
    end

    assert_redirected_to admin_posts_url
  end
end
