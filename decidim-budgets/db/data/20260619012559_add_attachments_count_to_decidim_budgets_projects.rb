# frozen_string_literal: true

class AddAttachmentsCountToDecidimBudgetsProjects < ActiveRecord::Migration[8.1]
  class Attachment < ApplicationRecord
    self.table_name = :decidim_attachments
  end

  class Project < ApplicationRecord
    self.table_name = :decidim_budgets_projects
  end

  def up
    counts = Attachment.where(attached_to_type: "Decidim::Budgets::Project").group(:attached_to_id).count

    counts.each { |id, count| Project.where(id:).update_all(attachments_count: count) } # rubocop:disable Rails/SkipsModelValidations
  end

  def down
    raise ActiveRecord::IrreversibleMigration
  end
end
