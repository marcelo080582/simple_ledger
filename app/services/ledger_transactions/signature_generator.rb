module LedgerTransactions
  class SignatureGenerator
    def initialize(name:, entries:)
      @name = name
      @entries = entries
    end

    def call
      Digest::SHA256.hexdigest(
        signature_payload.to_json
      )
    end

    private

    attr_reader :name, :entries

    def normalized_entries
      entries.map do |entry|
        {
          account_id: entry[:account_id].to_i,
          direction: entry[:direction],
          amount_cents: entry[:amount_cents].to_i
        }
      end.sort_by do |entry|
        [
          entry[:account_id],
          entry[:direction],
          entry[:amount_cents]
        ]
      end
    end

    def signature_payload
      {
        name: name.to_s.strip.downcase,
        entries: normalized_entries
      }
    end
  end
end
