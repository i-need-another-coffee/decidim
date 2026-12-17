# frozen_string_literal: true

class AddAttachmentsCountToOrganizations < ActiveRecord::Migration[8.1]
  class Attachment < ApplicationRecord
    self.table_name = :decidim_attachments
  end

  class Organization < ApplicationRecord
    self.table_name = :decidim_organizations
  end

  def up
    counts = Attachment.where(attached_to_type: "Decidim::Organization").group(:attached_to_id).count

    counts.each { |id, count| Organization.where(id:).update_all(attachments_count: count) } # rubocop:disable Rails/SkipsModelValidations
  end

  def down
    raise ActiveRecord::IrreversibleMigration
  end
end
