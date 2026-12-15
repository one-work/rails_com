module Pg
  class Database < BaseRecord
    self.table_name = 'pg_catalog.pg_database'
  end
end
