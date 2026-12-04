# frozen_string_literal: true

require 'spec_helper'

RSpec.describe AirTable::Builders::Base do

  let(:builder) { described_class.new }

  describe '#build_array' do
    context 'with a nil collection' do
      context 'with an empty json array' do
        subject { builder.build_array({ 'bases' => []}, collection: nil) }

        it 'should create an empty collection' do
          expect(subject.class).to eq(AirTable::Collections::Bases)
          expect(subject.count).to eq(0)
        end
      end

      context 'with a complete json array' do
        subject { builder.build_array({ 'bases' => [fixture_valid_base_json]}, collection: nil) }

        it 'should create a filled collection' do
          expect(subject.class).to eq(AirTable::Collections::Bases)
          expect(subject.count).to eq(1)
        end
      end
    end

    context 'with invalid bases json' do
      it 'should raise' do
        expect { subject.build_array({}) }.to raise_error(AirTable::Errors::MissingJSONBuilderKeyError)
      end

      it 'should raise' do
        expect { subject.build_array({ 'bases' => '' }) }.to raise_error(AirTable::Errors::InvalidJSONArrayError)
      end
    end
  end

  describe '#build_single' do
  
  end
end