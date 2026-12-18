# frozen_string_literal: true

class AddAttachmentsCountToDecidimMeetingsMeetings < ActiveRecord::Migration[8.1]
  class Attachment < ApplicationRecord
    self.table_name = :decidim_attachments
  end

  class Meeting < ApplicationRecord
    self.table_name = :decidim_meetings_meetings
  end

  def up
    counts = Attachment.where(attached_to_type: "Decidim::Meetings::Meeting").group(:attached_to_id).count

    counts.each { |id, count| Meeting.where(id:).update_all(attachments_count: count) } # rubocop:disable Rails/SkipsModelValidations
  end

  def down
    raise ActiveRecord::IrreversibleMigration
  end
end
