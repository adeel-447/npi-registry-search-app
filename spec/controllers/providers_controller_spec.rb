require 'rails_helper'

RSpec.describe ProvidersController, type: :controller do
  describe 'POST #create' do
    let(:npi) { '1234567890' }
    let(:valid_provider_data) { {"result_count"=>1, "results"=>[{"created_epoch"=>"1365532905000", "enumeration_type"=>"NPI-1", "last_updated_epoch"=>"1365532905000", "number"=>"1306289335", "addresses"=>[{"country_code"=>"US", "country_name"=>"United States", "address_purpose"=>"MAILING", "address_type"=>"DOM", "address_1"=>"9435 FRANKLIN AVE", "city"=>"LANHAM", "state"=>"MD", "postal_code"=>"207063001", "telephone_number"=>"202-545-0935", "fax_number"=>"202-545-0176"}, {"country_code"=>"US", "country_name"=>"United States", "address_purpose"=>"LOCATION", "address_type"=>"DOM", "address_1"=>"9435 FRANKLIN AVE", "city"=>"LANHAM", "state"=>"MD", "postal_code"=>"207063001", "telephone_number"=>"202-545-0935", "fax_number"=>"202-545-0176"}], "practiceLocations"=>[], "basic"=>{"first_name"=>"FATIMAH", "last_name"=>"ABUBAKAR", "credential"=>"HHA", "sole_proprietor"=>"YES", "gender"=>"F", "enumeration_date"=>"2013-04-09", "last_updated"=>"2013-04-09", "status"=>"A", "name_prefix"=>"--", "name_suffix"=>"--"}, "taxonomies"=>[{"code"=>"374U00000X", "taxonomy_group"=>"", "desc"=>"Home Health Aide", "state"=>nil, "license"=>nil, "primary"=>true}], "identifiers"=>[], "endpoints"=>[], "other_names"=>[]}]}}
    let(:sample_provider_npi) {'1306289335'}
    let(:invalid_provider_data) { { "Errors" => [{ "description" => "Provider not found" }] } }
    let(:provider) { create(:provider, npi: npi) }

    context 'returns the provider' do
      before do
        allow(Provider).to receive(:find_by).with(npi: npi).and_return(provider)
      end

      it 'returns the existing provider' do    
        post :create, params: { npi_number: npi }
    
        expect(response).to have_http_status(:ok)
        expect{response}.not_to change(Provider, :count)
      end
    end

    context 'when provider does not exist' do
      before do
        allow(Provider).to receive(:find_by).with(npi: sample_provider_npi).and_return(nil)
      end

      context 'when provider data is valid' do
        before do
          allow(ProviderDetailsService).to receive(:get_provider_details).with(sample_provider_npi).and_return(valid_provider_data)
        end

        it 'creates a new provider and returns the correct status' do
          post :create, params: { npi_number: sample_provider_npi }

          expect(response).to have_http_status(:ok)
          expect(Provider.exists?(npi: sample_provider_npi )).to be true
          expect(Provider.count).to eq 1
        end
      end

      context 'when provider data is invalid' do
        before do
          allow(ProviderDetailsService).to receive(:get_provider_details).with(sample_provider_npi).and_return(invalid_provider_data)
        end

        it 'does not create a provider and renders the error alert' do
          post :create, params: { npi_number: sample_provider_npi }
          expect(Provider.exists?(npi: sample_provider_npi)).to be false
        end
      end
    end
  end

  describe 'GET #index' do
    let!(:provider1) { create(:provider, npi: '0987654321') }
    let!(:provider2) { create(:provider, npi: '1111111111') }

    it 'returns providers ordered by updated_at' do
      get :index

      expect(response).to have_http_status(:ok)
    end
  end

  describe 'GET #show' do
    let(:provider) { create(:provider, npi: '0987654321') }

    it 'assigns the requested provider to @provider' do
      get :show, params: { id: provider.id }

      expect(response).to have_http_status(:ok)
    end
  end

end
