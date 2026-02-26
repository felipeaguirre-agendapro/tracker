class DashboardController < ApplicationController
  PER_PAGE = 20

  def index
    @page = [params.fetch(:page, 1).to_i, 1].max
    scope = Tracking
      .by_repository(params[:repository])
      .by_event_type(params[:event_type])
      .by_environment(params[:environment])
      .search(params[:q])
      .order(created_at: :desc)

    @total = scope.count
    @total_pages = (@total.to_f / PER_PAGE).ceil
    @page = [@page, @total_pages].min if @total_pages > 0
    @trackings = scope.offset((@page - 1) * PER_PAGE).limit(PER_PAGE)
  end
end
