class DashboardController < ApplicationController
  def index
    @input_sources = current_user.input_sources.order(created_at: :desc)
    @recent_videos = current_user.videos.order(created_at: :desc).limit(5)
    @recent_scripts = current_user.scripts.order(created_at: :desc).limit(5)
  end
end 