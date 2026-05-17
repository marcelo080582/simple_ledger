require "rails_helper"

RSpec.describe LedgerTransactions::SignatureGenerator do
  describe "#call" do
    it "generates the same signature for equivalent entries" do
      entries_a = [
        {
          account_id: 1,
          direction: "debit",
          amount_cents: 1000
        },
        {
          account_id: 2,
          direction: "credit",
          amount_cents: 1000
        }
      ]

      entries_b = entries_a.reverse

      signature_a = described_class.new(
        name: "Sale",
        entries: entries_a
      ).call

      signature_b = described_class.new(
        name: "Sale",
        entries: entries_b
      ).call

      expect(signature_a).to eq(signature_b)
    end

    it "generates different signatures for different transactions" do
      entries = [
        {
          account_id: 1,
          direction: "debit",
          amount_cents: 1000
        },
        {
          account_id: 2,
          direction: "credit",
          amount_cents: 1000
        }
      ]

      signature_a = described_class.new(
        name: "Sale",
        entries: entries
      ).call

      signature_b = described_class.new(
        name: "Refund",
        entries: entries
      ).call

      expect(signature_a).not_to eq(signature_b)
    end

    it "normalizes numeric values before generating the signature" do
      entries_a = [
        {
          account_id: "1",
          direction: "debit",
          amount_cents: "1000"
        },
        {
          account_id: "2",
          direction: "credit",
          amount_cents: "1000"
        }
      ]

      entries_b = [
        {
          account_id: 1,
          direction: "debit",
          amount_cents: 1000
        },
        {
          account_id: 2,
          direction: "credit",
          amount_cents: 1000
        }
      ]

      signature_a = described_class.new(
        name: "Sale",
        entries: entries_a
      ).call

      signature_b = described_class.new(
        name: "Sale",
        entries: entries_b
      ).call

      expect(signature_a).to eq(signature_b)
    end
  end
end
