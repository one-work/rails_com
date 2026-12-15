module Pg
  class BaseRecord < ActiveRecord::Base
    self.abstract_class = true
    connects_to shards: {
      default: { writing: :primary, reading: :primary },
      prod: { writing: :prod, reading: :prod }
    }
    #establish_connection schema_search_path: 'pg_catalog'

    def shard_params(params)
      if params[:shard].present?
        { shard: params[:shard].to_sym }
      else

      end
    end

    def with_database(database)
      original_config = self.class.connection_db_config
      temporary_config = original_config.configuration_hash.merge(database: database)

      ActiveRecord::Base.establish_connection(temporary_config)
      yield ActiveRecord::Base.connection
    ensure
      ActiveRecord::Base.establish_connection(original_config)
    end

  end
end
