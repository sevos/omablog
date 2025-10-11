class PostsController < ApplicationController
  include GearedPagination::Controller
  before_action :set_post, only: [ :show ]

  def index
    @posts = set_page_and_extract_portion_from Post.published, ordered_by: { published_at: :desc, created_at: :desc }

    respond_to do |format|
      format.html
      format.turbo_stream
    end
  end

  def show
  end

  private

  def set_post
    @post = Post.find_by!(slug: params[:id])
  end
end
