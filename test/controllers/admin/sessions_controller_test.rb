require "test_helper"

class Admin::SessionsControllerTest < ActionDispatch::IntegrationTest
  setup do
    Blog.delete_all
    @blog = Blog.create!(
      author_name: "Test Author",
      password: "password123",
      password_confirmation: "password123"
    )
  end

  test "should get new" do
    get new_admin_sessions_path
    assert_response :success
  end

  test "should login with correct password" do
    post admin_sessions_path, params: { password: "password123" }
    assert_redirected_to edit_admin_blog_path
    assert_equal "Successfully logged in.", flash[:notice]
    assert session[:admin_authenticated]
  end

  test "should not login with incorrect password" do
    post admin_sessions_path, params: { password: "wrongpassword" }
    assert_response :unprocessable_entity
    assert_equal "Invalid password.", flash[:alert]
    assert_nil session[:admin_authenticated]
  end

  test "should logout" do
    # First login
    post admin_sessions_path, params: { password: "password123" }
    assert session[:admin_authenticated]

    # Then logout
    delete admin_sessions_path
    assert_redirected_to root_path
    assert_equal "Successfully logged out.", flash[:notice]
    assert_nil session[:admin_authenticated]
  end
end
