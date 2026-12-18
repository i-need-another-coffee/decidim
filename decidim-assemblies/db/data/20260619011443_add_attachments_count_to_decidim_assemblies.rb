# frozen_string_literal: true

class AddAttachmentsCountToDecidimAssemblies < ActiveRecord::Migration[8.1]
  class Attachment < ApplicationRecord
    self.table_name = :decidim_attachments
  end

  class Assembly < ApplicationRecord
    self.table_name = :decidim_assemblies
  end

  def up
    counts = Attachment.where(attached_to_type: "Decidim::Assembly").group(:attached_to_id).count

    counts.each { |id, count| Assembly.where(id:).update_all(attachments_count: count) } # rubocop:disable Rails/SkipsModelValidations
  end

  def down
    raise ActiveRecord::IrreversibleMigration
  end
end
