require "test_helper"

class Admin::PostsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @post = Post.create(
      title: "Test Post",
      content: "<p>Test content</p>"
    )
  end

  test "should get index" do
    get admin_posts_url
    assert_response :success
  end

  test "should show post" do
    get admin_post_url(@post.id)
    assert_response :success
    assert_select "h1", @post.title
  end

  test "should get new" do
    get new_admin_post_url
    assert_response :success
  end

  test "should create post" do
    assert_difference("Post.count") do
      post admin_posts_url, params: { post: { title: "New Post", content: "<p>New content</p>" } }
    end

    assert_redirected_to admin_post_url(Post.last.id)
  end

  test "should get edit" do
    get edit_admin_post_url(@post.id)
    assert_response :success
  end

  test "should update post" do
    patch admin_post_url(@post.id), params: { post: { title: "Updated Title" } }
    assert_redirected_to admin_post_url(@post.id)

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
