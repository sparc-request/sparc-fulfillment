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

  def time_tracking_notes_button(time_tracking)
    count = time_tracking.notes.size
    badge_class = count > 0 ? 'badge-warning' : 'badge-secondary'
    path = notes_path(note: { notable_id: time_tracking.id, notable_type: 'TimeTracking' })

    content_tag(:span, id: "timetracking#{time_tracking.id}Notes") do 
      link_to(path, remote: true, class: 'btn btn-sm btn-link position-relative p-1', title: 'Notes') do 
        icon('far', 'sticky-note') +
          content_tag(:span, count, class: "badge badge-pill #{badge_class} ml-1")
      end
    end
  end
end
