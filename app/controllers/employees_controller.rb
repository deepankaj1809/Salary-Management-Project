class EmployeesController < ApplicationController
  def index
    employees = Employee.all
    render json: employees, status: :ok
  end

  def create
    employee = Employee.new(employee_params)

    if employee.save
      render json: employee, status: :created
    else
      render json: { errors: employee.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def show
    employee = Employee.find_by(id: params[:id])
    if employee
      render json: employee, status: :ok
    else
      render json: { error: "Employee not found" }, status: :not_found
    end
  end

  def update
    employee = Employee.find_by(id: params[:id])
    if employee&.update(employee_params)
      render json: employee, status: :ok
    elsif employee
      render json: { errors: employee.errors.full_messages }, status: :unprocessable_entity
    else
      render json: { error: "Employee not found" }, status: :not_found
    end
  end

  def destroy
    employee = Employee.find_by(id: params[:id])
    if employee
      employee.destroy
      head :no_content
    else
      render json: { error: "Employee not found" }, status: :not_found
    end
  end

  def salary
    employee = Employee.find_by(id: params[:id])
    if employee
      gross = employee.salary
      deduction = case employee.country
                  when "India"
                    (gross * 0.10).to_i
                  when "United States"
                    (gross * 0.12).to_i
                  else
                    0
                  end
      net = gross - deduction
      render json: {
        gross_salary: gross,
        deductions: deduction,
        net_salary: net
      }, status: :ok
    else
      render json: { error: "Employee not found" }, status: :not_found
    end
  end

  private

  def employee_params
    params.require(:employee).permit(:full_name, :job_title, :country, :salary)
  end
end
