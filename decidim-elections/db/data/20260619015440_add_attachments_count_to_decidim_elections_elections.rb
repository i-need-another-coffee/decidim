# frozen_string_literal: true

class AddAttachmentsCountToDecidimElectionsElections < ActiveRecord::Migration[8.1]
  class Attachment < ApplicationRecord
    self.table_name = :decidim_attachments
  end

  class Election < ApplicationRecord
    self.table_name = :decidim_elections_elections
  end

  def up
    counts = Attachment.where(attached_to_type: "Decidim::Elections::Election").group(:attached_to_id).count

    counts.each { |id, count| Election.where(id:).update_all(attachments_count: count) } # rubocop:disable Rails/SkipsModelValidations
  end

  def down
    raise ActiveRecord::IrreversibleMigration
  end
end
