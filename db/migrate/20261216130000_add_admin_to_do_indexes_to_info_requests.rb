class AddAdminToDoIndexesToInfoRequests < ActiveRecord::Migration[8.0]
  # Built concurrently, as the table is too large to lock for writes.
  disable_ddl_transaction!

  def change
    add_index :info_requests, [:described_state, :last_event_time],
              algorithm: :concurrently
    add_index :info_requests, [:awaiting_description, :last_public_response_at],
              name: 'index_info_requests_on_awaiting_description_and_response',
              algorithm: :concurrently
  end
end
