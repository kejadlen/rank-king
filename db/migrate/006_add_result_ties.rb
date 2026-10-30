# frozen_string_literal: true

Sequel.migration do
  change do
    # A tie keeps both items in winner_id and loser_id, in the order they
    # were shown, and neither one won.
    alter_table(:results) do
      add_column :tie, TrueClass, null: false, default: false
    end
  end
end
