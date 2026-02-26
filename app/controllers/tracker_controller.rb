class TrackerController < ApplicationController
  allow_unauthenticated_access
  skip_forgery_protection

  def receive
    http_method = request.headers["X-Request-Method"].presence
    request_url = request.headers["X-Request-URL"].presence
    host, path = parse_url(request_url)

    tracking = Tracking.create!(
      repository: params[:repository],
      event_type: params[:event_type],
      environment: request.headers["X-Environment"].presence || "dev",
      http_method: http_method&.upcase,
      http_host: host,
      http_path: path,
      data: tracking_params
    )
    render json: { id: tracking.id, status: "ok" }, status: :created
  rescue ActiveRecord::RecordInvalid => e
    render json: { error: e.message }, status: :unprocessable_entity
  end

  private

  def parse_url(url)
    return [nil, nil] if url.blank?
    uri = URI.parse(url)
    host = "#{uri.scheme}://#{uri.host}#{":#{uri.port}" if uri.port && ![80, 443].include?(uri.port)}" if uri.host
    path = uri.path.presence
    [host, path]
  rescue URI::InvalidURIError
    [nil, url]
  end

  def tracking_params
    body = request.raw_post.presence
    if body
      parsed = JSON.parse(body) rescue nil
      return parsed if parsed.is_a?(Hash) || parsed.is_a?(Array)
    end

    params.except(:controller, :action, :repository, :event_type, :environment).permit!.to_h.presence || {}
  end
end
