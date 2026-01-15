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

  # GET /employees/:id
  describe "GET /employees/:id" do
    let!(:employee) do
      Employee.create!(
        full_name: "Show Test",
        job_title: "Tester",
        country: "India",
        salary: 50000
      )
    end

    it "returns the employee details" do
      get "/employees/#{employee.id}"
      expect(response).to have_http_status(:ok)
      body = JSON.parse(response.body)
      expect(body["full_name"]).to eq("Show Test")
    end

    it "returns 404 if employee not found" do
      get "/employees/9999"
      expect(response).to have_http_status(:not_found)
    end
  end

  # PUT /employees/:id
  describe "PUT /employees/:id" do
    let!(:employee) do
      Employee.create!(
        full_name: "Old Name",
        job_title: "Developer",
        country: "India",
        salary: 50000
      )
    end

    let(:valid_params) { { employee: { full_name: "New Name" } } }

    it "updates the employee with valid params" do
      put "/employees/#{employee.id}", params: valid_params
      expect(response).to have_http_status(:ok)
      body = JSON.parse(response.body)
      expect(body["full_name"]).to eq("New Name")
    end

    it "returns 404 if employee not found" do
      put "/employees/9999", params: valid_params
      expect(response).to have_http_status(:not_found)
    end
  end

  # DELETE /employees/:id
  describe "DELETE /employees/:id" do
    let!(:employee) do
      Employee.create!(
        full_name: "To Delete",
        job_title: "QA",
        country: "India",
        salary: 40000
      )
    end

    it "deletes the employee" do
      expect {
        delete "/employees/#{employee.id}"
      }.to change(Employee, :count).by(-1)
      expect(response).to have_http_status(:no_content)
    end

    it "returns 404 if employee not found" do
      delete "/employees/9999"
      expect(response).to have_http_status(:not_found)
    end
  end
end
