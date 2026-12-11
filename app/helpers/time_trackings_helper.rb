module TimeTrackingsHelper
  def time_tracking_status_badge(status_str)
    badge_class = 
      case status_str
      when TimeTracking::IN_PROGRESS then 'badge-primary'
      when TimeTracking::UNDER_REVIEW then 'badge-warning text-dark'
      when TimeTracking::CHANGES_REQUESTED then 'badge-danger text-white'
      when TimeTracking::READY then 'badge-success'
      when TimeTracking::IMPORTED then 'badge-secondary'
      else 'badge-light text-dark'
      end

    content_tag(:span, status_str, class: "badge #{badge_class} px-2 py-1")
  end
end
