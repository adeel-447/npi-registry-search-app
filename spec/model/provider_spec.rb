require 'rails_helper'

RSpec.describe Provider, type: :model do
  describe 'validations' do
    it { should validate_uniqueness_of(:npi).with_message('has already been taken') }
    it { should validate_presence_of(:response_data) }
    it { should validate_presence_of(:npi) }
    it { should validate_length_of(:response_data).is_at_least(2) }
  end

  describe 'instance methods' do
    let(:response_data) do
      {
        basic: {
          first_name: 'John',
          last_name: 'Doe',
          organization_name: 'Health Org',
          certification_date: '2023-12-01'
        },
        enumeration_type: 'NPI-2',
        addresses: [
          { address_purpose: 'mailing', address_1: '123 Main St', city: 'Anytown', state: 'CA', country_code: 'US' }
        ],
        taxonomies: [{ code: '1234', primary: true }],
        endpoints: []
      }
    end

    let(:provider) { create(:provider, response_data: response_data) }

    describe '#full_name' do
      it 'returns the full name' do
        expect(provider.full_name).to eq('John Doe')
      end
    end

    describe '#organization_name' do
      it 'returns the organization name' do
        expect(provider.organization_name).to eq('Health Org')
      end
    end

    describe '#organization?' do
      it 'returns true if npi_type ends with 2' do
        expect(provider.organization?).to be true
      end
    end

    describe '#primary_address' do
      it 'returns the formatted primary address' do
        expect(provider.primary_address).to eq('123 Main St, Anytown, CA, US')
      end
    end

    describe '#taxonomies' do
      it 'returns taxonomies as OpenStruct objects' do
        expect(provider.taxonomies.first).to be_an(OpenStruct)
        expect(provider.taxonomies.first.code).to eq('1234')
      end
    end

    describe '#primary_taxonomy' do
      it 'returns the primary taxonomy as an OpenStruct' do
        expect(provider.primary_taxonomy.code).to eq('1234')
      end
    end

    describe '#certification_date' do
      it 'parses the certification date as a Date object' do
        expect(provider.certification_date).to eq(Date.new(2023, 12, 1))
      end
    end
  end
end
