json.array! @team_time_trackings do |tt|
  status_str = tt.current_status

  json.id tt.id
  json.state false
  json.identity_id tt.identity_id
  json.staff_name tt.identity&.full_name || 'Unknown'
  json.srid tt.protocol&.srid
  json.raw_srid tt.protocol ? sprintf("%08d%06d", tt.protocol.sparc_id.to_i, tt.protocol.sub_service_request&.ssr_id.to_i) : ''
  json.rmid tt.protocol&.research_master_id
  json.protocol_status tt.protocol ? formatted_status(tt.protocol) : ''
  
  working_title = @team_working_titles[[tt.identity_id, tt.protocol_id]].presence || tt.protocol&.short_title
  json.working_title content_tag(:span, working_title, class: 'd-inline-block text-truncate', style: 'max-width: 200px;', title: working_title)
  
  json.pi tt.protocol&.pi&.full_name
  json.short_title content_tag(:span, tt.protocol&.short_title, class: 'd-inline-block text-truncate', style: 'max-width: 200px;', title: tt.protocol&.short_title)
  json.service_name content_tag(:span, tt.line_item&.service&.name, class: 'd-inline-block text-truncate', style: 'max-width: 200px;', title: tt.line_item&.service&.name)
  json.component_name tt.component_name.to_s
  json.date tt.date&.strftime('%m/%d/%Y')
  json.raw_date tt.date&.strftime('%Y%m%d')
  json.start_time tt.started_at&.strftime('%l:%M %p')&.strip
  json.raw_start_time tt.started_at&.strftime('%H%M%S')
  json.end_time tt.ended_at&.strftime('%l:%M %p')&.strip
  json.raw_end_time tt.ended_at&.strftime('%H%M%S')
  json.quantity number_with_precision(tt.quantity, precision: 2)
  json.raw_quantity tt.quantity.to_f
  json.status_name status_str
  json.entry_status time_tracking_status_badge(status_str)
  json.comments tt.comments.present? ? content_tag(:span, tt.comments, class: 'd-inline-block text-truncate', style: 'max-width: 200px;', title: tt.comments) : ''

  view_btn = link_to('View', edit_time_tracking_path(tt), remote: true, class: 'btn btn-sm btn-primary py-0 px-2')
  notes_btn = time_tracking_notes_button(tt)

  json.actions "#{view_btn} #{notes_btn}"
end
