# frozen_string_literal: true

class AddAttachmentsCountToDecidimBlogPosts < ActiveRecord::Migration[8.1]
  class Attachment < ApplicationRecord
    self.table_name = :decidim_attachments
  end

  class Post < ApplicationRecord
    self.table_name = :decidim_blogs_posts
  end

  def up
    counts = Attachment.where(attached_to_type: "Decidim::Blogs::Post").group(:attached_to_id).count

    counts.each { |id, count| Post.where(id:).update_all(attachments_count: count) } # rubocop:disable Rails/SkipsModelValidations
  end

  def down
    raise ActiveRecord::IrreversibleMigration
  end
end
