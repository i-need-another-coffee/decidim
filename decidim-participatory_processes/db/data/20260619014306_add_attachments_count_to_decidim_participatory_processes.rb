# frozen_string_literal: true

class AddAttachmentsCountToDecidimParticipatoryProcesses < ActiveRecord::Migration[8.1]
  class Attachment < ApplicationRecord
    self.table_name = :decidim_attachments
  end

  class ParticipatoryProcess < ApplicationRecord
    self.table_name = :decidim_participatory_processes
  end

  def up
    counts = Attachment.where(attached_to_type: "Decidim::ParticipatoryProcess").group(:attached_to_id).count

    counts.each { |id, count| ParticipatoryProcess.where(id:).update_all(attachments_count: count) } # rubocop:disable Rails/SkipsModelValidations
  end

  def down
    raise ActiveRecord::IrreversibleMigration
  end
end
