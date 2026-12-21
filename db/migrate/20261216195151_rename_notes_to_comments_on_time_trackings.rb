class RenameNotesToCommentsOnTimeTrackings < ActiveRecord::Migration[7.2]
  def change
    rename_column :time_trackings, :notes, :comments
  end
end
