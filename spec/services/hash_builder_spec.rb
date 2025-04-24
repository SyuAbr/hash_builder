require 'rails_helper'

RSpec.describe HashBuilder do
  describe '#call' do
    let(:input) do
      {
        a: :a1,
        b: [ :b1, :b2 ],
        c: { c1: :c2 },
        d: [ :d1, [ :d2, :d3 ], { d4: :d5 } ],
        e: { e1: { e2: :e3 }, e4: [ :e5, :e6 ] }
      }
    end

    let(:expected) do
      {
        a: { a1: {} },
        b: { b1: {}, b2: {} },
        c: { c1: { c2: {} } },
        d: { d1: {}, d2: {}, d3: {}, d4: { d5: {} } },
        e: { e1: { e2: { e3: {} } }, e4: { e5: {}, e6: {} } }
      }
    end

    it 'builds the expected nested hash structure' do
      result = described_class.new(input).call
      expect(result).to eq(expected)
    end
  end
end
