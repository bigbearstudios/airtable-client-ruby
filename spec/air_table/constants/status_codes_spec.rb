# frozen_string_literal: true

require 'spec_helper'

RSpec.describe AirTable::Constants::StatusCodes do

  describe '::OK' do
    it { expect(described_class::OK).to eq(200) }
  end

  describe '::BAD_REQUEST' do
    it { expect(described_class::BAD_REQUEST).to eq(400) }
  end

  describe '::UNAUTHORIZED' do
    it { expect(described_class::UNAUTHORIZED).to eq(401) }
  end

  describe '::PAYMENT_REQUIRED' do
    it { expect(described_class::PAYMENT_REQUIRED).to eq(402) }
  end

  describe '::FORBIDDEN' do
    it { expect(described_class::FORBIDDEN).to eq(403) }
  end

  describe '::FORBIDDEN' do
    it { expect(described_class::FORBIDDEN).to eq(403) }
  end

  describe '::NOT_FOUND' do
    it { expect(described_class::NOT_FOUND).to eq(404) }
  end

  describe '::REQUEST_ENTITY_TO_LARGE' do
    it { expect(described_class::REQUEST_ENTITY_TO_LARGE).to eq(413) }
  end

  describe '::INVALID_REQUEST' do
    it { expect(described_class::INVALID_REQUEST).to eq(422) }
  end

  describe '::TOO_MANY_REQUESTS' do
    it { expect(described_class::TOO_MANY_REQUESTS).to eq(429) }
  end

  describe '::INTERNAL_SERVER_ERROR' do
    it { expect(described_class::INTERNAL_SERVER_ERROR).to eq(500) }
  end

  describe '::BAD_GATEWAY' do
    it { expect(described_class::BAD_GATEWAY).to eq(502) }
  end

  describe '::SERVICE_UNAVAILABLE' do
    it { expect(described_class::SERVICE_UNAVAILABLE).to eq(503) }
  end
end