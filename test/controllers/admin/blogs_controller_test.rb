require "test_helper"

class Admin::BlogsControllerTest < ActionDispatch::IntegrationTest
  setup do
    # Ensure a blog exists with password
    Blog.delete_all
    @blog = Blog.create!(
      author_name: "Test Author",
      password: "password123",
      password_confirmation: "password123"
    )
    # Authenticate for tests
    post admin_sessions_path, params: { password: "password123" }
  end

  test "should redirect to login when not authenticated" do
    # Clear session
    delete admin_sessions_path

    get edit_admin_blog_path
    assert_redirected_to new_admin_sessions_path
  end

  test "should get new when no blog exists" do
    Blog.delete_all
    get new_admin_blog_path
    assert_response :success
  end

  test "should redirect to edit when blog exists and trying to access new" do
    # Blog fixture exists, so accessing new should redirect
    get new_admin_blog_path
    assert_redirected_to edit_admin_blog_path
  end

  test "should create blog when no blog exists" do
    Blog.delete_all

    assert_difference("Blog.count", 1) do
      post admin_blog_path, params: { blog: { title: "Test Blog", subtitle: "Test Subtitle", author_name: "Test Author", password: "password123", password_confirmation: "password123" } }
    end

    assert_redirected_to edit_admin_blog_path
  end

  test "should redirect to edit when trying to create and blog exists" do
    # Blog fixture exists
    assert_no_difference("Blog.count") do
      post admin_blog_path, params: { blog: { title: "Another Blog", subtitle: "Another Subtitle" } }
    end

    assert_redirected_to edit_admin_blog_path
  end

  test "should get edit" do
    # Blog fixture exists
    get edit_admin_blog_path
    assert_response :success
  end

  test "should update blog" do
    blog = Blog.first
    patch admin_blog_path, params: { blog: { title: "Updated Title", subtitle: "Updated Subtitle" } }

    assert_redirected_to edit_admin_blog_path
    blog.reload
    assert_equal "Updated Title", blog.title
    assert_equal "Updated Subtitle", blog.subtitle
  end

  test "should render edit when update fails" do
    # Add validation to Blog model to test failure
    Blog.class_eval do
      validates :title, length: { minimum: 5 }
    end

    patch admin_blog_path, params: { blog: { title: "Hi" } }
    assert_response :unprocessable_entity

    # Remove validation after test
    Blog.clear_validators!
    Blog.class_eval do
      validate :singleton_guard, on: :create
    end
  end
end
