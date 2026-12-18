# frozen_string_literal: true

class AddAttachmentsCountToDecidimConferences < ActiveRecord::Migration[8.1]
  class Attachment < ApplicationRecord
    self.table_name = :decidim_attachments
  end

  class Conference < ApplicationRecord
    self.table_name = :decidim_conferences
  end

  def up
    counts = Attachment.where(attached_to_type: "Decidim::Conference").group(:attached_to_id).count

    counts.each { |id, count| Conference.where(id:).update_all(attachments_count: count) } # rubocop:disable Rails/SkipsModelValidations
  end

  def down
    raise ActiveRecord::IrreversibleMigration
  end
end
