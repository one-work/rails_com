module Pg
  module Model::Subscription
    extend ActiveSupport::Concern

    included do
      belongs_to :database, foreign_key: :subdbid, primary_key: :oid

      has_many :stat_subscriptions, primary_key: :subname, foreign_key: :subname
    end

  end
end
