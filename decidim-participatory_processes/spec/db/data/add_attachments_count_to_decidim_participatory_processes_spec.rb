# frozen_string_literal: true

require "spec_helper"

require "./db/data/20260619014306_add_attachments_count_to_decidim_participatory_processes"

describe AddAttachmentsCountToDecidimParticipatoryProcesses do
  let(:migrator) do
    described_class.new.tap do |migration|
      migration.verbose = false
    end
  end

  describe "#up" do
    it "resets attachments_count to the number of attachments for each record" do
      first = create(:participatory_process)
      second = create(:participatory_process)
      create_list(:attachment, 3, attached_to: first)
      create_list(:attachment, 2, attached_to: second)

      # The counter cache can be out of sync with the actual rows.
      [first, second].each do |record|
        # rubocop:disable-next Rails/SkipsModelValidations
        record.update_column(:attachments_count, 0)
      end

      migrator.migrate(:up)

      expect(first.reload.attachments_count).to eq(3)
      expect(second.reload.attachments_count).to eq(2)
    end

    it "counts in a single grouped query instead of one count per record" do
      create_list(:attachment, 3, attached_to: create(:participatory_process))
      create_list(:attachment, 2, attached_to: create(:participatory_process))

      queries = capture_queries { migrator.migrate(:up) }
      count_queries = queries.select { |sql| sql.include?("COUNT(*)") }

      expect(count_queries.length).to eq(1)
      expect(count_queries.first).to include("GROUP BY")
    end
  end

  def capture_queries
    queries = []
    subscriber = ActiveSupport::Notifications.subscribe("sql.active_record") { |_, _, _, _, data| queries << data[:sql] }
    yield
    queries
  ensure
    ActiveSupport::Notifications.unsubscribe(subscriber)
  end
end
