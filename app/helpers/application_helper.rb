module ApplicationHelper
  def pagination_range(current, total)
    return (1..total).to_a if total <= 7

    pages = [1]
    if current > 3
      pages << :gap
    end
    ([current - 1, 2].max..[current + 1, total - 1].min).each { |p| pages << p }
    if current < total - 2
      pages << :gap
    end
    pages << total
    pages.uniq
  end
end
