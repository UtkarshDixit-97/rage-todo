# Rage.configure do |config|
#   config.deferred.backend = [
#     :sql,
#     {
#       connection: -> { ActiveRecord::Base.connection },
#       table_name: "rage_deferred_logs"
#     }
#   ]
# end

Rage.configure do
  # Other configurations if any...

  config.deferred.backend = :sql
  # Optional: custom table name
  # config.deferred.backend = :sql, table_name: "rage_deferred_tasks"
end
