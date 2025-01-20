class ProvidersController < ApplicationController
    include ActionView::RecordIdentifier
    before_action :set_provider, only: :create

  def create
    if @errors.empty?
      render turbo_stream: [append_turbo_modal(dom_id(@provider), provider_path(@provider)),
      turbo_stream.update("new_provider", partial: "form")]
    else
      render turbo_stream: turbo_stream.append("alerts", partial: "layouts/alert", locals: { alert: @errors })
    end
  end
  
  def index
    @providers = Provider.page(params[:page]).per(5)
  end
  
  def show
    @provider = Provider.find(params[:id])
    render turbo_stream: append_turbo_modal(params[:frame], params[:url])
  end

  private

  def set_provider
    @errors = []
    @provider = Provider.find_by(npi: params[:npi_number])
        
    set_provider_from_registry(params[:npi_number]) if @provider.blank?
    
    @provider&.touch
  end

  def set_provider_from_registry(npi_number)
    provider_data = ProviderDetailsService.get_provider_details(npi_number)
        
    if provider_data["Errors"].present?
      @errors << provider_data["Errors"].first["description"]
    elsif provider_data["results"].first.blank?
      @errors << 'Provider not found against this NPI'
    else
      @provider = Provider.create(
        response_data: provider_data["results"][0],
        npi: provider_data["results"][0]&.dig("number")
      )
    end
  end
end
  