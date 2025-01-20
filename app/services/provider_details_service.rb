require 'net/http'

class ProviderDetailsService
  class << self
    API_URL = "https://npiregistry.cms.hhs.gov/api/?version=2.1"

    def get_provider_details(npi)
      fetch_from_npi_resgistry(npi)
    end

    private

    def fetch_from_npi_resgistry(npi)
      uri = URI(API_URL)
      params = URI.decode_www_form(uri.query) << ["number", npi]
      uri.query = URI.encode_www_form(params)
      response = Net::HTTP.get(uri)
      JSON.parse(response)
    end
  end
end
