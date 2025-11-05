class BlogController < ApplicationController
  layout "application_blank"
  def index
    @posts = Post.published
  end
end
