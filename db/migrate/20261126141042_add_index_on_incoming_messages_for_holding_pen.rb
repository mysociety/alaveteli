class AddIndexOnIncomingMessagesForHoldingPen < ActiveRecord::Migration[8.0]
  disable_ddl_transaction!

  def change
    add_index :incoming_messages, :subject,
              using: :hash, algorithm: :concurrently
  end
end
