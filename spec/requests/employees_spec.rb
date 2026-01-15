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

  describe "POST /employees" do
    let(:valid_params) do
      {
        employee: {
          full_name: "Rahul Sharma",
          job_title: "Backend Engineer",
          country: "India",
          salary: 60000
        }
      }
    end

    let(:invalid_params) do
      {
        employee: {
          full_name: nil,
          job_title: "Backend Engineer",
          country: "India",
          salary: 60000
        }
      }
    end

    it "creates an employee with valid params" do
      post "/employees", params: valid_params

      expect(response).to have_http_status(:created)
      body = JSON.parse(response.body)
      expect(body["full_name"]).to eq("Rahul Sharma")
    end

    it "returns error when params are invalid" do
      post "/employees", params: invalid_params

      expect(response).to have_http_status(:unprocessable_entity)
    end
  end
end
