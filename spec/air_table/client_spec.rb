# frozen_string_literal: true

require 'spec_helper'

RSpec.describe AirTable::Client do
  context 'with a valid APIKey, Test Adapter' do
    let(:client) { described_class.new(fixture_valid_api_key, adapter_class: Spec::Support::TestAdapter , debug: false) }

    describe '#bases' do 
      subject { client.bases }
      it 'should return a collection of bases' do
        expect(subject.class).to eq(AirTable::Collections::Bases)
        expect(subject.count).to eq(2) #See spec/fixtures/test_adapter.json#L3
      end
    end

    describe 'tables' do
      subject { client.tables(base_id) }

      context 'with a base with no tables' do
        let(:base_id) { 'base_with_no_tables' }

        it 'should return a collection of tables' do
          expect(subject.class).to eq(AirTable::Collections::Tables)
          expect(subject.count).to eq(0) # See spec/fixtures/test_adapter.json#L13
        end
      end

      context 'with a base with tables' do
        let(:base_id) { 'base_with_tables' }

        it 'should return a collection of tables' do
          expect(subject.class).to eq(AirTable::Collections::Tables)
          expect(subject.count).to eq(1)
        end
      end
    end

    describe '#base' do
      subject { client.base(base_id) }

      context 'with a valid base_id' do
        let(:base_id) { 'base_with_tables' }

        it 'should return a single base by base_id' do
          expect(subject.class).to eq(AirTable::Models::Base)
          expect(subject.id).to eq(base_id)
        end
      end

      context 'with an invalid base_id' do
        let(:base_id) { 'not_a_valid_id' }

        it 'should raise' do
          expect {
            subject
          }.to raise_error(AirTable::Errors::ResourceNotFound) 
        end
      end
    end
  end

  context 'with an invalid APIKey' do
    it { expect { described_class.new(nil) }.to raise_error(AirTable::Errors::InvalidAPIKeyError) }
  end
end