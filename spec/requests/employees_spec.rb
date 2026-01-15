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

  # Salary calculation endpoints
  describe "GET /employees/:id/salary" do
    let!(:india_employee) do
      Employee.create!(
        full_name: "India Employee",
        job_title: "Engineer",
        country: "India",
        salary: 50000
      )
    end

    let!(:us_employee) do
      Employee.create!(
        full_name: "US Employee",
        job_title: "Engineer",
        country: "United States",
        salary: 60000
      )
    end

    let!(:other_employee) do
      Employee.create!(
        full_name: "Other Employee",
        job_title: "Engineer",
        country: "France",
        salary: 70000
      )
    end

    it "calculates salary with 10% deduction for India" do
      get "/employees/#{india_employee.id}/salary"
      expect(response).to have_http_status(:ok)
      body = JSON.parse(response.body)
      expect(body["gross_salary"]).to eq(50000)
      expect(body["deductions"]).to eq(5000)
      expect(body["net_salary"]).to eq(45000)
    end

    it "calculates salary with 12% deduction for United States" do
      get "/employees/#{us_employee.id}/salary"
      body = JSON.parse(response.body)
      expect(body["gross_salary"]).to eq(60000)
      expect(body["deductions"]).to eq(7200)
      expect(body["net_salary"]).to eq(52800)
    end

    it "calculates salary with 0 deduction for other countries" do
      get "/employees/#{other_employee.id}/salary"
      body = JSON.parse(response.body)
      expect(body["gross_salary"]).to eq(70000)
      expect(body["deductions"]).to eq(0)
      expect(body["net_salary"]).to eq(70000)
    end

    it "returns 404 if employee not found" do
      get "/employees/9999/salary"
      expect(response).to have_http_status(:not_found)
    end
  end

  # Salary Metrics Endpoints
  describe "GET /employees/metrics/country" do
    before do
      Employee.create!(full_name: "Ashok Kumar", job_title: "Engineer", country: "India", salary: 80000)
      Employee.create!(full_name: "Sahil Singh", job_title: "Manager", country: "India", salary: 60000)
      Employee.create!(full_name: "Stuart Little", job_title: "Pilot", country: "United States", salary: 90000)
    end

    it "returns min, max, and avg salary for a country" do
      get "/employees/metrics/country", params: { country: "India" }
      expect(response).to have_http_status(:ok)
      body = JSON.parse(response.body)
      expect(body["country"]).to eq("India")
      expect(body["min_salary"]).to eq(60000)
      expect(body["max_salary"]).to eq(80000)
      expect(body["avg_salary"]).to eq(70000)
    end

    it "returns 404 if no employees found for the country" do
      get "/employees/metrics/country", params: { country: "France" }
      expect(response).to have_http_status(:not_found)
    end
  end

  describe "GET /employees/metrics/job_title" do
    before do
      Employee.create!(full_name: "Ashmina Kaur", job_title: "Engineer", country: "India", salary: 90000)
      Employee.create!(full_name: "Alex J", job_title: "Engineer", country: "United States", salary: 60000)
    end

    it "returns avg salary for a job title" do
      get "/employees/metrics/job_title", params: { job_title: "Engineer" }
      expect(response).to have_http_status(:ok)
      body = JSON.parse(response.body)
      expect(body["job_title"]).to eq("Engineer")
      expect(body["avg_salary"]).to eq(75000)
    end

    it "returns 404 if no employees found for the job title" do
      get "/employees/metrics/job_title", params: { job_title: "Manager" }
      expect(response).to have_http_status(:not_found)
    end
  end
end
