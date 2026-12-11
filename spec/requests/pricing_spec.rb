require 'rails_helper'

RSpec.describe "Pricings", type: :request do
  describe "GET /index" do
    it "returns http success" do
      get "/pricing/index"
      expect(response).to have_http_status(:success)
    end
  end

end
