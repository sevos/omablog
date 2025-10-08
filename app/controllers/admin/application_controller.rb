class Admin::ApplicationController < ApplicationController
  layout "admin"
  skip_before_action :load_blog
end
