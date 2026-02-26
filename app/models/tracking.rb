class Tracking < ApplicationRecord
  REPOSITORIES = %w[frontend bff backend].freeze
  EVENT_TYPES = %w[in out log].freeze
  ENVIRONMENTS = %w[dev staging prod].freeze

  validates :repository, inclusion: { in: REPOSITORIES }
  validates :event_type, inclusion: { in: EVENT_TYPES }
  validates :environment, inclusion: { in: ENVIRONMENTS }

  after_create_commit :broadcast_to_dashboard

  scope :by_repository, ->(repo) { where(repository: repo) if repo.present? }
  scope :by_event_type, ->(type) { where(event_type: type) if type.present? }
  scope :by_environment, ->(env) { where(environment: env) if env.present? }
  scope :search, ->(q) {
    return all if q.blank?
    term = "%#{sanitize_sql_like(q)}%"
    where(
      "http_method ILIKE :t OR http_host ILIKE :t OR http_path ILIKE :t OR " \
      "repository ILIKE :t OR event_type ILIKE :t OR environment ILIKE :t OR " \
      "CAST(data AS text) ILIKE :t",
      t: term
    )
  }

  def has_http_info?
    http_method.present? || http_path.present?
  end

  private

  def broadcast_to_dashboard
    broadcast_prepend_to "trackings",
      target: "tracking-entries",
      partial: "dashboard/tracking_entry",
      locals: { tracking: self }
  end
end
