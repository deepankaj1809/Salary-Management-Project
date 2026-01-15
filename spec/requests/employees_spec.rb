require 'rails_helper'

RSpec.describe "Employees API", type: :request do
  describe "GET /employees" do
    it "returns a list of employees" do
      Employee.create!(
        full_name: "Deepankaj Birendra",
        job_title: "Software Engineer",
        country: "India",
        salary: 50000
      )

      get "/employees"

      expect(response).to have_http_status(:ok)
      body = JSON.parse(response.body)
      expect(body.length).to eq(1)
      expect(body.first["full_name"]).to eq("Deepankaj Birendra")
    end
  end
end
